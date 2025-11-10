# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
require 'net/http'
require 'json'

# Clear existing data
puts "Clearing existing data..."
Match.destroy_all
Team.destroy_all
League.destroy_all

# Data sources
leagues_data = [
  {
    url: 'https://raw.githubusercontent.com/openfootball/football.json/master/2024-25/en.1.json',
    country: 'England',
    league_identifier: 'Premier League'
  },
  {
    url: 'https://raw.githubusercontent.com/openfootball/football.json/master/2024-25/it.1.json',
    country: 'Italy',
    league_identifier: 'Serie A'
  },
  {
    url: 'https://raw.githubusercontent.com/openfootball/football.json/master/2024-25/uefa.cl.json',
    country: 'Europe',
    league_identifier: 'Champions League'
  },
  {
    url: 'https://raw.githubusercontent.com/openfootball/football.json/master/2024-25/fr.1.json',
    country: 'France',
    league_identifier: 'Ligue 1'
  },
  {
    url: 'https://raw.githubusercontent.com/openfootball/football.json/master/2024-25/es.1.json',
    country: 'Spain',
    league_identifier: 'La Liga'
  }
]

# Process each league
leagues_data.each do |league_info|
  puts "\n=========================================="
  puts "Fetching data from: #{league_info[:country]} - #{league_info[:league_identifier]}"
  puts "=========================================="

  begin
    # Fetch JSON data
    uri = URI(league_info[:url])
    response = Net::HTTP.get(uri)
    data = JSON.parse(response)

    # Create league
    league = League.create!(
      name: data['name'],
      country: league_info[:country],
      season: '2024/25'
    )
    puts "✓ Created league: #{league.name}"

    # Process matches
    match_count = 0
    data['matches'].each do |match_data|
      # Find or create teams
      home_team = Team.find_or_create_by!(name: match_data['team1'])
      away_team = Team.find_or_create_by!(name: match_data['team2'])

      # Extract scores
      score = match_data['score']
      if score
        home_score = score['ft'] ? score['ft'][0] : nil
        away_score = score['ft'] ? score['ft'][1] : nil
        home_ht = score['ht'] ? score['ht'][0] : nil
        away_ht = score['ht'] ? score['ht'][1] : nil
      else
        home_score = away_score = home_ht = away_ht = nil
      end

      # Create match
      Match.create!(
        league: league,
        home_team: home_team,
        away_team: away_team,
        match_date: match_data['date'],
        match_time: match_data['time'],
        round: match_data['round'],
        home_score: home_score,
        away_score: away_score,
        home_halftime_score: home_ht,
        away_halftime_score: away_ht
      )

      match_count += 1
    end

    puts "✓ Created #{match_count} matches"

  rescue => e
    puts "✗ Error processing #{league_info[:league_identifier]}: #{e.message}"
  end
end

puts "\n=========================================="
puts "SUMMARY"
puts "=========================================="
puts "Total Leagues: #{League.count}"
puts "Total Teams: #{Team.count}"
puts "Total Matches: #{Match.count}"
puts "=========================================="
