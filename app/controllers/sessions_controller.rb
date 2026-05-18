class SessionsController < ApplicationController
  def new
  end

  def create

    user = User.find_by(email: params[:email])

    if user&.authenticate(params[:password])
      session[:user_id] = user.id
      redirect_to questions_path
    else
      flash[:alert] = "メールアドレスまたはパスワードが違います"
      redirect_to login_path
    end
  end

  def guest_general
    user = User.guest("general")
    session[:user_id] = user.id
    redirect_to questions_path
  end

  def guest_expert
    user = User.guest("expert")
    session[:user_id] = user.id
    redirect_to questions_path
  end

  def guest_admin
    user = User.guest("admin")
    session[:user_id] = user.id
    redirect_to questions_path
  end

  def destroy
    session[:user_id] = nil
    redirect_to login_path
  end
end
