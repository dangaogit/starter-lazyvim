return {
  "nvim-telescope/telescope.nvim",
  keys = {
    -- 1. 覆盖默认的 live_grep，强行加入隐藏文件参数
    {
      "<leader>sg",
      function()
        require("telescope.builtin").live_grep({
          additional_args = function()
            return { "--hidden" }
          end,
        })
      end,
      desc = "Grep (Root Dir + Hidden)",
    },
    -- 2. 之前你参考的配置：查找插件文件
    {
      "<leader>fp",
      function()
        require("telescope.builtin").find_files({
          cwd = require("lazy.core.config").options.root,
        })
      end,
      desc = "Find Plugin File",
    },
  },
  opts = {
    defaults = {
      layout_strategy = "horizontal",
      layout_config = { prompt_position = "top" },
      sorting_strategy = "ascending",
      winblend = 0,
    },
  },
}
