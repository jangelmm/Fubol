class Team < ApplicationRecord
  has_many :players, dependent: :destroy

  validates :name, presence: { message: "El nombre es obligatorio" }
  validates :city, presence: { message: "La ciudad es obligatoria" }
end
