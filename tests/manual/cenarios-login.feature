# language: pt

Funcionalidade: Login na aplicação SauceDemo

  @CT-001
  Cenário: Realizar login com credenciais válidas
    Dado que o usuário acessa a página de login
    Quando informa o usuário "standard_user" e a senha "secret_sauce"
    E clica no botão Login
    Então deve ser direcionado para a página de produtos

  @CT-002
  Cenário: Realizar login com senha inválida
    Dado que o usuário acessa a página de login
    Quando informa o usuário "standard_user" e a senha "123"
    E clica no botão Login
    Então deve exibir a mensagem de erro "Epic sadface: Username and password do not match any user in this service"

  @CT-003
  Cenário: Realizar login com usuário inválido
    Dado que o usuário acessa a página de login
    Quando informa o usuário "Joao" e a senha "secret_sauce"
    E clica no botão Login
    Então deve exibir a mensagem de erro "Epic sadface: Username and password do not match any user in this service"

  @CT-004
  Cenário: Realizar login com os campos vazios
    Dado que o usuário acessa a página de login
    Quando mantém os campos Username e Password vazios
    E clica no botão Login
    Então deve exibir a mensagem de erro "Epic sadface: Username is required"

  @CT-005
  Cenário: Realizar login com usuário válido e senha vazia
    Dado que o usuário acessa a página de login
    Quando informa o usuário "standard_user" e mantém a senha vazia
    E clica no botão Login
    Então deve exibir a mensagem de erro "Epic sadface: Password is required"

  @CT-006
  Cenário: Realizar login com usuário vazio e senha válida
    Dado que o usuário acessa a página de login
    Quando mantém o campo Username vazio e informa a senha "secret_sauce"
    E clica no botão Login
    Então deve exibir a mensagem de erro "Epic sadface: Username is required"

  @CT-007
  Cenário: Realizar login com usuário bloqueado
    Dado que o usuário acessa a página de login
    Quando informa o usuário "locked_out_user" e a senha "secret_sauce"
    E clica no botão Login
    Então deve exibir a mensagem de erro "Epic sadface: Sorry, this user has been locked out."

  @CT-008
  Cenário: Fechar mensagem de erro do login mantendo os dados preenchidos
    Dado que o usuário acessa a página de login
    Quando informa o usuário "standard_user" e a senha "123"
    E clica no botão "Login"
    Então deve ser exibida a mensagem de erro "Epic sadface: Username and password do not match any user in this service"
    Quando clica no ícone de fechamento da mensagem
    Então a mensagem de erro não deve mais ser exibida
    E os campos Username e Password devem permanecer preenchidos com os valores informados

  @CT-050
  Cenário: Realizar login com sucesso após exibição de mensagem de erro
    Dado que o usuário acessa a página de login
    Quando informa o usuário "standard_user" e a senha "123"
    E clica no botão "Login"
    Então deve ser exibida a mensagem de erro "Epic sadface: Username and password do not match any user in this service"
    Quando informa novamente o usuário "standard_user" e a senha "secret_sauce"
    E clica no botão "Login"
    Então deve ser direcionado para a página de produtos