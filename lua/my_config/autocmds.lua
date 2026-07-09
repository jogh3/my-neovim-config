vim.api.nvim_create_autocmd({"BufNewFile", "BufReadPost"}, {
  pattern = { "*.cpp", "*.html","*.py","*.java"},
  callback = function()
  local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
  -- safety check: if file is not empty, stop immediately
  if #lines > 1 or lines[1] ~= "" then
      return
  end
  local extension = vim.fn.expand("%:e")

  if extension == "cpp" then
      local boilerplate = {
        "#include <iostream>",
        "",
        "int main(int argc, char* argv[]) {",
        "  ",
        "  return 0;",
        "}"
    }
    vim.api.nvim_buf_set_lines(0,0, -1, false, boilerplate)
    
  elseif extension == "html" then
    local boilerplate = {
        "<!DOCTYPE html>",
        "<html>",
        "<head>",
        "   ",
        "</head>",
        "<body>",
        "   ",
        "</body>",
        "</html>"
    }
    vim.api.nvim_buf_set_lines(0,0,-1,false,boilerplate)
    vim.api.nvim_win_set_cursor(0,{7,2})
  elseif extension == "py" then
      local boilerplate = {
      "import sys",
      "",
      "def main():",
      "    ",
      "   return 0",
      "",
      "if __name__ == '__main__':",
      "   sys.exit(main())",
      ""
    }
    vim.api.nvim_buf_set_lines(0,0,-1,false,boilerplate)
    vim.api.nvim_win_set_cursor(0,{4,5})
  elseif extension == "java" then
      local filename = vim.fn.expand("%:t:r")
      local boilerplate = {}
      if filename == "main" then
        boilerplate = {
        "public class ".. filename .. "{",
        "   public static void ".. filename .."(String[] args){",
        "     ",
        "   }",
        "}"
        }
      else 
        boilerplate = {
          "public class ".. filename .. "{",
          "   public ".. filename .."(){",
          "     ",
          "   }",
          "}"
        }
      end
      vim.api.nvim_buf_set_lines(0,0,-1,false,boilerplate)
      -- local keys = vim.api.nvim_replace_termcodes(":%s/main/", true,false,true)
      -- vim.api.nvim_feedkeys(keys,"n",false)
      vim.api.nvim_win_set_cursor(0,{3,4})
  end
 end,
})
