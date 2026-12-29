# QA Web Automation — Ruby, Cucumber e Capybara

Automação de testes Web em BDD, com cenários em português, Page Objects e uma pequena aplicação de demonstração incluída no próprio projeto — assim, a suíte roda localmente, sem depender de nenhum site externo nem de driver de navegador.

## Sobre este projeto

Ruby com Cucumber e Capybara é a stack de automação Web com que mais trabalhei, inclusive na cobertura das eleições presidenciais de 2022. Gosto de escrever os cenários em português e em BDD porque o time inteiro consegue ler — qualidade não pode ser uma caixa-preta.

## O que é testado

Fluxo de login de uma aplicação Web fictícia:

- login com credenciais válidas leva à página de boas-vindas;
- senha inválida exibe mensagem de erro e mantém o usuário na tela de login;
- campos vazios exibem mensagem de validação;
- acesso direto à área restrita sem login redireciona para a tela de login.

Os cenários estão em `features/login.feature`, escritos em Gherkin (português), legíveis também por quem não programa — produto, negócio e desenvolvimento falam a mesma língua.

## Arquitetura

```
qa-web-automation-ruby/
├── app/
│   └── demo_app.rb                  # aplicação Rack de demonstração (login/sucesso/erro)
├── features/
│   ├── login.feature                # cenários BDD em português
│   ├── pages/
│   │   └── login_page.rb            # Page Object da tela de login
│   ├── step_definitions/
│   │   └── login_steps.rb           # passos que ligam o Gherkin às ações
│   └── support/
│       └── env.rb                   # configuração do Capybara e da aplicação
├── cucumber.yml                     # perfis de execução
└── Gemfile                          # dependências
```

Decisões de arquitetura:

- **BDD/Gherkin em português** para documentar comportamento e servir como especificação viva.
- **Page Object** (`LoginPage`) concentra seletores e ações da tela; se a interface mudar, o ajuste é feito em um único lugar, sem tocar nos cenários.
- **Capybara com driver `rack_test`** executa os testes direto contra a aplicação Rack, sem abrir navegador: rápido, estável e ideal para validar regras e fluxos.
- **Aplicação de demonstração** (`app/demo_app.rb`) simula login, sucesso, erro e área restrita, permitindo rodar o projeto em qualquer máquina.

## Como executar

Pré-requisito: Ruby instalado.

```bash
bundle install
bundle exec cucumber
```

Para rodar apenas os cenários de login:

```bash
bundle exec cucumber features/login.feature
```

Usuário de demonstração: `paula.qa` / senha `qualidade123` (dados fictícios, apenas para a aplicação de demonstração).

## Evoluindo para navegador real

A estrutura já está preparada para trocar o driver do Capybara: basta configurar um driver de navegador real em `features/support/env.rb` e apontar `Capybara.app_host` para o ambiente desejado. Cenários, passos e Page Objects permanecem os mesmos — muda apenas onde o teste executa. Em projetos reais, essa é a forma como valido fluxos em navegadores de verdade, mantendo a mesma base de cenários BDD.

## Tecnologias

Ruby · Cucumber · Capybara · BDD/Gherkin · Rack

## Autora

Paula Renata Carneiro — Analista de QA Sênior, CTFL (ISTQB), com experiência em testes de software desde 2012.
LinkedIn: https://www.linkedin.com/in/paula-renata-carneiro/
