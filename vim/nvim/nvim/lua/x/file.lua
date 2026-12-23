--- File Module
local File = {}

--- @param path string
--- @param type "file"|"directory"|nil
--- @return boolean
File.exist = function(path, type)
    local stats = vim.uv.fs_stat(path)
    if stats == nil then
        return false
    end

    if type == nil then
        return true
    end

    return stats.type == type
end

--- @param name string
--- @return string, boolean
File.read_all = function(name)
    local f = io.open(name, "rb")
    if f == nil then
        return "", false
    end

    local content = f:read("*all")
    f:close()
    return content, true
end

return File
