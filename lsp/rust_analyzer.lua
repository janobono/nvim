local cargo_home = vim.env.CARGO_HOME or vim.fs.normalize("~/.cargo")
local rustup_home = vim.env.RUSTUP_HOME or vim.fs.normalize("~/.rustup")
local library_dirs = {
    cargo_home .. "/registry/src",
    cargo_home .. "/git/checkouts",
    rustup_home .. "/toolchains",
}

return {
    cmd = { "rust-analyzer" },
    filetypes = { "rust" },
    root_dir = function(bufnr, on_dir)
        local path = vim.api.nvim_buf_get_name(bufnr)

        -- Dependency and standard library sources reuse the running server.
        for _, dir in ipairs(library_dirs) do
            if vim.fs.relpath(dir, path) then
                local clients = vim.lsp.get_clients({ name = "rust_analyzer" })
                if #clients > 0 then
                    on_dir(clients[#clients].root_dir)
                end
                return
            end
        end

        local root = vim.fs.root(bufnr, { "Cargo.lock", "Cargo.toml", ".git" })
        if root then
            on_dir(root)
        end
    end,
}
