# frozen_string_literal: true

require 'capybara/dsl'

# Page Object da tela de login.
# Concentra seletores e ações da página: se a interface mudar,
# o ajuste é feito aqui, sem tocar nos cenários nem nos passos.
class LoginPage
  include Capybara::DSL

  def abrir
    visit '/login'
    self
  end

  def preencher(usuario:, senha:)
    fill_in 'Usuário', with: usuario
    fill_in 'Senha', with: senha
    self
  end

  def confirmar_acesso
    click_button 'Entrar'
    self
  end

  def fazer_login(usuario:, senha:)
    abrir
    preencher(usuario: usuario, senha: senha)
    confirmar_acesso
  end

  def mensagem_erro
    find('.erro').text
  end

  def na_tela_de_login?
    has_selector?('h1', text: 'Acesse sua conta') && has_button?('Entrar')
  end
end
