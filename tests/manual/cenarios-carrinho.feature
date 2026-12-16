# language: pt

Funcionalidade: Carrinho de compras na aplicação SauceDemo

  @CT-021
  Cenário: Verificar as informações na tela Your Cart
    Dado que o usuário acessa a página de produtos com o carrinho vazio
    Quando adiciona o produto "Sauce Labs Backpack" ao carrinho
    E acessa a página do carrinho
    Então devem ser exibidos os cabeçalhos "QTY" e "Description"
    E o produto deve apresentar quantidade, nome, descrição e preço
    E deve estar disponível o botão "Remove"
    E devem estar disponíveis os botões "Continue Shopping" e "Checkout"

  @CT-022
  Cenário: Remover produto do carrinho
    Dado que o usuário acessa a página do carrinho com o produto "Sauce Labs Backpack"
    Quando clica no botão "Remove" do produto
    Então o produto deve deixar de ser exibido no carrinho
    E o indicador de quantidade do carrinho não deve ser exibido

  @CT-023
  Cenário: Retornar à página de produtos pelo carrinho
    Dado que o usuário acessa a página do carrinho com o produto "Sauce Labs Backpack"
    Quando clica no botão "Continue Shopping"
    Então deve ser direcionado para a página de produtos

  @CT-024
  Cenário: Acessar o carrinho sem produtos adicionados
    Dado que o usuário acessa a página de produtos com o carrinho vazio
    Quando clica no ícone do carrinho
    Então deve ser direcionado para a página "Your Cart"
    E nenhum produto deve ser exibido no carrinho

  @CT-025
  Cenário: Manter produto no carrinho após atualizar a página
    Dado que o usuário acessa a página do carrinho com o produto "Sauce Labs Backpack"
    Quando atualiza a página utilizando F5
    Então o produto deve continuar sendo exibido no carrinho

  @CT-026
  Cenário: Acessar detalhes do produto pela tela do carrinho
    Dado que o usuário acessa a página do carrinho com o produto "Sauce Labs Backpack"
    Quando clica no nome do produto
    Então deve ser direcionado para a página de detalhes do produto "Sauce Labs Backpack"

  @CT-027
  Cenário: Adicionar dois produtos diferentes ao carrinho
    Dado que o usuário acessa a página de produtos com o carrinho vazio
    Quando adiciona o produto "Sauce Labs Backpack" ao carrinho
    E adiciona o produto "Sauce Labs Bolt T-Shirt" ao carrinho
    E acessa a página do carrinho
    Então os produtos "Sauce Labs Backpack" e "Sauce Labs Bolt T-Shirt" devem ser exibidos no carrinho
    E o indicador de quantidade do carrinho deve exibir "2"

  @CT-028
  Cenário: Remover um produto do carrinho mantendo os demais
    Dado que o usuário acessa a página do carrinho com os produtos "Sauce Labs Backpack" e "Sauce Labs Bolt T-Shirt"
    Quando clica no botão "Remove" do produto "Sauce Labs Bolt T-Shirt"
    Então o produto "Sauce Labs Bolt T-Shirt" não deve mais ser exibido
    E o produto "Sauce Labs Backpack" deve permanecer no carrinho
    E o indicador de quantidade do carrinho deve exibir "1"

  @CT-029
  Cenário: Manter produtos no carrinho após logout e novo login
    Dado que o usuário acessa a página de produtos com o carrinho vazio
    Quando adiciona os produtos "Sauce Labs Backpack" e "Sauce Labs Bolt T-Shirt" ao carrinho
    E abre o menu hambúrguer
    E clica em "Logout"
    E realiza login novamente com o usuário "standard_user" e a senha "secret_sauce"
    E acessa a página do carrinho
    Então os produtos "Sauce Labs Backpack" e "Sauce Labs Bolt T-Shirt" devem permanecer no carrinho
    E o indicador de quantidade do carrinho deve exibir "2"

  @CT-052
  Cenário: Acessar o checkout a partir do carrinho
    Dado que o usuário está autenticado na aplicação
    E possui pelo menos um produto no carrinho
    E acessa a página Your Cart
    Quando clica no botão Checkout
    Então deve ser direcionado para a página Checkout: Your Information
    