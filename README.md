# QA E-commerce Testing

## Sobre o projeto

Este projeto foi criado para praticar atividades do dia a dia de um profissional de QA, utilizando uma aplicação de comércio eletrônico como ambiente de testes.

O trabalho começou pelo reconhecimento da aplicação, elaboração de cenários de teste e execução de testes funcionais manuais. Também foram realizadas investigações exploratórias para observar comportamentos diferentes entre os usuários disponibilizados pela plataforma.

A ideia é continuar desenvolvendo o projeto, avançando posteriormente para a automação de testes e testes de API.

## Aplicação em teste

- **Nome:** SauceDemo
- **URL:** https://www.saucedemo.com/

## Escopo do projeto

Até o momento, foram trabalhadas as seguintes atividades:

- Reconhecimento e análise das funcionalidades da aplicação.
- Elaboração de cenários de testes utilizando Gherkin.
- Execução de testes funcionais manuais.
- Investigação exploratória com diferentes usuários.
- Registro de resultados e evidências.
- Identificação e documentação de defeitos.
- Investigação de desempenho utilizando Chrome DevTools.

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

Foram elaborados e executados 51 cenários de testes manuais.

| Resultado | Quantidade |
|---|---:|
| Passou | 49 |
| Falhou | 2 |
| Bloqueado | 0 |
| Pendente | 0 |
| **Total** | **51** |

As duas falhas estão relacionadas ao mesmo problema visual na apresentação da mensagem de erro do login, documentado no Jira.

## Testes exploratórios

Também foram realizadas investigações utilizando os seguintes usuários especiais da SauceDemo:

- `problem_user`
- `performance_glitch_user`
- `error_user`
- `visual_user`

Durante essas investigações foram observadas inconsistências funcionais, problemas de apresentação visual e diferenças de desempenho.

Para analisar o carregamento da página de produtos, utilizei o Chrome DevTools e comparei os resultados de LCP entre o usuário padrão e o usuário `performance_glitch_user`.

Os resultados e as observações estão documentados no registro de testes exploratórios.

## Ferramentas utilizadas

- **Jira:** organização das tarefas, acompanhamento das Sprints e registro de defeitos.
- **Git e GitHub:** controle de versão e armazenamento do projeto.
- **VS Code:** edição dos arquivos e organização da documentação.
- **Chrome DevTools:** inspeção da aplicação e investigação de desempenho.

## Próximas etapas

O projeto continuará evoluindo com atividades voltadas à automação e aos testes de API.

Tecnologias previstas:

- **Playwright:** automação de testes E2E.
- **TypeScript:** desenvolvimento dos testes automatizados.
- **Postman:** testes de API.

## Estrutura do projeto

```text
QA-Ecommerce-Testing/
│
├── docs/
│   ├── reconhecimento-aplicacao.md
│   └── relatorio-final-testes.md
│
├── evidence/
│   ├── Evidências dos testes funcionais
│   └── Evidências dos testes exploratórios
│
├── tests/
│   ├── manual/
│   │   ├── cenarios-login.feature
│   │   ├── cenarios-produtos.feature
│   │   ├── cenarios-carrinho.feature
│   │   ├── cenarios-checkout.feature
│   │   ├── cenarios-overview.feature
│   │   ├── cenarios-complete.feature
│   │   ├── registro-execucao-testes.md
│   │   └── registro-testes-exploratorios.md
│   │
│   ├── api/
│   │
│   └── e2e/
│
└── README.md
```

## Metodologia

O projeto é organizado utilizando Scrum, com planejamento de Sprints, criação de tarefas no Jira e acompanhamento das atividades realizadas.

As alterações e entregas são versionadas utilizando Git e publicadas no GitHub.