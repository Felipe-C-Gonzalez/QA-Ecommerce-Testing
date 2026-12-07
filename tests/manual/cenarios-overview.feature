# language: pt

Funcionalidade: Revisão do pedido na aplicação SauceDemo

  @CT-039
  Cenário: Verificar informações da tela Checkout: Overview
    Dado que o usuário adicionou o produto "Sauce Labs Backpack" ao carrinho
    E preencheu os dados obrigatórios do checkout
    E acessa a página "Checkout: Overview"
    Então devem ser exibidos os cabeçalhos "QTY" e "Description"
    E o produto deve apresentar quantidade, nome, descrição e preço
    E devem ser exibidas as seções "Payment Information" e "Shipping Information" com suas respectivas informações
    E deve ser exibido o resumo "Price Total" contendo "Item total", "Tax" e "Total"
    E devem estar disponíveis os botões "Cancel" e "Finish"

  @CT-040
  Cenário: Finalizar a compra
    Dado que o usuário adicionou o produto "Sauce Labs Backpack" ao carrinho
    E preencheu os dados obrigatórios do checkout
    E acessa a página "Checkout: Overview"
    Quando clica no botão "Finish"
    Então deve ser direcionado para a página "Checkout: Complete"
    E deve ser exibida a mensagem "Thank you for your order!"

  @CT-041
  Cenário: Cancelar o checkout pela tela Overview
    Dado que o usuário adicionou o produto "Sauce Labs Backpack" ao carrinho
    E preencheu os dados obrigatórios do checkout
    E acessa a página "Checkout: Overview"
    Quando clica no botão "Cancel"
    Então deve ser direcionado para a página de produtos
    E o produto "Sauce Labs Backpack" deve permanecer com o botão "Remove"

  @CT-042
  Cenário: Acessar detalhes do produto pela tela Overview
    Dado que o usuário adicionou o produto "Sauce Labs Backpack" ao carrinho
    E preencheu os dados obrigatórios do checkout
    E acessa a página "Checkout: Overview"
    Quando clica no nome do produto
    Então deve ser direcionado para a página de detalhes do produto "Sauce Labs Backpack"

  @CT-043
  Cenário: Atualizar a página Checkout: Overview
    Dado que o usuário adicionou o produto "Sauce Labs Backpack" ao carrinho
    E preencheu os dados obrigatórios do checkout
    E acessa a página "Checkout: Overview"
    Quando atualiza a página utilizando F5
    Então deve permanecer na página "Checkout: Overview"
    E as informações do produto devem continuar sendo exibidas

  @CT-044
  Cenário: Acessar o carrinho pelo ícone na tela Overview
    Dado que o usuário adicionou o produto "Sauce Labs Backpack" ao carrinho
    E preencheu os dados obrigatórios do checkout
    E acessa a página "Checkout: Overview"
    Quando clica no ícone do carrinho
    Então deve ser direcionado para a página "Your Cart"
    E o produto deve continuar sendo exibido no carrinho

  @CT-049
  Cenário: Validar o cálculo do total da compra
    Dado que o usuário adicionou os produtos "Sauce Labs Backpack" e "Sauce Labs Bolt T-Shirt" ao carrinho
    E preencheu os dados obrigatórios do checkout
    E acessa a página "Checkout: Overview"
    Então o valor de "Item total" deve corresponder à soma dos preços dos produtos
    E o valor de "Total" deve corresponder à soma de "Item total" e "Tax"