# Seeds — creates demo Game Master, equipment, and a sample quest

puts "Seeding Arcane Tales..."

# Game Master account
gm = User.find_or_create_by!(email: "gamemaster@arcane.com") do |u|
  u.password = "password123"
  u.password_confirmation = "password123"
  u.role = :game_master
end
puts "  ✦ Game Master: gamemaster@arcane.com / password123"

# Player account
player = User.find_or_create_by!(email: "player@arcane.com") do |u|
  u.password = "password123"
  u.password_confirmation = "password123"
  u.role = :player
end
puts "  ✦ Player: player@arcane.com / password123"

# Equipment
items = [
  { name: "Sage's Crown", item_type: "hat", hp_bonus: 5, strength_bonus: 0, xp_bonus: 15, description: "A silver circlet worn by wise scholars. Increases learning." },
  { name: "Rose Petal Tiara", item_type: "hat", hp_bonus: 3, strength_bonus: 2, xp_bonus: 5, description: "A delicate tiara woven from enchanted rose petals." },
  { name: "Ember Sword", item_type: "weapon", hp_bonus: 0, strength_bonus: 8, xp_bonus: 0, description: "A blade forged in dragonfire, warm to the touch." },
  { name: "Moonwhisper Staff", item_type: "weapon", hp_bonus: 2, strength_bonus: 5, xp_bonus: 10, description: "A graceful staff carved from moonwood." },
  { name: "Enchanted Buckler", item_type: "shield", hp_bonus: 10, strength_bonus: 0, xp_bonus: 0, description: "A small ornate shield inscribed with protective runes." },
  { name: "Thornwood Shield", item_type: "shield", hp_bonus: 8, strength_bonus: 2, xp_bonus: 5, description: "A shield grown from an ancient thornwood tree." }
]

items.each do |attrs|
  Equipment.find_or_create_by!(name: attrs[:name]) do |e|
    e.assign_attributes(attrs)
  end
end
puts "  ✦ Created #{Equipment.count} equipment items"

# Sample quest
quest = Quest.find_or_create_by!(name: "The Forgotten Tower") do |q|
  q.description = "An ancient tower has appeared at the edge of the Whispering Forest. Legends say it holds a relic of immense power — but its guardian will not yield without a challenge."
  q.is_active = true
end

if quest.quest_steps.empty?
  # Step 1
  step1 = quest.quest_steps.create!(
    order_number: 1,
    description: "You arrive at the base of the tower. Ancient runes glow faintly on the stone door. A spectral scholar appears and says: 'Only the wise may enter. Prove your knowledge!'",
    xp_reward: 30
  )
  riddle1 = step1.create_riddle!(question: "I speak without a mouth and hear without ears. I have no body, but I come alive with the wind. What am I?")
  riddle1.riddle_answers.create!([
    { answer_text: "An echo", is_correct: true },
    { answer_text: "A shadow", is_correct: false },
    { answer_text: "A ghost", is_correct: false },
    { answer_text: "The moon", is_correct: false }
  ])

  # Step 2
  step2 = quest.quest_steps.create!(
    order_number: 2,
    description: "You climb to the second floor. A stone golem blocks your path, its eyes glowing with crimson fire.",
    xp_reward: 50
  )
  step2.create_npc!(
    name: "Stone Golem",
    hp: 30,
    strength: 8,
    description: "A hulking creature of enchanted stone. Slow but powerful.",
    avatar_url: ""
  )

  # Step 3
  step3 = quest.quest_steps.create!(
    order_number: 3,
    description: "At the top of the tower, the ancient relic glows. A final riddle is inscribed on its pedestal before you may claim it.",
    xp_reward: 40
  )
  riddle3 = step3.create_riddle!(question: "The more you take, the more you leave behind. What am I?")
  riddle3.riddle_answers.create!([
    { answer_text: "Footsteps", is_correct: true },
    { answer_text: "Time", is_correct: false },
    { answer_text: "Memories", is_correct: false }
  ])
end

puts "  ✦ Quest '#{quest.name}' ready (#{quest.quest_steps.count} steps)"
puts "Done! ✦ Open http://localhost:3000 to begin."
