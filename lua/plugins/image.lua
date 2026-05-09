if true then
  return {}
end
return {
  -- 1. 核心渲染插件
  {
    "3rd/image.nvim",
    opts = {
      backend = "kitty", -- Ghostty 完美支持
      integrations = {
        markdown = { enabled = true },
      },
      max_width = 100,
      max_height = 20,
      window_overlap_clear_enabled = true,
    },
  },

  -- 2. 针对 Telescope (右侧那个带搜索框的管理器) 的快捷键配置
  {
    "nvim-telescope/telescope.nvim",
    optional = true,
    opts = function(_, opts)
      local actions = require("telescope.actions")
      local action_state = require("telescope.actions.state")

      -- 自定义一个预览函数：在新垂直分屏打开图片，image.nvim 会自动渲染
      local preview_image = function(prompt_bufnr)
        local entry = action_state.get_selected_entry()
        if entry == nil then
          return
        end

        -- 关闭选择器窗口（或者你可以保留它）
        actions.close(prompt_bufnr)

        local file_path = entry.path or entry.filename
        -- 在右侧垂直分屏打开
        vim.cmd("vsplit " .. file_path)
      end

      -- 将快捷键 p 绑定到该功能
      opts.defaults = vim.tbl_deep_extend("force", opts.defaults or {}, {
        mappings = {
          i = { ["<C-p>"] = preview_image }, -- 插入模式 Ctrl+p
          n = { ["p"] = preview_image }, -- 普通模式 p
        },
      })
    end,
  },
}
