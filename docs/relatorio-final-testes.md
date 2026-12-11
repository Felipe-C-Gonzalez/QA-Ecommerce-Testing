# Relatório de Testes — QA-Ecommerce-Testing

**Aplicação:** SauceDemo  
**Responsável:** Felipe Gonzalez  
**Tipo de teste:** Testes manuais funcionais e exploratórios

## 1. Sobre o projeto

O QA-Ecommerce-Testing foi criado para praticar atividades do dia a dia de um profissional de QA, utilizando a SauceDemo como aplicação de testes.

O trabalho começou com o reconhecimento da aplicação e a elaboração dos cenários de teste. Depois, foram realizados testes funcionais manuais e uma investigação exploratória com diferentes usuários disponibilizados pela plataforma.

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

## 3. Resultado dos testes funcionais

Foram elaborados e executados 51 cenários de testes manuais.

| Resultado | Quantidade |
|---|---:|
| Passou | 49 |
| Falhou | 2 |
| Bloqueado | 0 |
| Pendente | 0 |
| **Total** | **51** |

### 3.1 Resultados por funcionalidade

| Funcionalidade | Cenários | Passou | Falhou |
|---|---:|---:|---:|
| Login | 9 | 7 | 2 |
| Produtos | 12 | 12 | 0 |
| Carrinho | 9 | 9 | 0 |
| Checkout — Your Information | 10 | 10 | 0 |
| Checkout — Overview | 7 | 7 | 0 |
| Checkout — Complete | 4 | 4 | 0 |
| **Total** | **51** | **49** | **2** |

### 3.2 Problema encontrado no login

Durante os testes CT-002 e CT-003, observei que a aplicação apresentava a mensagem de erro correta, mas parte do texto ficava cortada na interface.

Como o mesmo problema apareceu nos dois cenários, registrei uma única ocorrência no Jira.

**Ticket:** SCRUM-8

**Título:** [UI] Mensagem de erro do login aparece parcialmente cortada.

**Resultado esperado:** a mensagem deveria aparecer integralmente e permitir a leitura de todo o conteúdo.

**Resultado observado:** a mensagem correta é apresentada, porém parte do texto fica cortada.

O problema foi documentado com capturas de tela e permanece registrado no Jira, aguardando resolução.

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
|---|---:|---:|
| 1ª | 0,05 s | 5,07 s |
| 2ª | 0,05 s | 5,07 s |
| 3ª | 0,06 s | 5,04 s |
| **Média** | **0,053 s** | **5,06 s** |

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

| Funcionalidade | Principal observação |
|---|---|
| problem_user | Problemas nas operações com produtos e no preenchimento do checkout. |
| performance_glitch_user | Lentidão em diferentes etapas da navegação. |
| error_user | Inconsistências na ordenação, no formulário e na finalização da compra. |
| visual_user | Problemas de apresentação visual, imagens e ordenação. |

Nem todos os fluxos puderam ser concluídos. No `problem_user`, o preenchimento do Last Name impediu a continuidade do checkout. No `error_user`, o botão Finish não permitiu finalizar a compra.

Essas situações foram mantidas no registro como limitações encontradas durante a investigação.

## 6. Ferramentas utilizadas

Durante o desenvolvimento do projeto, utilizei:

| Ferramenta | Utilização |
|---|---|
| Jira | Organização das tarefas, acompanhamento da Sprint e registro de defeitos. |
| Git | Controle de versão dos arquivos. |
| GitHub | Armazenamento do projeto, documentação e evidências. |
| VS Code | Edição dos arquivos e organização do projeto. |
| Chrome DevTools | Inspeção da aplicação e investigação de desempenho. |
| Postman | Conhecimentos de testes de API no contexto da preparação técnica. |
| Playwright / TypeScript | Tecnologias previstas para a próxima etapa de automação. |

## 7. Considerações finais

Com esse projeto, consegui praticar diferentes atividades relacionadas à rotina de QA.

Comecei pelo reconhecimento da aplicação, organizei os cenários no formato Gherkin, executei os testes manualmente e registrei os resultados. Depois, utilizei os usuários especiais para investigar comportamentos que não estavam contemplados nos testes iniciais.

Também tive contato com o gerenciamento das atividades no Jira, versionamento pelo Git, publicação no GitHub e utilização do Chrome DevTools para analisar o carregamento das páginas.

Ao todo, foram executados 51 cenários funcionais, com 49 aprovações e duas falhas. Na investigação exploratória, foram identificadas inconsistências funcionais, visuais e de desempenho.

O projeto também permitiu praticar a documentação de defeitos, a organização de evidências e a análise de resultados.

Esta etapa representa a conclusão dos testes manuais e exploratórios planejados para a Sprint 2. O próximo objetivo será avançar para a automação dos testes, aproveitando os cenários e o conhecimento adquiridos durante esta fase.