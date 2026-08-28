local config = require("lapis.config")

-- Ambiente de desenvolvimento (o que você usa no PC)
config("development", {
  server = "nginx",
  code_cache = "off",
  num_workers = "1",
  port = "80",
})

-- NOVO: Ambiente de produção (o que a Render vai ler)
config("production", {
  server = "nginx",
  code_cache = "on",
  num_workers = "1",
  port = "80",
  -- Esta linha força o Nginx a rodar sem fechar o processo principal
  nginx = function()
    return "daemon off;"
  end
})
