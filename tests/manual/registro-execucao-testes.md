# Registro de Execução de Testes

**Projeto:** QA-Ecommerce-Testing
**Aplicação:** SauceDemo
**Tipo de teste:** Testes funcionais manuais
**Responsável:** Felipe Gonzalez

## 1. Resumo da execução

| Indicador         | Quantidade |
| ----------------- | ---------: |
| Total de cenários |         52 |
| Passou            |         50 |
| Falhou            |          2 |
| Bloqueado         |          0 |
| Pendente          |          0 |

## 2. Login

**Arquivo de referência:** `cenarios-login.feature`

| ID     | Cenário                                                        | Resultado | Evidência                                          | Observações                                                                                  |
| ------ | -------------------------------------------------------------- | --------- | -------------------------------------------------- | -------------------------------------------------------------------------------------------- |
| CT-001 | Realizar login com credenciais válidas                         | PASSOU    | CT-001-login-sucesso.png                           | Redirecionamento correto para a página de produtos.                                          |
| CT-002 | Realizar login com senha inválida                              | FALHOU    | CT-002-login-senha-invalida.png                    | Mensagem de erro correta, porém apresentada parcialmente cortada na interface. Bug: SCRUM-8. |
| CT-003 | Realizar login com usuário inválido                            | FALHOU    | CT-003-login-usuario-invalida.png                  | Mensagem de erro correta, porém apresentada parcialmente cortada na interface. Bug: SCRUM-8. |
| CT-004 | Realizar login com os campos vazios                            | PASSOU    | —                                                  | Mensagem exibida conforme esperado.                                                          |
| CT-005 | Realizar login com usuário válido e senha vazia                | PASSOU    | —                                                  | Mensagem exibida conforme esperado.                                                          |
| CT-006 | Realizar login com usuário vazio e senha válida                | PASSOU    | —                                                  | Mensagem exibida conforme esperado.                                                          |
| CT-007 | Realizar login com usuário bloqueado                           | PASSOU    | —                                                  | Mensagem exibida conforme esperado.                                                          |
| CT-008 | Fechar mensagem de erro do login mantendo os dados preenchidos | PASSOU    | CT-008-fechar-mensagem-erro-dados-preenchidos.mp4  | Mensagem fechada corretamente e campos permaneceram preenchidos.                             |
| CT-050 | Realizar login com sucesso após exibição de mensagem de erro   | PASSOU    | CT-050-login-sucesso-exibicao-mensagem-de-erro.mp4 | Nova tentativa de login realizada com sucesso e redirecionamento para a página de produtos.  |

## 3. Produtos

**Arquivo de referência:** `cenarios-produtos.feature`

| ID     | Cenário                                              | Resultado | Evidência                                         | Observações                                                                                                |
| ------ | ---------------------------------------------------- | --------- | ------------------------------------------------- | ---------------------------------------------------------------------------------------------------------- |
| CT-009 | Ordenar produtos por nome de A até Z                 | PASSOU    | CT-009-ordenacao-nome-a-z.png                     | Produtos ordenados conforme esperado de A até Z.                                                           |
| CT-010 | Ordenar produtos por nome de Z até A                 | PASSOU    | CT-010-ordenacao-nome-z-a.png                     | Produtos ordenados conforme esperado de Z até A.                                                           |
| CT-011 | Ordenar produtos do mais barato para o mais caro     | PASSOU    | CT-011-ordenacao-preco-menor-maior.png            | Produtos ordenados conforme esperado do mais barato até o mais caro.                                       |
| CT-012 | Ordenar produtos do mais caro para o mais barato     | PASSOU    | CT-012-ordenacao-preco-maior-menor.png            | Produtos ordenados conforme esperado do mais caro até o mais barato.                                       |
| CT-013 | Acessar os detalhes de um produto                    | PASSOU    | CT-013-acessar-detalhes-produto.mp4               | Redirecionamento correto para a página de detalhes do produto.                                             |
| CT-014 | Retornar à página de produtos pelos detalhes         | PASSOU    | CT-014-retornar-listagem-produtos.mp4             | Retorno correto para a página de produtos pelo botão Back to products.                                     |
| CT-015 | Adicionar produto ao carrinho pela tela de detalhes  | PASSOU    | —                                                 | Produto adicionado corretamente e botão alterado para "Remove".                                            |
| CT-016 | Adicionar produto ao carrinho pela listagem          | PASSOU    | CT-016-Adicionar-carrinho-pela-lista-produtos.png | Produto adicionado corretamente, botão alterado para "Remove" e indicador do carrinho atualizado para "1". |
| CT-017 | Verificar a exibição da lista de produtos            | PASSOU    | —                                                 | Produtos exibidos conforme esperado.                                                                       |
| CT-018 | Remover produto do carrinho pela listagem            | PASSOU    | CT-018-remover-produto-listagem.mp4               | Produto removido e indicador de quantidade eliminado.                                                      |
| CT-019 | Remover produto do carrinho pela tela de detalhes    | PASSOU    | CT-019-remover-produto-detalhes.mp4               | Produto removido e indicador de quantidade eliminado.                                                      |
| CT-020 | Verificar informações na tela de detalhes do produto | PASSOU    | —                                                 | Informações exibidas conforme esperado.                                                                    |

