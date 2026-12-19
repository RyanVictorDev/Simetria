# Integração com o AbacatePay (assinaturas das barbearias).
module AbacatePay
  class << self
    # Nos testes, um cliente falso entra aqui no lugar da API real.
    attr_accessor :test_client

    def client
      test_client || Client.new
    end
  end
end
