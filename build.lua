-- Configuration for l3build, the LaTeX Project's build tool.
--   l3build check   run the tests
--   l3build doc     build the manual, doc/debtheory-doc.pdf
--   l3build ctan    run the tests, build the manual and make the CTAN zip

module = "debtheory"

-- Write the package files and the symbol table first.
dofile("generate.lua")

-- Files are listed one by one, so that stray files never reach the zip.
unpackfiles = {}
sourcefiles = { "debtheory.sty", "debtheory-macros.tex" }
installfiles = { "debtheory.sty", "debtheory-macros.tex" }
docfiledir = "./doc"
docfiles = { "debtheory-table.tex" }
typesetfiles = { "debtheory-doc.tex" }
textfiles = { "README.md", "LICENSE" }

-- The tests go through the rows of the symbol table.
testfiledir = "./tests"
supportdir = "./doc"
checksuppfiles = { "debtheory-table.tex" }

-- "etex" is l3build's name for LaTeX in DVI mode.
checkengines = { "pdftex", "etex", "xetex", "luatex" }
stdengine = "pdftex"
