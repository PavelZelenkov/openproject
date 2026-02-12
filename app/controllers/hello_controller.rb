class HelloController < ApplicationController
  no_authorization_required! :index
  before_action :require_login

  def index
    @current_user = User.current
    @current_time = Time.current
  end
end
