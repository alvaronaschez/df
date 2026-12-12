require('themes/default')

local lexer = vis.lexers

local preserve = {
    DEFAULT = true,
    CURSOR = true,
    CURSOR_PRIMARY = true,
    CURSOR_LINE = true,
    SELECTION = true,
    LINENUMBER = true,
    LINENUMBER_CURSOR = true,
    COLOR_COLUMN = true,
    STATUS = true,
    STATUS_FOCUSED = true,
    SEPARATOR = true,
    INFO = true,
    EOF = true,
    WHITESPACE = true,
}

for key in pairs(lexer) do
    local name = key:match("^STYLE_(.+)$")
    if name and not preserve[name] then
        lexer[key] = lexer.STYLE_DEFAULT
    end
end
