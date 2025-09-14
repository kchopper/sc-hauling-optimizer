# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
Ship.find_or_create_by!(name: "Constellation Taurus") { |s| s.scu = 174; s.cargo_grid = {}; s.access_points = [] }
Ship.find_or_create_by!(name: "C2 Hercules") { |s| s.scu = 696; s.cargo_grid = {}; s.access_points = [] }
Ship.find_or_create_by!(name: "Cutlass Black") { |s| s.scu = 46; s.cargo_grid = {}; s.access_points = [] }
