# frozen_string_literal: true

require 'capybara/cucumber'
require 'rspec/expectations'

require_relative '../../app/demo_app'
require_relative '../pages/login_page'

# Driver rack_test: executa os testes direto contra a aplicação Rack,
# sem abrir navegador. Rápido e estável para validar fluxos e regras.
#
# Para rodar em navegador real, troque o driver por um driver de
# navegador e defina Capybara.app_host com a URL do ambiente.
# Cenários, passos e Page Objects não mudam.
Capybara.app = DemoApp.new
Capybara.default_driver = :rack_test
Capybara.default_max_wait_time = 5

World(RSpec::Matchers)
