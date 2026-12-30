# Relatório de Testes — QA-Ecommerce-Testing

**Aplicação:** SauceDemo  
**Responsável:** Felipe Gonzalez  
**Tipo de teste:** Testes funcionais manuais, exploratórios e automatizados.

## 1. Sobre o projeto

O QA-Ecommerce-Testing foi criado para praticar atividades do dia a dia de um profissional de QA, utilizando a SauceDemo como aplicação de testes.

O trabalho começou com o reconhecimento da aplicação e a elaboração dos cenários de teste. Em seguida, foram realizados testes funcionais manuais e uma investigação exploratória com diferentes usuários disponibilizados pela plataforma.

Posteriormente, foi desenvolvida uma primeira suíte de testes automatizados End-to-End (E2E), utilizando Playwright e TypeScript.

Durante o projeto, utilizei Jira para organizar as atividades e acompanhar o andamento das tarefas, além de Git e GitHub para manter os arquivos, as evidências e o histórico das alterações.

## 2. O que foi testado

Os testes funcionais foram divididos em seis áreas:

- Login.
- Produtos.
- Carrinho de compras.
- Checkout — Your Information.
- Checkout — Overview.
- Checkout — Complete.

Além desses testes, explorei o comportamento da aplicação utilizando os usuários especiais: `problem_user`, `performance_glitch_user`, `error_user` e `visual_user`.

Também foi implementada uma suíte inicial de testes automatizados para validar os principais fluxos de compra.

## 3. Resultado dos testes funcionais

Foram elaborados e executados 52 cenários de testes manuais.

| Resultado | Quantidade |
| --------- | ---------: |
| Passou    |         50 |
| Falhou    |          2 |
| Bloqueado |          0 |
| Pendente  |          0 |
| **Total** |     **52** |

A taxa de aprovação dos testes funcionais foi de 96,15%.

### 3.1 Resultados por funcionalidade

| Funcionalidade              | Cenários | Passou | Falhou |
| --------------------------- | -------: | -----: | -----: |
| Login                       |        9 |      7 |      2 |
| Produtos                    |       12 |     12 |      0 |
| Carrinho                    |       10 |     10 |      0 |
| Checkout — Your Information |       10 |     10 |      0 |
| Checkout — Overview         |        7 |      7 |      0 |
| Checkout — Complete         |        4 |      4 |      0 |
| **Total**                   |   **52** | **50** |  **2** |

### 3.2 Problema encontrado no login

Durante os testes CT-002 e CT-003, observei que a aplicação apresentava a mensagem de erro correta, mas parte do texto ficava cortada na interface.

Como o mesmo problema apareceu nos dois cenários, registrei uma única ocorrência no Jira.

**Ticket:** SCRUM-8

**Título:** [UI] Mensagem de erro do login aparece parcialmente cortada.

**Resultado esperado:** a mensagem deveria aparecer integralmente e permitir a leitura de todo o conteúdo.

**Resultado observado:** a mensagem correta é apresentada, porém parte do texto fica cortada.

O problema foi documentado com capturas de tela e permanece registrado no Jira, com status Em análise.

## 4. Investigação exploratória

Depois dos testes funcionais, explorei a aplicação utilizando os quatro usuários especiais da SauceDemo.

O objetivo foi observar diferenças de comportamento, testar as funcionalidades de outras maneiras e identificar situações que não estavam necessariamente cobertas pelos cenários iniciais.

### 4.1 problem_user

Nesse usuário, encontrei principalmente problemas relacionados aos produtos e ao checkout.

Na listagem de produtos, algumas imagens aparecem quebradas. Também observei inconsistências nos botões de adicionar e remover produtos. Em determinadas situações, o produto aparece no carrinho, mas o botão continua com um estado incompatível.

Outro comportamento observado foi a alteração dos produtos presentes no carrinho após atualizar a página.

Na tela de detalhes, as informações do produto são apresentadas, mas o botão de adição não acompanha corretamente o estado do carrinho.

Durante a investigação do checkout, encontrei um problema no campo Last Name. Não consegui inserir as informações nesse campo, mesmo utilizando o Tab ou selecionando-o diretamente com o mouse.

Por causa disso, não foi possível continuar para as próximas etapas da compra.

### 4.2 performance_glitch_user

Nesse usuário, a principal diferença observada foi o tempo de resposta da aplicação.

Encontrei lentidão no carregamento dos produtos, na utilização do filtro e em diferentes momentos da navegação, como no retorno à listagem, no acesso ao carrinho e no retorno à página inicial.

As funcionalidades continuaram operando, mas algumas ações demoraram consideravelmente mais do que no usuário padrão.

Também investiguei o desempenho utilizando o Chrome DevTools, comparando o usuário `performance_glitch_user` com o `standard_user`.

#### Comparação do LCP

Utilizei a métrica Largest Contentful Paint (LCP), que mede o tempo necessário para apresentar o maior elemento de conteúdo visível da página.

| Tentativa | standard_user | performance_glitch_user |
| --------- | ------------: | ----------------------: |
| 1ª        |        0,05 s |                  5,07 s |
| 2ª        |        0,05 s |                  5,07 s |
| 3ª        |        0,06 s |                  5,04 s |
| **Média** |   **0,053 s** |              **5,06 s** |

Nas três medições, o usuário padrão apresentou resultados classificados como bons pelo DevTools. Já o usuário de desempenho apresentou resultados classificados como ruins.

A diferença média observada foi de aproximadamente cinco segundos.

Essas medições foram realizadas localmente durante a execução dos testes e representam as condições do ambiente utilizado.

