# language: pt

Funcionalidade: Produtos na aplicação SauceDemo

  @CT-009
  Cenário: Ordenar produtos por nome de A até Z
    Dado que o usuário acessa a página de produtos
    Quando seleciona a opção "Name (A to Z)" no campo de ordenação
    Então os produtos devem ser organizados em ordem alfabética de A até Z

  @CT-010
  Cenário: Ordenar produtos por nome de Z até A
    Dado que o usuário acessa a página de produtos
    Quando seleciona a opção "Name (Z to A)" no campo de ordenação
    Então os produtos devem ser organizados em ordem alfabética de Z até A

  @CT-011
  Cenário: Ordenar produtos do mais barato para o mais caro
    Dado que o usuário acessa a página de produtos
    Quando seleciona a opção "Price (low to high)" no campo de ordenação
    Então os produtos devem ser organizados em ordem crescente de preço

  @CT-012
  Cenário: Ordenar produtos do mais caro para o mais barato
    Dado que o usuário acessa a página de produtos
    Quando seleciona a opção "Price (high to low)" no campo de ordenação
    Então os produtos devem ser organizados em ordem decrescente de preço

  @CT-013
  Cenário: Acessar os detalhes de um produto
    Dado que o usuário acessa a página de produtos
    Quando clica no nome do produto "Sauce Labs Fleece Jacket"
    Então deve ser direcionado para a página de detalhes do produto "Sauce Labs Fleece Jacket"

  @CT-014
  Cenário: Retornar à página de produtos pelos detalhes
    Dado que o usuário acessa a página de detalhes do produto "Sauce Labs Fleece Jacket"
    Quando clica no botão "Back to products"
    Então deve ser direcionado para a página de produtos

  @CT-015
  Cenário: Adicionar produto ao carrinho pela tela de detalhes
    Dado que o usuário acessa os detalhes do produto "Sauce Labs Fleece Jacket"
    E o carrinho está vazio
    Quando clica no botão "Add to cart"
    Então o botão deve alterar o texto para "Remove"
    E o indicador do carrinho deve exibir o número "1"

  @CT-016
  Cenário: Adicionar produto ao carrinho pela listagem
    Dado que o usuário acessa a página de produtos
    E o carrinho está vazio
    Quando clica no botão "Add to cart" do produto "Sauce Labs Backpack"
    Então o botão deve alterar o texto para "Remove"
    E o indicador do carrinho deve exibir o número "1"

  @CT-017
  Cenário: Verificar a exibição da lista de produtos
    Dado que o usuário acessa a página de produtos
    Então devem ser exibidos seis produtos na listagem
    E cada produto deve apresentar um card contendo imagem, nome, descrição, preço e botão "Add to cart"

  @CT-018
  Cenário: Remover produto do carrinho pela listagem
    Dado que o usuário acessa a página de produtos
    E o carrinho está vazio
    Quando clica no botão "Add to cart" do produto "Sauce Labs Bike Light"
    E clica no botão "Remove" desse produto
    Então o botão deve voltar a exibir o texto "Add to cart"
    E o indicador de quantidade do carrinho não deve ser exibido

  @CT-019
  Cenário: Remover produto do carrinho pela tela de detalhes
    Dado que o usuário acessa a página de produtos
    E o carrinho está vazio
    Quando acessa os detalhes do produto "Sauce Labs Bike Light"
    E clica no botão "Add to cart"
    E clica no botão "Remove"
    Então o botão deve voltar a exibir o texto "Add to cart"
    E o indicador de quantidade do carrinho não deve ser exibido

  @CT-020
  Cenário: Verificar as informações na tela de detalhes do produto
    Dado que o usuário acessa os detalhes do produto "Sauce Labs Fleece Jacket"
    Então devem ser exibidos a imagem, o nome, a descrição e o preço do produto
    E devem estar disponíveis os botões "Add to cart" e "Back to products"
