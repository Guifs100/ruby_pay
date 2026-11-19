class Users::RegistrationsController < Devise::RegistrationsController
  respond_to :json

  before_action :configure_sign_up_params, only: [:create]

  private

  def sign_up(resource_name, resource)
    sign_in(resource_name, resource, store: false)
  end

  def configure_sign_up_params
    devise_parameter_sanitizer.permit(:sign_up, keys: [:name, :role])
  end

  def respond_with(resource, _opts = {})
    if resource.persisted?
      render json: {
        message: 'Usuário criado com sucesso.',
        user: resource.as_json(only: %i[id name email role])
      }, status: :created
    else
      render json: {
        message: 'Erro ao criar usuário.',
        errors: resource.errors.full_messages
      }, status: :unprocessable_entity
    end
  end
end
