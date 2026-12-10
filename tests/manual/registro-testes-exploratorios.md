# Registro de Testes Exploratórios

**Projeto:** QA-Ecommerce-Testing  
**Aplicação:** SauceDemo  
**Tipo de teste:** Testes exploratórios manuais  
**Responsável:** Felipe Gonzalez

## 1. Objetivo

Investigar o comportamento da aplicação SauceDemo utilizando diferentes usuários, identificando possíveis inconsistências funcionais, visuais e de desempenho.

A investigação utiliza o `standard_user` como referência para comparação com os usuários especiais disponibilizados pela aplicação.

## 2. Usuários investigados

| Usuário | Objetivo da investigação |
|---|---|
| standard_user | Referência para comparação de comportamento e desempenho. |
| problem_user | Investigar inconsistências funcionais e comportamentos inesperados. |
| performance_glitch_user | Investigar lentidão e desempenho durante a utilização da aplicação. |
| error_user | Investigar erros e inconsistências nas funcionalidades. |
| visual_user | Investigar problemas de apresentação visual e organização dos elementos. |

## 3. Investigação — problem_user

**Usuário:** `problem_user`  
**Senha:** `secret_sauce`

### 3.1 Produtos

**Exibição da lista de produtos**

Foram observados os seguintes comportamentos:

- Algumas imagens dos produtos aparecem quebradas.
- O botão "Remove" não permite remover o produto e permanece sem resposta.
- O botão "Add to cart" funciona somente para alguns produtos.
- Após adicionar determinados produtos, não é possível removê-los pela listagem.
- O indicador de quantidade do carrinho apresenta o número de produtos corretamente.

**Persistência dos produtos após atualização da página**

Ao adicionar produtos ao carrinho e atualizar a página de produtos, foram observadas alterações inesperadas:

- Alguns produtos adicionados deixam de aparecer no carrinho.
- Permanecem somente os produtos "Sauce Labs Backpack" e "Sauce Labs Bike Light".
- Os botões desses produtos permanecem com o texto "Remove", porém não permitem a remoção.

### 3.2 Detalhes do produto

Ao acessar os detalhes de um produto que já está no carrinho, foi observado:

- O botão deveria apresentar o texto "Remove", indicando que o produto já foi adicionado.
- O botão permanece com o texto "Add to cart", mesmo quando o produto está no carrinho.
- A imagem, o nome, a descrição e o preço são apresentados conforme esperado.
- O botão "Back to products" funciona corretamente.

**Filtro de produtos**

- As opções disponíveis no campo de ordenação não apresentam funcionamento correto.

### 3.3 Your Cart

**Exibição do carrinho**

- As informações são exibidas conforme esperado.
- O produto pode ser removido pelo botão "Remove".
- O botão "Continue Shopping" funciona corretamente.
- Após atualizar a página, o usuário permanece na tela do carrinho e as informações continuam sendo exibidas.

**Detalhes acessados pelo carrinho**

- As informações do produto são exibidas conforme esperado.
- O botão "Add to cart" não apresenta o comportamento esperado, permanecendo sem resposta para um produto que já está no carrinho.
- O botão "Back to products" funciona corretamente.

### 3.4 Checkout — Your Information

Foi identificada uma inconsistência no preenchimento do formulário:

- Não foi possível preencher corretamente todos os campos.
- Ao preencher o campo "First Name" e avançar para "Last Name", as informações digitadas continuam sendo inseridas no campo "First Name".
- O comportamento permanece mesmo utilizando a tecla Tab ou selecionando o campo com o cursor do mouse.
- O campo "Zip/Postal Code" funciona corretamente.
- As validações dos campos obrigatórios funcionam conforme esperado.

**Limitação da investigação:**

Não foi possível prosseguir para as próximas etapas do checkout, pois o campo "Last Name" não permite o preenchimento e é obrigatório para continuar.

## 4. Investigação — performance_glitch_user

**Usuário:** `performance_glitch_user`  
**Senha:** `secret_sauce`

### 4.1 Produtos

**Exibição da lista de produtos**

- Após realizar o login, o carregamento da página de produtos apresenta lentidão.
- Os produtos são exibidos conforme esperado.
- Os botões "Add to cart" e "Remove" funcionam corretamente.
- O indicador de quantidade do carrinho funciona corretamente.
- O campo de ordenação apresenta lentidão durante a utilização, dando a impressão de travamento.

### 4.2 Detalhes do produto

- As informações são exibidas conforme esperado.
- Os botões "Add to cart" e "Remove" funcionam corretamente.
- O indicador de quantidade do carrinho apresenta o comportamento esperado.
- O retorno para a página de produtos pelo botão "Back to products" apresenta lentidão.

### 4.3 Your Cart

