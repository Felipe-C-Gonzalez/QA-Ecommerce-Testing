# QA E-commerce Testing

## Sobre o projeto

Este projeto foi desenvolvido para praticar atividades do dia a dia de um profissional de QA, utilizando uma aplicação de comércio eletrônico como ambiente de testes.

O trabalho contempla o reconhecimento da aplicação, elaboração e execução de cenários de testes funcionais manuais, testes exploratórios e automação de testes End-to-End (E2E).

A automação foi desenvolvida com Playwright e TypeScript, utilizando o padrão Page Object Model (POM) para organizar os testes e facilitar a manutenção do código.

O projeto também reúne evidências, registros de execução, documentação dos resultados e identificação de comportamentos inesperados encontrados durante as validações.

## Aplicação em teste

- **Nome:** SauceDemo
- **URL:** https://www.saucedemo.com/

## Escopo do projeto

Foram realizadas as seguintes atividades:

- Reconhecimento e análise das funcionalidades da aplicação.
- Elaboração de cenários de testes utilizando Gherkin.
- Execução de testes funcionais manuais.
- Investigação exploratória com diferentes usuários.
- Registro de resultados e evidências.
- Identificação e documentação de defeitos.
- Investigação de desempenho utilizando Chrome DevTools.
- Automação de testes funcionais End-to-End (E2E) com Playwright e TypeScript, utilizando Page Object Model (POM).
- Configuração de ferramentas de análise estática e padronização de código com ESLint e Prettier.

### Funcionalidades testadas

- Login.
- Listagem e ordenação de produtos.
- Detalhes dos produtos.
- Adição e remoção de produtos do carrinho.
- Persistência dos produtos no carrinho.
- Preenchimento e validação do checkout.
- Revisão e finalização da compra.
- Geração do PDF do pedido.

## Resultados dos testes funcionais

Foram elaborados e executados 52 cenários de testes manuais.

| Resultado | Quantidade |
| --------- | ---------: |
| Passou    |         50 |
| Falhou    |          2 |
| Bloqueado |          0 |
| Pendente  |          0 |
| **Total** |     **52** |

**Taxa de aprovação: 96,15%.**

As duas falhas estão relacionadas ao mesmo problema visual na apresentação da mensagem de erro do login, documentado no Jira como SCRUM-8, atualmente em análise.

## Resultados da automação E2E

A primeira suíte de automação foi planejada com 11 cenários selecionados estrategicamente. Durante a implementação, 1 cenário (CT-052) foi removido por duplicidade de cobertura com o CT-031, resultando em 10 testes automatizados.

O CT-052 foi executado e aprovado nos testes manuais, mas não foi incluído na suíte automatizada.

A execução da suíte no Chromium, realizada em 29/12/2026, apresentou os seguintes resultados:

| Resultado           | Quantidade |
| ------------------- | ---------: |
| Aprovados           |         10 |
| Falhas              |          0 |
| **Total executado** |     **10** |

**Taxa de aprovação: 100%.**

Os detalhes da implementação, dos cenários e da execução estão disponíveis em `docs/automacao-e2e.md`.

A execução foi validada no Chromium. Firefox e WebKit não foram validados devido a limitações do ambiente Windows utilizado no projeto.

## Testes exploratórios

Também foram realizadas investigações utilizando os seguintes usuários especiais da SauceDemo:

- `problem_user`
- `performance_glitch_user`
- `error_user`
- `visual_user`

Durante essas investigações foram observadas inconsistências funcionais, problemas de apresentação visual e diferenças de desempenho.

Para analisar o carregamento da página de produtos, utilizei o Chrome DevTools e comparei os resultados de LCP entre o usuário padrão e o usuário `performance_glitch_user`.

Os resultados e as observações estão documentados em `tests/manual/registro-testes-exploratorios.md`.

## Ferramentas utilizadas

- **Jira:** organização das tarefas, acompanhamento das Sprints e registro de defeitos.
- **Git e GitHub:** controle de versão e armazenamento do projeto.
- **VS Code:** edição dos arquivos e organização da documentação.
- **Chrome DevTools:** inspeção da aplicação e investigação de desempenho.
- **Playwright:** execução dos testes automatizados End-to-End (E2E).
- **TypeScript:** linguagem utilizada no desenvolvimento dos testes.
- **ESLint:** análise estática e identificação de possíveis problemas no código.
- **Prettier:** padronização e formatação do código.

## Status do projeto

O escopo definido para este projeto foi concluído, contemplando o reconhecimento da aplicação, os testes funcionais manuais, as investigações exploratórias, a automação E2E e a documentação dos resultados.

O defeito SCRUM-8 permanece registrado no Jira, com status Em análise. Como a aplicação é de terceiros e não temos acesso ao seu código-fonte, não foi possível implementar uma correção.

Os testes de API não fazem parte deste projeto e serão desenvolvidos separadamente, em um novo repositório.

## Estrutura do projeto

```text
QA-Ecommerce-Testing/
│
├── docs/
│   ├── automacao-e2e.md
│   ├── reconhecimento-aplicacao.md
│   └── relatorio-final-testes.md
│
├── evidence/
│   └── Evidências dos testes funcionais e exploratórios
│
├── tests/
│   ├── e2e/
│   │   ├── pages/
│   │   │   ├── CartPage.ts
│   │   │   ├── CheckoutOverviewPage.ts
│   │   │   ├── CheckoutPage.ts
│   │   │   ├── LoginPage.ts
│   │   │   └── ProductsPage.ts
│   │   │
│   │   ├── cart.spec.ts
│   │   ├── checkout.spec.ts
│   │   ├── checkout-finalization.spec.ts
│   │   ├── login.spec.ts
│   │   └── products.spec.ts
│   │
│   └── manual/
│       ├── cenarios-carrinho.feature
│       ├── cenarios-checkout.feature
│       ├── cenarios-complete.feature
│       ├── cenarios-login.feature
│       ├── cenarios-overview.feature
│       ├── cenarios-produtos.feature
│       ├── registro-execucao-testes.md
│       └── registro-testes-exploratorios.md
│
├── .gitignore
├── .prettierrc.json
├── eslint.config.mjs
├── package.json
├── package-lock.json
├── playwright.config.ts
├── tsconfig.json
└── README.md
```

## Metodologia

O projeto é organizado utilizando Scrum, com planejamento de Sprints, criação de tarefas no Jira e acompanhamento das atividades realizadas.

As alterações e entregas são versionadas utilizando Git e publicadas no GitHub.
