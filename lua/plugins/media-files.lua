if true then
  return {}
end
return {
  "nvim-telescope/telescope-media-files.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-telescope/telescope.nvim",
  },
  config = function()
    -- 加载扩展
    require("telescope").load_extension("media_files")
  end,
  keys = {
    -- 设置一个快捷键来打开媒体文件搜索
    { "<leader>fp", "<cmd>Telescope media_files<cr>", desc = "Find Media Files" },
  },
  opts = {
    extensions = {
      media_files = {
        -- 允许的文件类型
        filetypes = { "png", "webp", "jpg", "jpeg", "pdf", "mkv", "mp4" },
        -- 查找命令 (find, fd, rg)
        find_cmd = "rg",
      },
    },
  },
}
