# Documentação da Automação E2E

## 1. Objetivo da automação

A automação de testes End-to-End (E2E) foi desenvolvida com o objetivo de validar os principais fluxos funcionais da aplicação SauceDemo, verificando o comportamento do sistema desde o acesso até a finalização de uma compra.

A primeira suíte foi planejada a partir de 11 cenários selecionados estrategicamente dos testes funcionais manuais. Após a revisão da cobertura, foram implementados 10 testes automatizados.

Os testes foram desenvolvidos utilizando Playwright e TypeScript, com aplicação do padrão Page Object Model (POM), visando organizar os elementos e as ações das páginas, facilitar a manutenção e favorecer a reutilização de código.

A execução e os resultados da suíte foram registrados para demonstrar a cobertura automatizada e validar o funcionamento dos principais fluxos da aplicação.

## 2. Tecnologias e ambiente

A automação foi desenvolvida em TypeScript, utilizando Playwright Test para criação e execução dos cenários.

O projeto utiliza Node.js e npm para gerenciamento das dependências. Também foram configurados ESLint e Prettier para análise e padronização do código.

Os testes foram executados no Chromium, navegador utilizado nas validações desta suíte.

## 3. Instalação das dependências

Para executar os testes automatizados, é necessário ter o Node.js e o npm instalados.

Com o projeto aberto no terminal, na pasta raiz, execute os comandos:

**1. Instalar as dependências do projeto:**

```bash
npm ci
```

Esse comando instala as dependências utilizando as versões registradas no arquivo `package-lock.json`.

**2. Instalar o navegador Chromium utilizado nos testes:**

```bash
npx playwright install chromium
```

Após a instalação, o ambiente estará preparado para executar a suíte de testes automatizados.

## 4. Estrutura dos arquivos

Os testes automatizados estão organizados dentro de `tests/e2e/`. A pasta `pages/` reúne as classes responsáveis pelas páginas da aplicação, enquanto os arquivos `.spec.ts` contêm os cenários automatizados.

```text
tests/
└── e2e/
    ├── pages/
    │   ├── CartPage.ts
    │   ├── CheckoutOverviewPage.ts
    │   ├── CheckoutPage.ts
    │   ├── LoginPage.ts
    │   └── ProductsPage.ts
    │
    ├── cart.spec.ts
    ├── checkout.spec.ts
    ├── checkout-finalization.spec.ts
    ├── login.spec.ts
    └── products.spec.ts
```

A separação entre as classes de páginas e os arquivos de testes permite manter os elementos e as ações da aplicação separados das validações realizadas em cada cenário.

## 5. Page Object Model (POM)

Foi utilizado o padrão Page Object Model (POM) para organizar a automação. Cada classe representa uma página ou etapa da aplicação e reúne os elementos e as ações utilizados durante os testes.

As classes implementadas foram:

- **LoginPage:** responsável pelo acesso à aplicação e preenchimento das credenciais.
- **ProductsPage:** reúne as ações relacionadas à listagem de produtos e ao carrinho.
- **CartPage:** contém as operações realizadas na tela do carrinho.
- **CheckoutPage:** responsável pelo preenchimento e pela validação dos campos do checkout.
- **CheckoutOverviewPage:** reúne os elementos utilizados na revisão dos produtos e dos valores da compra.

Os arquivos de testes utilizam essas classes para executar as ações e realizar as validações. Dessa forma, os testes ficam mais organizados e evitam a repetição de código relacionado à interação com as páginas.

## 6. Cenários automatizados

A suíte implementada contém 10 cenários, distribuídos em cinco arquivos de teste:

| Arquivo                         | ID     | Cenário                                                   |
| ------------------------------- | ------ | --------------------------------------------------------- |
| `login.spec.ts`                 | CT-001 | Login com credenciais válidas                             |
| `products.spec.ts`              | CT-016 | Adicionar produto ao carrinho pela listagem               |
| `products.spec.ts`              | CT-018 | Remover produto do carrinho pela listagem                 |
| `cart.spec.ts`                  | CT-025 | Manter produto no carrinho após atualizar a página        |
| `cart.spec.ts`                  | CT-027 | Adicionar dois produtos diferentes ao carrinho            |
| `cart.spec.ts`                  | CT-028 | Remover um produto do carrinho mantendo os demais         |
| `checkout.spec.ts`              | CT-031 | Validar mensagem de erro com os campos vazios             |
| `checkout.spec.ts`              | CT-034 | Continuar checkout com os campos obrigatórios preenchidos |
| `checkout-finalization.spec.ts` | CT-040 | Finalizar a compra                                        |
| `checkout-finalization.spec.ts` | CT-049 | Validar o cálculo do total da compra                      |

O CT-052 estava entre os cenários inicialmente selecionados, mas foi retirado durante a implementação por apresentar cobertura duplicada em relação ao CT-031.

## 7. Comandos de execução

Os testes podem ser executados pelo terminal, a partir da pasta raiz do projeto.

**Executar a suíte no Chromium:**

```bash
npm run test:chromium
```

**Executar os testes com o navegador visível:**

```bash
npm run test:headed
```

**Abrir a interface interativa do Playwright:**

```bash
npm run test:ui
```

**Executar todos os projetos de navegador configurados:**

```bash
npm test
```

**Abrir o relatório HTML da última execução:**

```bash
npx playwright show-report
```

### Análise e formatação do código

Além da execução dos testes, o projeto possui comandos para verificar e manter a padronização dos arquivos.

**Executar a análise de código com ESLint:**

```bash
npm run lint
```

**Corrigir automaticamente problemas identificados pelo ESLint:**

```bash
npm run lint:fix
```

**Formatar os arquivos com Prettier:**

```bash
npm run format
```

**Verificar se os arquivos estão formatados corretamente:**

```bash
npm run format:check
```

A suíte validada nesta etapa foi executada no Chromium, utilizando o comando `npm run test:chromium`.

## 8. Resultados da execução

A suíte foi executada em 29/12/2026, utilizando o Chromium. Todos os 10 cenários foram concluídos com sucesso.

| Informação         | Resultado     |
| ------------------ | ------------- |
| Navegador          | Chromium      |
| Total de testes    | 10            |
| Aprovados          | 10            |
| Falhas             | 0             |
| Workers utilizados | 6             |
| Tempo total        | 11,6 segundos |
| Taxa de aprovação  | 100%          |

O relatório HTML gerado pelo Playwright também foi consultado para conferir o resultado individual de cada cenário.

Para acessar o relatório da última execução, utilize:

```bash
npx playwright show-report
```

## 9. Limitações e observações

Embora o Playwright esteja configurado com os projetos Chromium, Firefox e WebKit, a execução validada nesta etapa foi realizada somente no Chromium.

Durante as tentativas de utilização do Firefox e do WebKit, foram encontradas restrições de segurança do Windows (Smart App Control e Code Integrity), que impediram a execução desses navegadores no ambiente utilizado.

Por esse motivo, os resultados apresentados nesta documentação consideram exclusivamente os testes executados no Chromium. Não foram realizadas validações cross-browser nesta etapa.
