class Users::SessionsController < Devise::SessionsController
  respond_to :json

  private

  def respond_with(resource, _opts = {})
    render json: {
      message: 'Login realizado com sucesso.',
      user: resource.as_json(only: %i[id name email role])
    }, status: :ok
  end

  def respond_to_on_destroy
    if current_user
      render json: { message: 'Logout realizado com sucesso.' }, status: :ok
    else
      render json: { message: 'Sessão não encontrada.' }, status: :unauthorized
    end
  end
end
