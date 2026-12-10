# language: pt

Funcionalidade: Checkout na aplicação SauceDemo

    @CT-030
    Cenário: Verificar informações da tela Checkout: Your Information
        Dado que o usuário inicia o checkout com o produto "Sauce Labs Backpack" no carrinho
        Então devem ser exibidos os campos "First Name", "Last Name" e "Zip/Postal Code"
        E devem estar disponíveis os botões "Cancel" e "Continue"

    @CT-031
    Cenário: Validar mensagem de erro com os campos vazios
        Dado que o usuário inicia o checkout com o produto "Sauce Labs Backpack" no carrinho
        Quando clica no botão "Continue" sem preencher os campos
        Então deve ser exibida a mensagem "Error: First Name is required"
        E os três campos devem apresentar indicadores de erro

    @CT-032
    Cenário: Validar mensagem de erro com Last Name e Zip/Postal Code vazios
        Dado que o usuário inicia o checkout com o produto "Sauce Labs Backpack" no carrinho
        Quando informa o First Name "João"
        E mantém os campos Last Name e Zip/Postal Code vazios
        E clica no botão "Continue"
        Então deve ser exibida a mensagem "Error: Last Name is required"
        E os campos Last Name e Zip/Postal Code devem apresentar indicadores de erro

    @CT-033
    Cenário: Validar mensagem de erro com Zip/Postal Code vazio
        Dado que o usuário inicia o checkout com o produto "Sauce Labs Backpack" no carrinho
        Quando informa o First Name "João"
        E informa o Last Name "Testes"
        E mantém o campo Zip/Postal Code vazio
        E clica no botão "Continue"
        Então deve ser exibida a mensagem "Error: Postal Code is required"
        E o campo Zip/Postal Code deve apresentar indicador de erro

    @CT-034
    Cenário: Continuar checkout com os campos obrigatórios preenchidos
        Dado que o usuário inicia o checkout com o produto "Sauce Labs Backpack" no carrinho
        Quando informa o First Name "João"
        E informa o Last Name "Testes"
        E informa o Zip/Postal Code "31000000"
        E clica no botão "Continue"
        Então deve ser direcionado para a página "Checkout: Overview"

    @CT-035
    Cenário: Fechar mensagem de erro do checkout
        Dado que o usuário inicia o checkout com o produto "Sauce Labs Backpack" no carrinho
        Quando clica no botão "Continue" sem preencher os campos
        E clica no ícone de fechamento da mensagem
        Então a mensagem de erro não deve mais ser exibida
        E os indicadores de erro dos campos devem ser removidos

    @CT-036
    Cenário: Atualizar a página Checkout: Your Information
        Dado que o usuário inicia o checkout com o produto "Sauce Labs Backpack" no carrinho
        Quando atualiza a página utilizando F5
        Então deve permanecer na página "Checkout: Your Information"

    @CT-037
    Cenário: Limpar os dados do formulário após atualizar a página
        Dado que o usuário inicia o checkout com o produto "Sauce Labs Backpack" no carrinho
        Quando preenche os campos First Name, Last Name e Zip/Postal Code
        E atualiza a página utilizando F5
        Então deve permanecer na página "Checkout: Your Information"
        E os campos do formulário devem estar vazios

    @CT-038
    Cenário: Cancelar a finalização da compra
        Dado que o usuário inicia o checkout com o produto "Sauce Labs Backpack" no carrinho
        Quando clica no botão "Cancel"
        Então deve ser direcionado para a página "Your Cart"

    @CT-051
    Cenário: Continuar o checkout após limpar a mensagem de erro
        Dado que o usuário inicia o checkout com o produto "Sauce Labs Backpack" no carrinho
        Quando clica no botão "Continue" sem preencher os campos
        Então deve ser exibida a mensagem "Error: First Name is required"
        Quando clica no ícone de fechamento da mensagem
        Então a mensagem de erro não deve mais ser exibida
        E os indicadores de erro dos campos devem ser removidos
        Quando informa o First Name "João"
        E informa o Last Name "Testes"
        E informa o Zip/Postal Code "31000000"
        E clica no botão "Continue"
        Então deve ser direcionado para a página "Checkout: Overview"