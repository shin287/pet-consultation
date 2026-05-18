require "securerandom"

class User < ApplicationRecord
  has_secure_password

  has_many :questions, dependent: :destroy
  has_many :answers, dependent: :destroy

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true
  validates :password, presence: true, on: :create
  validates :password_confirmation, presence: true, on: :create

  def self.guest(role)
    guest_data = {
      "general" => {
        email: "guest_general@example.com",
        name: "ゲストユーザー"
      },
      "expert" => {
        email: "guest_expert@example.com",
        name: "ゲスト専門家"
      },
      "admin" => {
        email: "guest_admin@example.com",
        name: "ゲスト管理者"
      }
    }
  
    data = guest_data[role]

    find_or_create_by!(email: data[:email]) do |user|
      user.name = data[:name]
      user.password = SecureRandom.urlsafe_base64
      user.password_confirmation = user.password
      user.role = role
    end
  end

  def admin?
    role == "admin"
  end

  def expert?
    role == "expert"
  end

  def guest?
    email.start_with?("guest_")
  end

  def general?
    role == "general"
  end
end
