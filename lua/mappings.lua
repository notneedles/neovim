require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

-- Right-click pastes the clipboard. mouse=a makes nvim capture the click, so
-- the terminal's native right-click paste won't fire inside the editor — map it
-- ourselves. <LeftMouse> first moves the cursor to where you clicked.
map("n", "<RightMouse>", '<LeftMouse>"+p', { desc = "Paste (right-click)" })
map("i", "<RightMouse>", '<LeftMouse><C-r>+', { desc = "Paste (right-click)" })

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
