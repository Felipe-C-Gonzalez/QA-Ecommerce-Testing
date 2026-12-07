# language: pt

Funcionalidade: Finalização da compra na aplicação SauceDemo

  @CT-045
  Cenário: Verificar informações da tela Checkout: Complete
    Dado que o usuário concluiu uma compra e acessa a página "Checkout: Complete"
    Então deve ser exibida a mensagem "Thank you for your order!"
    E deve ser exibida a informação sobre o despacho do pedido
    E devem estar disponíveis os botões "Back Home" e "Generate PDF order"

  @CT-046
  Cenário: Retornar à página de produtos após finalizar a compra
    Dado que o usuário concluiu uma compra e acessa a página "Checkout: Complete"
    Quando clica no botão "Back Home"
    Então deve ser direcionado para a página de produtos

  @CT-047
  Cenário: Gerar PDF do pedido
    Dado que o usuário concluiu uma compra e acessa a página "Checkout: Complete"
    Quando clica no botão "Generate PDF order"
    Então deve ser apresentada a opção de salvar o arquivo PDF do pedido

  @CT-048
  Cenário: Atualizar a página Checkout: Complete
    Dado que o usuário concluiu uma compra e acessa a página "Checkout: Complete"
    Quando atualiza a página utilizando F5
    Então o botão "Generate PDF order" não deve mais ser exibido