- As informações são exibidas conforme esperado.
- A navegação pelo botão "Continue Shopping" apresenta lentidão.
- O produto pode ser removido pelo botão "Remove".
- O botão "Continue" funciona conforme esperado.

### 4.4 Checkout — Your Information

- A tela é exibida conforme esperado.
- As mensagens dos campos obrigatórios são apresentadas corretamente.
- O botão de fechamento das mensagens funciona corretamente.
- Ao atualizar a página, os campos são limpos.
- O botão "Cancel" funciona corretamente.

### 4.5 Checkout — Overview

- As informações são exibidas conforme esperado.
- O cálculo dos produtos está correto.
- O botão "Cancel" funciona corretamente, porém o redirecionamento para a página de produtos apresenta lentidão.

### 4.6 Checkout — Complete

- As informações são exibidas conforme esperado.
- Ao clicar em "Generate PDF order", os textos dos botões sofrem alterações muito rápidas, impossibilitando a leitura do conteúdo apresentado.
- A janela para salvar o PDF é aberta corretamente.
- O botão "Back Home" funciona, porém a navegação apresenta lentidão.

### 4.7 Investigação de desempenho — Largest Contentful Paint (LCP)

**Objetivo:**

Comparar o tempo de renderização do maior elemento de conteúdo da página de produtos entre o usuário padrão e o usuário especial `performance_glitch_user`.

**Ferramenta utilizada:** Chrome DevTools — Performance.

**Resultados das medições:**

| Tentativa | standard_user | performance_glitch_user |
|---|---:|---:|
| 1ª | 0,05 s | 5,07 s |
| 2ª | 0,05 s | 5,07 s |
| 3ª | 0,06 s | 5,04 s |
| **Média** | **0,053 s** | **5,06 s** |

**Classificação apresentada pelo DevTools:**

- `standard_user`: Good.
- `performance_glitch_user`: Poor.

**Análise dos resultados:**

Nas três medições realizadas, o `standard_user` apresentou valores de LCP entre 0,05 e 0,06 segundos.

O `performance_glitch_user` apresentou valores entre 5,04 e 5,07 segundos.

Foi observada uma diferença média aproximada de 5 segundos entre os usuários.

**Conclusão:**

As medições indicam uma diferença consistente no tempo de renderização do conteúdo principal da página de produtos ao utilizar o `performance_glitch_user`.

Os resultados são medições locais realizadas no ambiente de teste e não representam, isoladamente, uma avaliação geral de desempenho da aplicação.

**Evidências das medições:**

**standard_user:**
- `EXP-LCP-produtos-standard-user-tentativa-01.png`
- `EXP-LCP-produtos-standard-user-tentativa-02.png`
- `EXP-LCP-produtos-standard-user-tentativa-03.png`

**performance_glitch_user:**
- `EXP-LCP-produtos-performance-glitch-user-tentativa-01.png`
- `EXP-LCP-produtos-performance-glitch-user-tentativa-02.png`
- `EXP-LCP-produtos-performance-glitch-user-tentativa-03.png`

## 5. Investigação — error_user

**Usuário:** `error_user`  
**Senha:** `secret_sauce`

### 5.1 Produtos

**Exibição da lista de produtos**

- Os produtos são exibidos conforme esperado.
- Ao utilizar o campo de ordenação, é apresentado um alerta com a mensagem:

`Sorting is broken! This error has been reported to Backtrace.`

- A adição de produtos ao carrinho apresenta inconsistências.
- Somente alguns produtos podem ser adicionados.
- Após adicionar determinados produtos, não é possível removê-los pela listagem.
- O indicador de quantidade do carrinho funciona corretamente.

### 5.2 Detalhes do produto

- São exibidos a imagem, o nome, o preço e o botão do produto.
- A descrição do produto não é apresentada.
- O botão permanece com o texto "Remove" e não apresenta o funcionamento esperado.

### 5.3 Your Cart

- As informações são exibidas conforme esperado.
- O produto pode ser removido corretamente.
- O indicador de quantidade do carrinho funciona conforme esperado.

### 5.4 Checkout — Your Information

- O formulário é exibido conforme esperado.
- Não é possível preencher corretamente o campo "Last Name".
- É possível preencher os campos "First Name" e "Zip/Postal Code".
- O botão "Cancel" funciona corretamente.
- Mesmo sem preencher todos os campos obrigatórios, a aplicação permite avançar para a tela "Checkout: Overview".

### 5.5 Checkout — Overview

- As informações são exibidas conforme esperado.
- O cálculo dos valores funciona corretamente.
- O botão "Finish" não permite finalizar a compra.
- O botão "Cancel" funciona conforme esperado.

**Limitação da investigação:**

Não foi possível concluir a compra com esse usuário devido ao comportamento apresentado pelo botão "Finish".

