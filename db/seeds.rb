# Demo seed data. Every user below is fictional, and all emails use the reserved
# example.com domain. Load with: bin/rails db:seed (safe to run more than once).
#
# Demo password for all accounts: demo-password
# These accounts are for local development only. Never seed them in production.

DEMO_PASSWORD = "demo-password"

admin = User.find_or_create_by!(email: "admin@example.com") do |u|
  u.first_name = "Ada"
  u.last_name  = "Admin"
  u.password   = DEMO_PASSWORD
  u.is_admin   = true
end

reader = User.find_or_create_by!(email: "reader@example.com") do |u|
  u.first_name = "Riley"
  u.last_name  = "Reader"
  u.password   = DEMO_PASSWORD
end

User.find_or_create_by!(email: "suspended@example.com") do |u|
  u.first_name = "Sam"
  u.last_name  = "Suspended"
  u.password   = DEMO_PASSWORD
  u.status     = "Suspended"
end

categories = %w[Ethics Wisdom Knowledge Life Virtue Mind].to_h do |name|
  [name, Category.find_or_create_by!(name: name)]
end

philosophers = {
  socrates: { first_name: "Socrates", last_name: "", birth_year: -470, death_year: -399,
              biography: "Classical Greek philosopher credited as a founder of Western philosophy." },
  aristotle: { first_name: "Aristotle", last_name: "", birth_year: -384, death_year: -322,
               biography: "Greek philosopher and polymath, student of Plato." },
  confucius: { first_name: "Confucius", last_name: "", birth_year: -551, death_year: -479,
               biography: "Chinese philosopher whose teachings emphasised personal and governmental morality." },
  marcus: { first_name: "Marcus", last_name: "Aurelius", birth_year: 121, death_year: 180,
            biography: "Roman emperor and Stoic philosopher, author of the Meditations." },
  seneca: { first_name: "Lucius Annaeus", last_name: "Seneca", birth_year: -4, death_year: 65,
            biography: "Roman Stoic philosopher, statesman and dramatist." },
  descartes: { first_name: "René", last_name: "Descartes", birth_year: 1596, death_year: 1650,
               biography: "French philosopher and mathematician, a founder of modern philosophy." }
}.transform_values do |attrs|
  Philosopher.find_or_create_by!(first_name: attrs[:first_name], last_name: attrs[:last_name]) do |p|
    p.assign_attributes(attrs)
  end
end

quotes = [
  # Plato, Apology 38a
  [:socrates,  "The unexamined life is not worth living.", %w[Life Wisdom], admin, true],
  # Politics, Book I
  [:aristotle, "Man is by nature a political animal.", %w[Ethics], admin, true],
  # Analects 2:17 (Legge translation)
  [:confucius, "When you know a thing, to hold that you know it; and when you do not know a thing, to allow that you do not know it; this is knowledge.", %w[Knowledge Wisdom], reader, true],
  # Meditations IV.3
  [:marcus,    "The universe is change; our life is what our thoughts make it.", %w[Mind Life], reader, true],
  # Letters to Lucilius, Letter 1
  [:seneca,    "While we are postponing, life speeds by.", %w[Life], reader, false],
  # Principles of Philosophy I.7
  [:descartes, "I think, therefore I am.", %w[Mind Knowledge], admin, true],
  # Nicomachean Ethics I.7
  [:aristotle, "One swallow does not make a spring, nor does one day; and so too one day, or a short time, does not make a man blessed and happy.", %w[Virtue Ethics], reader, true]
]

quotes.each do |philosopher_key, text, category_names, user, is_public|
  next if Quote.exists?(text: text)

  quote = Quote.new(text: text, philosopher: philosophers[philosopher_key], user: user, is_public: is_public)
  category_names.each { |name| quote.quote_categories.build(category: categories.fetch(name)) }
  quote.save!
end

puts "Seeded #{User.count} users, #{Philosopher.count} philosophers, #{Category.count} categories, #{Quote.count} quotes."