## 4. Carrinho de compras

**Arquivo de referência:** `cenarios-carrinho.feature`

| ID     | Cenário                                              | Resultado | Evidência                                       | Observações                                                        |
| ------ | ---------------------------------------------------- | --------- | ----------------------------------------------- | ------------------------------------------------------------------ |
| CT-021 | Verificar informações na tela Your Cart              | PASSOU    | —                                               | As informações são exibidas conforme esperado.                     |
| CT-022 | Remover produto do carrinho                          | PASSOU    | —                                               | O produto foi removido conforme esperado.                          |
| CT-023 | Retornar à página de produtos pelo carrinho          | PASSOU    | —                                               | Retorno para a página de produtos conforme esperado.               |
| CT-024 | Acessar o carrinho sem produtos adicionados          | PASSOU    | —                                               | Direcionamento correto e lista vazia.                              |
| CT-025 | Manter produto no carrinho após atualizar a página   | PASSOU    | CT-025-produto-apos-atualizar.mp4               | O produto permanece após atualizar a página.                       |
| CT-026 | Acessar detalhes do produto pela tela do carrinho    | PASSOU    | —                                               | Acesso aos detalhes conforme esperado.                             |
| CT-027 | Adicionar dois produtos diferentes ao carrinho       | PASSOU    | CT-027-produtos-diferentes-adicionados.mp4      | Os produtos são adicionados ao carrinho conforme esperado.         |
| CT-028 | Remover um produto do carrinho mantendo os demais    | PASSOU    | CT-028-remover-produto-mantendo-demais.mp4      | O produto é removido conforme esperado e o indicador é atualizado. |
| CT-029 | Manter produtos no carrinho após logout e novo login | PASSOU    | CT-029-manter-produtos-carrinho-apos-logout.mp4 | Os produtos são mantidos no carrinho conforme esperado.            |
| CT-052 | Acessar o checkout a partir do carrinho              | PASSOU    | —                                               | Redirecionamento correto para a página Checkout: Your Information. |     |

## 5. Checkout — Your Information

**Arquivo de referência:** `cenarios-checkout.feature`

| ID     | Cenário                                                         | Resultado | Evidência                               | Observações                                                 |
| ------ | --------------------------------------------------------------- | --------- | --------------------------------------- | ----------------------------------------------------------- |
| CT-030 | Verificar informações da tela Checkout: Your Information        | PASSOU    | —                                       | As informações são exibidas conforme esperado.              |
| CT-031 | Validar mensagem de erro com os campos vazios                   | PASSOU    | —                                       | A mensagem é exibida conforme esperado.                     |
| CT-032 | Validar mensagem de erro com Last Name e Zip/Postal Code vazios | PASSOU    | —                                       | A mensagem é exibida conforme esperado.                     |
| CT-033 | Validar mensagem de erro com Zip/Postal Code vazio              | PASSOU    | —                                       | A mensagem é exibida conforme esperado.                     |
| CT-034 | Continuar checkout com os campos obrigatórios preenchidos       | PASSOU    | —                                       | Redirecionamento conforme esperado.                         |
| CT-035 | Fechar mensagem de erro do checkout                             | PASSOU    | —                                       | A mensagem de erro é limpa conforme esperado.               |
| CT-036 | Atualizar a página Checkout: Your Information                   | PASSOU    | —                                       | Permanência na página conforme esperado.                    |
| CT-037 | Limpar os dados do formulário após atualizar a página           | PASSOU    | —                                       | Os campos são limpos conforme esperado.                     |
| CT-038 | Cancelar a finalização da compra                                | PASSOU    | CT-038-cancelar-finalizacao-compra.mp4  | Redirecionamento conforme esperado.                         |
| CT-051 | Continuar o checkout após limpar a mensagem de erro             | PASSOU    | CT-051-continuar-checkout-apos-erro.mp4 | A mensagem é limpa e o checkout continua conforme esperado. |

