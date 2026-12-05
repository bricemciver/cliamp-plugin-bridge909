-- cliamp runs plugins in gopher-lua, which implements Lua 5.1
std = "lua51"

-- Globals provided by the cliamp plugin runtime
read_globals = {
    "plugin",
    "cliamp",
}

max_line_length = 120
