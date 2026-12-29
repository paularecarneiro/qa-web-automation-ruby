# language: pt
Funcionalidade: Login de usuário
  Como usuário cadastrado
  Quero acessar minha conta com usuário e senha
  Para utilizar a área restrita da aplicação

  Cenário: Login com credenciais válidas
    Dado que estou na tela de login
    Quando informo o usuário "paula.qa" e a senha "qualidade123"
    E confirmo o acesso
    Então devo ver a mensagem de boas-vindas para "paula.qa"

  Cenário: Login com senha inválida
    Dado que estou na tela de login
    Quando informo o usuário "paula.qa" e a senha "senha-errada"
    E confirmo o acesso
    Então devo ver a mensagem "Usuário ou senha inválidos. Tente novamente."
    E devo permanecer na tela de login

  Cenário: Login com campos vazios
    Dado que estou na tela de login
    Quando confirmo o acesso sem preencher os campos
    Então devo ver a mensagem "Informe usuário e senha para continuar."
    E devo permanecer na tela de login

  Cenário: Acesso à área restrita sem estar logado
    Dado que não estou logado
    Quando tento acessar diretamente a área restrita
    Então devo ser redirecionado para a tela de login
