-- generate.lua: writes the package files from spec/commands.csv.
--
-- Run "texlua generate.lua" in the repository root. build.lua also runs it
-- before every l3build command. It writes:
--   debtheory.sty            the package
--   debtheory-macros.tex     the same commands, to copy into a paper
--   doc/debtheory-table.tex  the rows of the manual's symbol table
-- The columns of spec/commands.csv are explained in spec/README.md.

-- Change both for a release, here and in CITATION.cff.
local version = "v0.2.0"
local date = "2026/12/23"

local commands_file = "spec/commands.csv"
local symbols_file = "spec/symbols.csv"

-- Stop with a plain message. Nothing is written before all checks pass.
local function fail(message, ...)
  io.stderr:write("generate.lua: ", message:format(...), "\n")
  os.exit(1)
end

local function read_file(path)
  local file, message = io.open(path, "rb")
  if not file then fail("cannot read %s", message) end
  local text = file:read("a")
  file:close()
  return (text:gsub("^\239\187\191", ""):gsub("\r\n?", "\n"))
end

local function write_file(path, text)
  local file, message = io.open(path, "wb")
  if not file then fail("cannot write %s", message) end
  file:write(text)
  file:close()
end

-- Split one CSV line into fields. A field is either plain or in double
-- quotes; a double quote inside a quoted field is written twice.
local function split_line(line, where)
  local fields, position = {}, 1
  repeat
    local field, next_position
    if line:sub(position, position) == '"' then
      local start = position + 1
      local close = line:find('"', start, true)
      while close and line:sub(close + 1, close + 1) == '"' do
        close = line:find('"', close + 2, true)
      end
      if not close then fail("%s: a quoted field is not closed", where) end
      field = line:sub(start, close - 1):gsub('""', '"')
      next_position = close + 1
      if not line:sub(next_position, next_position):match("^,?$") then
        fail("%s: expected a comma after a closing quote", where)
      end
    else
      next_position = line:find(",", position, true) or #line + 1
      field = line:sub(position, next_position - 1)
    end
    fields[#fields + 1] = field
    position = next_position + 1
  until position > #line + 1
  return fields
end

-- Read a CSV file into a list of rows, each a table keyed by column name.
local function read_csv(path, needed_columns)
  local rows, header, number = {}, nil, 0
  for line in (read_file(path) .. "\n"):gmatch("(.-)\n") do
    number = number + 1
    if line:match("%S") then
      local where = path .. ", line " .. number
      local fields = split_line(line, where)
      if not header then
        header = fields
        local present = {}
        for _, name in ipairs(header) do present[name] = true end
        for _, name in ipairs(needed_columns) do
          if not present[name] then
            fail("%s: the column '%s' is missing", path, name)
          end
        end
      else
        if #fields ~= #header then
          fail("%s: wrong number of columns: expected %d, found %d",
            where, #header, #fields)
        end
        local row = { where = where }
        for i, name in ipairs(header) do row[name] = fields[i] end
        rows[#rows + 1] = row
      end
    end
  end
  if #rows == 0 then fail("%s has no rows", path) end
  return rows
end

-- The meanings in symbols.csv are plain text: protect what LaTeX treats as
-- special and turn 'x' into typographic quotes.
local function escape(text)
  return (text:gsub("[#%%&_$]", "\\%0"):gsub("'(%a+)'", "`%1'"))
end

local symbols = {}
for _, row in ipairs(read_csv(symbols_file,
    { "id", "symbol", "dim", "meaning", "page" })) do
  if symbols[row.id] then
    fail("%s: duplicate symbol id '%s'", row.where, row.id)
  end
  symbols[row.id] = row
end

-- Check that a command prints only the arguments it takes, and all of them.
local function check_arguments(row)
  local count = tonumber(row.args:match("^%d$"))
  if not count then
    fail("%s: args must be a number from 0 to 9, not '%s'",
      row.where, row.args)
  end
  local used = {}
  for digit in row.output:gmatch("#(.?)") do used[digit] = true end
  for i = 1, count do
    if not used[tostring(i)] then
      fail("%s: the output does not use argument #%d", row.where, i)
    end
    used[tostring(i)] = nil
  end
  if next(used) then
    fail("%s: the output uses #%s, but args is %d",
      row.where, next(used), count)
  end
  local _, groups = row.example:gsub("%b{}", "")
  if groups ~= count or row.example:gsub("%b{}", "") ~= "" then
    fail("%s: the example must give %d argument(s) in braces, not '%s'",
      row.where, count, row.example)
  end
end

-- Units are written once, in plain form, for example "J d^{-1} cm^{-3}".
-- The siunitx version is built from it with these names.
local siunitx_names = {
  J = "\\joule", d = "\\day", cm = "\\centi\\metre",
}

-- Return a unit as plain math and as siunitx macros.
local function convert_unit(unit, where)
  local plain, siunitx = {}, {}
  for part in unit:gmatch("%S+") do
    local name, power = part:match("^(%a+)%^{(%-?%d+)}$")
    name, power = name or part, tonumber(power or 1)
    local macro = siunitx_names[name]
    if not macro or power == 0 then
      fail("%s: cannot read '%s' in the unit '%s'", where, part, unit)
    end
    plain[#plain + 1] = part
    siunitx[#siunitx + 1] = (power < 0 and "\\per" or "") .. macro
      .. (math.abs(power) > 1
        and "\\tothe{" .. math.tointeger(math.abs(power)) .. "}" or "")
  end
  return "\\mathrm{" .. table.concat(plain, "\\,") .. "}",
    table.concat(siunitx)
end

local definitions, table_rows = {}, {}
local units, unit_rows = {}, {}
local plain_units, siunitx_units, copied_units = {}, {}, {}
local seen, group = {}, nil
local commands = read_csv(commands_file, { "command", "args", "output",
  "example", "group", "symbol_id", "meaning", "dim", "source", "unit",
  "unit_source" })

for _, row in ipairs(commands) do
  -- The name, as \name
  if not row.command:match("^%a%a+$") then
    fail("%s: '%s' is not a valid command name: use two or more letters,"
      .. " without the backslash", row.where, row.command)
  end
  if seen[row.command] then
    fail("%s: duplicate command name '%s' (first on %s)",
      row.where, row.command, seen[row.command])
  end
  seen[row.command] = row.where
  if row.output == "" then fail("%s: the output is empty", row.where) end
  -- Escaped braces are printed characters, not LaTeX groups.
  if row.output:gsub("\\[{}]", ""):gsub("%b{}", ""):find("[{}]") then
    fail("%s: the braces in the output do not match", row.where)
  end
  check_arguments(row)

  -- Meaning, dimension and source: from this row, or from symbols.csv
  local symbol = symbols[row.symbol_id]
  if row.symbol_id ~= "" and not symbol then
    fail("%s: unknown symbol id '%s' (not in %s)",
      row.where, row.symbol_id, symbols_file)
  end
  local meaning, dim, source = row.meaning, row.dim, row.source
  if meaning == "" then
    if not symbol then
      fail("%s: give a symbol id or a meaning", row.where)
    end
    -- A looked-up meaning is only right if the symbol is the same one.
    if row.output:gsub("{#1}", "\\ast") ~= symbol.symbol then
      fail("%s: the output '%s' is not the symbol of '%s', which is '%s';"
        .. " give a meaning and a source", row.where, row.output,
        row.symbol_id, symbol.symbol)
    end
    meaning = escape(symbol.meaning)
    if source == "" then source = "p. " .. symbol.page end
  elseif source == "" then
    fail("%s: a meaning written here needs a source", row.where)
  end
  if dim == "" then dim = symbol and symbol.dim or "" end
  if dim == "" then
    fail("%s: give a symbol id or a dimension", row.where)
  end
  if dim == "-" then dim = "\\text{--}" end
  -- "*" is the wildcard of the notation document.
  meaning = meaning:gsub("%*", "$\\ast$")
  source = source:gsub("(pp?%.) ", "%1~")

  definitions[#definitions + 1] = "\\newcommand{\\" .. row.command .. "}"
    .. (row.args ~= "0" and "[" .. row.args .. "]" or "")
    .. "{" .. row.output .. "}"
  if row.group ~= group then
    group = row.group
    table_rows[#table_rows + 1] = "\\debgroup{" .. group .. "}"
  end
  table_rows[#table_rows + 1] = "\\debrow{\\" .. row.command .. "}{"
    .. row.example .. "}{" .. meaning .. "}{" .. dim .. "}{" .. source .. "}"

  -- A row with a unit also makes the command \<name>unit.
  if row.unit ~= "" then
    if row.args ~= "0" then
      fail("%s: only a command without arguments can have a unit", row.where)
    end
    if row.unit_source == "" then
      fail("%s: the unit needs a source", row.where)
    end
    local name = row.command .. "unit"
    local plain, siunitx = convert_unit(row.unit, row.where)
    units[#units + 1] = { command = name, example = "", where = row.where,
      is_unit = true }
    plain_units[#plain_units + 1] =
      "\\newcommand{\\" .. name .. "}{" .. plain .. "}"
    siunitx_units[#siunitx_units + 1] =
      "\\newcommand{\\" .. name .. "}{" .. siunitx .. "}"
    copied_units[#copied_units + 1] =
      "% \\renewcommand{\\" .. name .. "}{" .. siunitx .. "}"
    unit_rows[#unit_rows + 1] = "\\debunitrow{\\" .. name .. "}{}{unit of $\\"
      .. row.command .. "$}{" .. dim .. "}{"
      .. row.unit_source:gsub("(pp?%.) ", "%1~") .. "}"
  end
end

-- Unit commands come last, in the returned list and in the symbol table.
for _, unit in ipairs(units) do
  if seen[unit.command] then
    fail("%s: the unit command '%s' has the name of a command on %s",
      unit.where, unit.command, seen[unit.command])
  end
  commands[#commands + 1] = unit
end
if #units > 0 then
  table_rows[#table_rows + 1] = "\\debgroup{Units}"
  table.move(unit_rows, 1, #unit_rows, #table_rows + 1, table_rows)
end

local license = [[
%
% Copyright 2026 Diogo F. Oliveira
% This file may be distributed and/or modified under the conditions of the
% LaTeX Project Public License, either version 1.3c of this license or (at
% your option) any later version: https://www.latex-project.org/lppl.txt
%
% Generated by generate.lua from spec/commands.csv. Do not edit by hand.
]]
local body = table.concat(definitions, "\n") .. "\n"

write_file("debtheory.sty",
  "% debtheory.sty " .. version .. ": commands for DEB notation\n"
  .. license
  .. "\\NeedsTeXFormat{LaTeX2e}\n"
  .. "\\ProvidesPackage{debtheory}[" .. date .. " " .. version
  .. " Dynamic Energy Budget notation]\n"
  .. "\\newif\\ifdebtheory@siunitx\n"
  .. "\\DeclareOption{siunitx}{\\debtheory@siunitxtrue}\n"
  .. "\\ProcessOptions\\relax\n"
  .. "\\RequirePackage{amsmath}\n"
  .. body
  .. "% Units. de-macro ignores \\if and uses the last definition it reads, so\n"
  .. "% the plain units must come last.\n"
  .. "\\ifdebtheory@siunitx\n"
  .. "\\RequirePackage{siunitx}\n"
  .. table.concat(siunitx_units, "\n") .. "\n"
  .. "\\else\n"
  .. table.concat(plain_units, "\n") .. "\n"
  .. "\\fi\n\\endinput\n")

write_file("debtheory-macros.tex",
  "% debtheory-macros.tex " .. version .. ": commands for DEB notation\n"
  .. license
  .. "%\n% Paste this file into the preamble of your paper, after your other\n"
  .. "% \\usepackage lines, or load it there with \\input{debtheory-macros}.\n"
  .. "\\usepackage{amsmath}\n"
  .. body
  .. "% Units\n"
  .. table.concat(plain_units, "\n") .. "\n"
  .. "% To let siunitx format the units, load siunitx before this point and\n"
  .. "% remove the \"% \" from the lines below. The units then work only inside\n"
  .. "% \\qty and \\unit.\n"
  .. table.concat(copied_units, "\n") .. "\n")

write_file("doc/debtheory-table.tex",
  "% debtheory-table.tex " .. version .. ": rows of the symbol table\n"
  .. license
  .. "%\n% \\debrow{command}{example arguments}{meaning}{dimension}{source}\n"
  .. "% \\debunitrow: the same, for the unit commands\n"
  .. table.concat(table_rows, "\n") .. "\n")

return commands
