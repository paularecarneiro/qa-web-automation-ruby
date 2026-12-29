# frozen_string_literal: true

def login_page
  @login_page ||= LoginPage.new
end

Dado('que estou na tela de login') do
  login_page.abrir
  expect(login_page).to be_na_tela_de_login
end

Dado('que não estou logado') do
  # Garante sessão limpa antes de tentar o acesso direto.
  Capybara.reset_sessions!
end

Quando('informo o usuário {string} e a senha {string}') do |usuario, senha|
  login_page.preencher(usuario: usuario, senha: senha)
end

Quando('confirmo o acesso') do
  login_page.confirmar_acesso
end

Quando('confirmo o acesso sem preencher os campos') do
  login_page.confirmar_acesso
end

Quando('tento acessar diretamente a área restrita') do
  visit '/bem-vindo'
end

Então('devo ver a mensagem de boas-vindas para {string}') do |usuario|
  expect(page).to have_selector('h1', text: "Bem-vindo, #{usuario}!")
  expect(page).to have_current_path('/bem-vindo')
end

Então('devo ver a mensagem {string}') do |mensagem|
  expect(login_page.mensagem_erro).to eq(mensagem)
end

Então('devo permanecer na tela de login') do
  expect(login_page).to be_na_tela_de_login
end

Então('devo ser redirecionado para a tela de login') do
  expect(page).to have_current_path('/login')
  expect(login_page).to be_na_tela_de_login
end
