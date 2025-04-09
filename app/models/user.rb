class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :projects, dependent: :nullify
  has_many :tickets, dependent: :nullify
  has_many :comments, dependent: :destroy
  has_many :status_changes, dependent: :nullify
end