## 6. Checkout — Overview

**Arquivo de referência:** `cenarios-overview.feature`

| ID     | Cenário                                          | Resultado | Evidência                                | Observações                                                                      |
| ------ | ------------------------------------------------ | --------- | ---------------------------------------- | -------------------------------------------------------------------------------- |
| CT-039 | Verificar informações da tela Checkout: Overview | PASSOU    | CT-039-informacoes-checkout-overview.png | As informações são exibidas conforme esperado.                                   |
| CT-040 | Finalizar a compra                               | PASSOU    | —                                        | Direcionamento para a tela Complete e mensagem exibida conforme esperado.        |
| CT-041 | Cancelar o checkout pela tela Overview           | PASSOU    | CT-041-Cancelar-checkout-overview.mp4    | Direcionamento para a página de produtos e produto permanece com o botão Remove. |
| CT-042 | Acessar detalhes do produto pela tela Overview   | PASSOU    | —                                        | Direcionamento para a tela de detalhes conforme esperado.                        |
| CT-043 | Atualizar a página Checkout: Overview            | PASSOU    | —                                        | As informações permanecem conforme esperado após atualizar a página.             |
| CT-044 | Acessar o carrinho pelo ícone na tela Overview   | PASSOU    | —                                        | Direcionamento para a tela do carrinho conforme esperado.                        |
| CT-049 | Validar o cálculo do total da compra             | PASSOU    | —                                        | O cálculo está correto conforme esperado.                                        |

## 7. Checkout — Complete

**Arquivo de referência:** `cenarios-complete.feature`

| ID     | Cenário                                               | Resultado | Evidência                            | Observações                                                 |
| ------ | ----------------------------------------------------- | --------- | ------------------------------------ | ----------------------------------------------------------- |
| CT-045 | Verificar informações da tela Checkout: Complete      | PASSOU    | CT-045-Informacoes-tela-complete.png | As informações são exibidas conforme esperado.              |
| CT-046 | Retornar à página de produtos após finalizar a compra | PASSOU    | —                                    | Direcionamento para a página de produtos conforme esperado. |
| CT-047 | Gerar PDF do pedido                                   | PASSOU    | —                                    | Janela para salvar o PDF é apresentada.                     |
| CT-048 | Atualizar a página Checkout: Complete                 | PASSOU    | CT-048-atualizar-pagina-complete.png | As informações permanecem conforme esperado.                |

## 8. Registro de defeitos

### SCRUM-8 — [UI] Mensagem de erro do login aparece parcialmente cortada

**Tipo:** Defeito de interface (UI).

**Cenários relacionados:**

- CT-002 — Realizar login com senha inválida.
- CT-003 — Realizar login com usuário inválido.

**Resultado esperado:**

A mensagem de erro deve ser apresentada integralmente e de forma legível.

**Resultado atual:**

A mensagem de erro correta é exibida, porém seu conteúdo aparece parcialmente cortado na interface.

**Evidências:**

- CT-002-login-senha-invalida.png
- CT-003-login-usuario-invalida.png

**Ticket no Jira:** SCRUM-8.

**Status do ticket:** Em análise.

## 9. Observações gerais

- Os 52 cenários documentados foram executados.
- Foram registrados 50 resultados PASSOU e 2 resultados FALHOU.
- Os cenários CT-002 e CT-003 apresentaram o mesmo problema de interface, registrado no Jira como SCRUM-8.
- Nenhum cenário apresentou resultado bloqueado ou permaneceu pendente ao término da execução.
- O defeito SCRUM-8 permanece em análise no Jira.