Na etapa de geração do PDF, também observei que os textos dos botões mudavam muito rapidamente, embora a janela para salvar o arquivo fosse aberta corretamente.

### 4.3 error_user

Durante a investigação desse usuário, encontrei problemas na ordenação dos produtos e no fluxo de checkout.

Ao utilizar o filtro, a aplicação apresentou um alerta com a seguinte mensagem:

`Sorting is broken! This error has been reported to Backtrace.`

Também observei problemas na adição e remoção de produtos.

Na tela de detalhes, a descrição do produto não era apresentada, embora a imagem, o nome e o preço estivessem visíveis.

No checkout, o campo Last Name também não permitiu o preenchimento. Outro comportamento que chamou atenção foi a possibilidade de continuar para a tela Overview mesmo sem preencher todos os campos obrigatórios.

Na etapa seguinte, o botão Finish não permitiu finalizar a compra.

### 4.4 visual_user

Nesse usuário, concentrei a observação na apresentação visual, sem deixar de verificar o funcionamento das operações.

Na página de produtos, encontrei imagens quebradas, desalinhamento do ícone do carrinho e do menu hambúrguer.

Também observei problemas na ordenação dos preços. A opção de menor para maior apresentou o resultado invertido, enquanto a opção de maior para menor não organizou os produtos corretamente.

Outro ponto foi o preço apresentado para o Sauce Labs Backpack, que apareceu como $0,04.

Na tela Your Cart, o botão Checkout e o ícone do carrinho apresentaram desalinhamento.

Apesar dessas diferenças visuais, as operações de adicionar e remover produtos e o fluxo de checkout funcionaram durante minha investigação.

## 5. Comparação entre os usuários

A utilização dos diferentes perfis permitiu observar comportamentos distintos na aplicação.

| Funcionalidade          | Principal observação                                                    |
| ----------------------- | ----------------------------------------------------------------------- |
| problem_user            | Problemas nas operações com produtos e no preenchimento do checkout.    |
| performance_glitch_user | Lentidão em diferentes etapas da navegação.                             |
| error_user              | Inconsistências na ordenação, no formulário e na finalização da compra. |
| visual_user             | Problemas de apresentação visual, imagens e ordenação.                  |

Nem todos os fluxos puderam ser concluídos. No `problem_user`, o preenchimento do Last Name impediu a continuidade do checkout. No `error_user`, o botão Finish não permitiu finalizar a compra.

Essas situações foram mantidas no registro como limitações encontradas durante a investigação.

## 6. Automação de testes E2E

Após a conclusão dos testes manuais e exploratórios, foi desenvolvida uma primeira suíte de testes automatizados End-to-End utilizando Playwright e TypeScript.

Inicialmente, foram selecionados 11 cenários para automação. Durante a implementação, um cenário foi retirado por apresentar cobertura duplicada em relação ao CT-031, resultando em 10 testes automatizados.

A estrutura utiliza o padrão Page Object Model (POM), separando as interações com as páginas das especificações dos testes.

### 6.1 Resultado da execução

| Resultado | Quantidade |
| --------- | ---------: |
| Aprovado  |         10 |
| Reprovado |          0 |
| **Total** |     **10** |

Os testes foram executados no Chromium em 29/12/2026, com todos os 10 cenários aprovados.

A execução em Firefox e WebKit não foi validada devido a limitações do ambiente Windows utilizado no projeto.

A documentação detalhada da implementação, dos cenários automatizados e dos comandos de execução está disponível em `docs/automacao-e2e.md`.

## 7. Ferramentas utilizadas

Durante o desenvolvimento do projeto, utilizei:

| Ferramenta              | Utilização                                                                |
| ----------------------- | ------------------------------------------------------------------------- |
| Jira                    | Organização das tarefas, acompanhamento da Sprint e registro de defeitos. |
| Git                     | Controle de versão dos arquivos.                                          |
| GitHub                  | Armazenamento do projeto, documentação e evidências.                      |
| VS Code                 | Edição dos arquivos e organização do projeto.                             |
| Chrome DevTools         | Inspeção da aplicação e investigação de desempenho.                       |
| Postman                 | Ferramenta prevista para a próxima etapa de testes de API.                |
| Playwright / TypeScript | Desenvolvimento e execução dos testes automatizados E2E.                  |
| ESLint                  | Análise estática e identificação de problemas no código.                  |
| Prettier                | Padronização da formatação dos arquivos.                                  |

## 8. Considerações finais

Com esse projeto, consegui praticar diferentes atividades relacionadas à rotina de QA.

Comecei pelo reconhecimento da aplicação, organizei os cenários no formato Gherkin, executei os testes manualmente e registrei os resultados. Depois, utilizei os usuários especiais para investigar comportamentos que não estavam contemplados nos testes iniciais.

Também desenvolvi uma primeira suíte de testes automatizados E2E, utilizando Playwright, TypeScript e Page Object Model. Além disso, configurei ferramentas de análise estática e padronização de código.

Ao todo, foram executados 52 cenários funcionais manuais, com 50 aprovações e duas falhas. Na investigação exploratória, foram identificadas inconsistências funcionais, visuais e de desempenho. Na automação E2E, os 10 testes implementados foram aprovados na última execução registrada.

O projeto também permitiu praticar a documentação de defeitos, a organização de evidências, o gerenciamento de atividades no Jira, o versionamento com Git e a análise de resultados.

Com a conclusão dos testes manuais, exploratórios e da primeira suíte de automação E2E, a próxima etapa planejada será o estudo e a execução de testes de API utilizando Postman.
