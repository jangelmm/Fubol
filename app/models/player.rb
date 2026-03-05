class Player < ApplicationRecord
  belongs_to :team

  validates :name,      presence: { message: "El nombre es obligatorio" }
  validates :number,    presence: { message: "El numero ed obligatorio" },
                        numericality: { greater_than: 0, less_than: 99 }
  validates :position,  presence: { message: "La posicion es obligatoria" }
end
