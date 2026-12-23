local File = require("x/file")
local treesitter = require("nvim-treesitter")

local treesitter_path = vim.fs.joinpath(vim.fn.stdpath("data"), "/treesitter")

if not File.exist(treesitter_path, "directory") then
    vim.uv.fs_mkdir(treesitter_path, tonumber("755", 8))
end
treesitter.setup({ install_dir = treesitter_path })


vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("vim-treesitter-start", {}),
    callback = function()
        pcall(vim.treesitter.start)
    end,
})

vim.g.treesitter_path = treesitter_path
vim.api.nvim_create_user_command("TreesitterList", function()
    vim.print(treesitter.get_available())
end, {})


if vim.fn.executable("tree-sitter") == 0 then
    vim.notify("you should install tree-sitter", vim.log.levels.WARN)
end


vim.api.nvim_create_user_command("TreesitterListIn", function(opts)
    local lang = opts.args
    if lang == nil then
        vim.notify("you should install tree-sitter", vim.log.levels.ERROR)
    else
        if vim.list_contains(treesitter.get_available(), lang) then
            vim.notify("yes, you can download " .. lang, vim.log.levels.INFO)
        else
            vim.notify("not, you can't download " .. lang, vim.log.levels.INFO)
        end
    end
end, {
    nargs = 1,
})