## 6. Investigação — visual_user

**Usuário:** `visual_user`  
**Senha:** `secret_sauce`

### 6.1 Produtos

Foram observadas as seguintes inconsistências visuais e funcionais:

- Algumas imagens dos produtos aparecem quebradas.
- O ícone do carrinho está desalinhado.
- O menu hambúrguer apresenta desalinhamento.
- A ordenação do menor para o maior preço apresenta resultado invertido.
- A ordenação do maior para o menor preço não funciona corretamente.
- O produto "Sauce Labs Backpack" apresenta imagem quebrada.
- O preço apresentado para o "Sauce Labs Backpack" aparenta estar incorreto, exibindo o valor de $0,04.

### 6.2 Detalhes do produto

- As informações são exibidas conforme esperado.
- O botão de adição e remoção funciona corretamente.
- O botão "Back to products" funciona corretamente.

### 6.3 Your Cart

- O botão "Checkout" apresenta desalinhamento na parte superior da tela.
- O ícone do carrinho está desalinhado.
- As informações são exibidas conforme esperado.
- O produto pode ser removido corretamente.

### 6.4 Checkout — Your Information

- O formulário é exibido conforme esperado.
- Os campos obrigatórios apresentam as validações esperadas quando não são preenchidos.
- Os botões "Cancel" e "Continue" funcionam corretamente.

### 6.5 Checkout — Overview

- As informações são exibidas conforme esperado.
- O cálculo dos valores está correto.
- O botão "Cancel" direciona para a página esperada.
- O botão "Finish" finaliza a compra conforme esperado.

### 6.6 Checkout — Complete

- As informações são exibidas conforme esperado.
- O botão "Back Home" funciona corretamente.
- O botão "Generate PDF order" funciona conforme esperado.

## 7. Comparação entre os usuários

Durante a investigação, foram identificadas diferenças de comportamento entre os usuários especiais e o usuário padrão.

| Aspecto investigado | problem_user | performance_glitch_user | error_user | visual_user |
|---|---|---|---|---|
| Imagens dos produtos | Quebradas | Sem problema relatado | Sem problema relatado | Quebradas |
| Ordenação | Não funciona corretamente | Apresenta lentidão | Apresenta alerta de erro | Resultados incorretos |
| Adição e remoção | Funcionamento inconsistente | Funcionamento correto | Funcionamento inconsistente | Sem problema relatado |
| Campo Last Name | Não permite preenchimento | Sem problema relatado | Não permite preenchimento | Sem problema relatado |
| Desempenho | Sem medição específica | Lentidão observada e medida | Sem medição específica | Sem lentidão relatada |
| Apresentação visual | Inconsistências identificadas | Sem problema relatado | Descrição ausente nos detalhes | Elementos desalinhados e imagens quebradas |
| Finalização da compra | Não foi possível avançar | Funcionamento correto | Botão Finish não funciona | Funcionamento correto |

*Observação: "Sem problema relatado" significa que não houve registro de inconsistência naquela área durante esta investigação. Não representa uma certificação de ausência de defeitos.*

## 8. Registro de possíveis defeitos

Os comportamentos inesperados identificados durante a investigação serão analisados individualmente antes da abertura de novos tickets no Jira.

A análise deverá considerar:

- Usuário utilizado.
- Funcionalidade afetada.
- Comportamento observado.
- Comportamento esperado.
- Passos necessários para reprodução.
- Evidências disponíveis.
- Possibilidade de reprodução.
- Relação com defeitos já registrados no projeto.

Nenhum novo ticket de defeito deverá ser aberto sem análise e evidência suficiente.

## 9. Limitações da investigação

Durante as investigações foram encontrados impedimentos que limitaram a continuidade de determinados fluxos:

- `problem_user`: não foi possível avançar para as etapas seguintes do checkout devido ao problema de preenchimento do campo Last Name.
- `error_user`: não foi possível concluir a compra devido ao comportamento do botão Finish.
- `performance_glitch_user`: foram observadas lentidões nas navegações, mas os tempos das transições individuais ainda não foram medidos.

Essas limitações também fazem parte dos resultados da investigação exploratória.

## 10. Observações gerais

- A investigação foi realizada utilizando os quatro usuários especiais da SauceDemo.
- O `standard_user` foi utilizado como referência na comparação de desempenho.
- Foram observados comportamentos funcionais, visuais e de desempenho.
- Os resultados foram documentados conforme o comportamento observado durante a utilização da aplicação.
- Os possíveis defeitos deverão ser analisados antes da abertura de tickets no Jira.
- As evidências deverão ser armazenadas na pasta `evidence/`, utilizando a identificação `EXP` para diferenciá-las das evidências dos testes funcionais.