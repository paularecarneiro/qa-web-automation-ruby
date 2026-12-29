# frozen_string_literal: true

require 'rack'

# Aplicação Rack de demonstração: simula um fluxo de login simples
# para que a suíte de testes rode localmente, sem site externo.
#
# Rotas:
#   GET  /login     -> formulário de login
#   POST /login     -> valida credenciais e redireciona
#   GET  /bem-vindo -> área restrita (exige sessão)
#   GET  /sair      -> encerra a sessão
class DemoApp
  USUARIO_VALIDO = 'paula.qa'
  SENHA_VALIDA = 'qualidade123'

  def call(env)
    requisicao = Rack::Request.new(env)

    case [requisicao.request_method, requisicao.path]
    when ['GET', '/'], ['GET', '/login']
      pagina_login(requisicao)
    when ['POST', '/login']
      processar_login(requisicao)
    when ['GET', '/bem-vindo']
      pagina_bem_vindo(requisicao)
    when ['GET', '/sair']
      sair
    else
      [404, { 'content-type' => 'text/html; charset=utf-8' }, ['Página não encontrada']]
    end
  end

  private

  def pagina_login(requisicao, erro: nil)
    mensagem = erro ? %(<p class="erro" role="alert">#{erro}</p>) : ''

    html = <<~HTML
      <!DOCTYPE html>
      <html lang="pt-BR">
        <head><meta charset="utf-8"><title>Entrar</title></head>
        <body>
          <h1>Acesse sua conta</h1>
          #{mensagem}
          <form method="post" action="/login">
            <label for="usuario">Usuário</label>
            <input type="text" id="usuario" name="usuario">
            <label for="senha">Senha</label>
            <input type="password" id="senha" name="senha">
            <button type="submit">Entrar</button>
          </form>
        </body>
      </html>
    HTML

    responder(html)
  end

  def processar_login(requisicao)
    usuario = requisicao.params['usuario'].to_s.strip
    senha = requisicao.params['senha'].to_s

    return pagina_login(requisicao, erro: 'Informe usuário e senha para continuar.') if usuario.empty? || senha.empty?

    if usuario == USUARIO_VALIDO && senha == SENHA_VALIDA
      resposta = Rack::Response.new
      resposta.redirect('/bem-vindo')
      resposta.set_cookie('sessao', value: usuario, path: '/')
      resposta.finish
    else
      pagina_login(requisicao, erro: 'Usuário ou senha inválidos. Tente novamente.')
    end
  end

  def pagina_bem_vindo(requisicao)
    usuario = requisicao.cookies['sessao']

    unless usuario
      resposta = Rack::Response.new
      resposta.redirect('/login')
      return resposta.finish
    end

    html = <<~HTML
      <!DOCTYPE html>
      <html lang="pt-BR">
        <head><meta charset="utf-8"><title>Bem-vindo</title></head>
        <body>
          <h1>Bem-vindo, #{usuario}!</h1>
          <p>Você acessou a área restrita.</p>
          <a href="/sair">Sair</a>
        </body>
      </html>
    HTML

    responder(html)
  end

  def sair
    resposta = Rack::Response.new
    resposta.redirect('/login')
    resposta.delete_cookie('sessao', path: '/')
    resposta.finish
  end

  def responder(html)
    [200, { 'content-type' => 'text/html; charset=utf-8' }, [html]]
  end
end
