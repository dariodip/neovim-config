vim.api.nvim_set_hl(0, "SynapsiAccent", {
  fg = "#16B8A6",
})

vim.api.nvim_set_hl(0, "SynapsiText", {
  fg = "#242424",
})
return {
  "folke/snacks.nvim",
  opts = {
    dashboard = {
      preset = {
        header = [[

                                            █*██████                                            
                                     *████             ████                                     
                                    ██*                  ████                                   
                                  *██                       ██                                  
                                 ██                          *█                                 
                                *█                            ██                                
                                ██                             ██                               
      @@@@     @@   @        @@    @           ██             @@@@@         @@@@@       @@@     
     @@         @@ @@        @@@@  @          ████            @   @@        @@           @      
      @@@@       @@@         @@ @@@@         ██  ██           @@@@@          @@@@        @      
     @  @@        @          @@  @@@        ██    ██          @             @  @@        @      
      @@@         @          @  *  @        █      █          @*             @@@        @@@     
                                ██          *  APS *          ██                                
                                 ██                          ██                                 
                                   ██                       ██                                  
                                    *██                  *███                                   
                                     *████             ████                                     
                                             ███████                                            
      ]],
      },
    },
    picker = {
      sources = {
        explorer = {
          hidden = true, -- Show dotfiles
          ignored = true, -- Show .gitignored files
        },
      },
    },
  },
}
