# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Limpia todo antes de crear
Player.destroy_all
Team.destroy_all

# Crea equipos con sus jugadores
equipos = [
  {
    name: "Chivas",
    city: "Guadalajara",
    players: [
      { name: "Raúl Gudiño",       number: 1,  position: "Portero" },
      { name: "Jesús Angulo",      number: 3,  position: "Defensa Central" },
      { name: "Chicharito",        number: 14, position: "Delantero" },
      { name: "Alexis Vega",       number: 11, position: "Extremo Izquierdo" },
      { name: "Fernando Beltrán",  number: 8,  position: "Mediocampista" }
    ]
  },
  {
    name: "América",
    city: "Ciudad de México",
    players: [
      { name: "Guillermo Ochoa",   number: 13, position: "Portero" },
      { name: "Igor Lichnovsky",   number: 4,  position: "Defensa Central" },
      { name: "Henry Martín",      number: 21, position: "Delantero" },
      { name: "Álvaro Fidalgo",    number: 8,  position: "Mediocampista" }
    ]
  },
  {
    name: "Cruz Azul",
    city: "Ciudad de México",
    players: [
      { name: "Sebastián Jurado", number: 1,  position: "Portero" },
      { name: "Carlos Rodríguez", number: 5,  position: "Defensa Central" },
      { name: "Uriel Antuna",     number: 11, position: "Extremo Derecho" }
    ]
  }
]

equipos.each do |datos|
  # Creamos el equipo
  team = Team.create!(
    name: datos[:name],
    city: datos[:city]
  )

  # Creamos los jugadores asociados al equipo
  datos[:players].each do |jugador|
    team.players.create!(jugador)
    # team.players.create! — crea el jugador con team_id = team.id automáticamente
    # Es equivalente a Player.create!(jugador.merge(team_id: team.id))
  end

  puts " #{team.name} creado con #{team.players.count} jugadores"
end

puts "\nTotal: #{Team.count} equipos, #{Player.count} jugadores"
