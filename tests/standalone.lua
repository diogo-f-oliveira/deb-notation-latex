-- Checks the two outputs the way an author uses them.
-- Run "texlua tests/standalone.lua" in the repository root (needs Python,
-- for de-macro). It works in build/standalone and checks that:
--   1. each output works as the only file beside a paper, on four engines;
--   2. the copy-in file also works when pasted into the paper;
--   3. the units work inside \qty and \unit, with and without the siunitx
--      option, and with the siunitx lines of the copy-in file;
--   4. de-macro, used as README.md explains, replaces every command and
--      leaves the printed result unchanged.

local lfs = require("lfs")
local commands = dofile("generate.lua")
local root = lfs.currentdir()
local work = root .. "/build/standalone"
local engines = { "latex", "pdflatex", "xelatex", "lualatex" }

-- A fixed date, so that two DVI files can be compared byte by byte.
os.setenv("SOURCE_DATE_EPOCH", "1463734800")
os.setenv("FORCE_SOURCE_DATE", "1")

local function read_file(path)
  local file = assert(io.open(path, "rb"))
  local text = file:read("a")
  file:close()
  return (text:gsub("\r\n", "\n"))
end

local function write_file(path, text)
  local file = assert(io.open(path, "wb"))
  file:write(text)
  file:close()
end

-- Start a case in its own folder, emptied first.
local function enter(name)
  lfs.chdir(root)
  lfs.mkdir("build")
  lfs.mkdir(work)
  local folder = work .. "/" .. name
  lfs.mkdir(folder)
  for file in lfs.dir(folder) do
    if file ~= "." and file ~= ".." then
      assert(os.remove(folder .. "/" .. file))
    end
  end
  assert(lfs.chdir(folder))
end

local function run(command, name)
  local ok = os.execute(command .. " > " .. name .. ".txt 2>&1")
  if not (ok == true or ok == 0) then
    print("FAILED: " .. command .. "\n" .. read_file(name .. ".txt"))
    os.exit(1)
  end
end

-- A short paper that uses every command in text, in a fraction and in a
-- displayed equation.
local function paper(preamble)
  local lines = { "\\documentclass{article}", preamble,
    "\\begin{document}" }
  for _, row in ipairs(commands) do
    local use = "\\" .. row.command .. row.example
    lines[#lines + 1] = "Text $" .. use .. "$ and $\\frac{" .. use .. "}{"
      .. use .. " x}$, then\n\\[ " .. use .. " = y" .. use .. " \\]"
  end
  lines[#lines + 1] = "\\end{document}\n"
  return table.concat(lines, "\n")
end

-- A short paper that uses every unit command through siunitx.
local function units_paper(preamble)
  local lines = { "\\documentclass{article}", preamble,
    "\\begin{document}" }
  for _, row in ipairs(commands) do
    if row.is_unit then
      lines[#lines + 1] = "Text \\qty{18}{\\" .. row.command .. "} and "
        .. "$x = \\qty{18}{\\" .. row.command .. "}$ in \\unit{\\"
        .. row.command .. "}.\n"
    end
  end
  lines[#lines + 1] = "\\end{document}\n"
  return table.concat(lines, "\n")
end

local function compile_all(name, preamble, file, make_paper)
  for _, engine in ipairs(engines) do
    enter(name .. "-" .. engine)
    if file then write_file(file, read_file(root .. "/" .. file)) end
    write_file("paper.tex", (make_paper or paper)(preamble))
    run(engine .. " -interaction=nonstopmode -halt-on-error paper", "output")
    print("ok: " .. name .. ", " .. engine)
  end
end

compile_all("package", "\\usepackage{debtheory}", "debtheory.sty")
compile_all("copy-in", "\\input{debtheory-macros}", "debtheory-macros.tex")
compile_all("pasted", read_file("debtheory-macros.tex"))
compile_all("units-plain", "\\usepackage{siunitx}\n\\usepackage{debtheory}",
  "debtheory.sty", units_paper)
compile_all("units-siunitx", "\\usepackage[siunitx]{debtheory}",
  "debtheory.sty", units_paper)
local uncommented, count = read_file(root .. "/debtheory-macros.tex")
  :gsub("%% (\\renewcommand)", "%1")
assert(count > 0, "the copy-in file has no siunitx lines")
compile_all("units-pasted", "\\usepackage{siunitx}\n" .. uncommented, nil,
  units_paper)

enter("de-macro")
write_file("debtheory-private.sty", read_file(root .. "/debtheory.sty"))
write_file("paper.tex",
  paper("\\usepackage{amsmath}\n\\usepackage{debtheory-private}"))
run("de-macro paper", "de-macro")
local clean = read_file("paper-clean.tex")
assert(not clean:find("debtheory", 1, true), "the package is still loaded")
for _, row in ipairs(commands) do
  assert(not clean:find("\\" .. row.command .. "%f[%A]"),
    "not expanded: \\" .. row.command)
end
run("latex -interaction=nonstopmode -halt-on-error paper", "paper")
run("latex -interaction=nonstopmode -halt-on-error paper-clean", "clean")
assert(read_file("paper.dvi") == read_file("paper-clean.dvi"),
  "the expanded paper does not print the same")
print("ok: de-macro expands all " .. #commands .. " commands")
lfs.chdir(root)
