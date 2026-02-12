# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# db/seeds.rb
Dinosaur.create!([
  { 
    name: "ティラノサウルスタイプ", 
    description: "圧倒的リーダーシップを持つ情熱家。目標に向かって一直線！", 
    image: "tyranno.png" 
  },
  { 
    name: "トリケラトプスタイプ", 
    description: "堅実で仲間想いの守護者。準備と分析を怠らない信頼度No.1！", 
    image: "tricera.png" 
  },
  { 
    name: "プテラノドンタイプ", 
    description: "自由な発想を持つ開拓者。広い視野で新しいアイデアを生み出す！", 
    image: "ptera.png" 
  }
])