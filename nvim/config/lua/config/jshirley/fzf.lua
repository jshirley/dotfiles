vim.keymap.set({ "n", "v", "i" }, "<C-b>", function() require("fzf-lua").buffers() end, { silent = true })
