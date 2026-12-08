# Find or create Theme Component
component = Theme.find_by(name: "Wisbees Groww IPO Dashboard")
if component.nil?
  component = Theme.create!(name: "Wisbees Groww IPO Dashboard", component: true, user_id: Discourse.system_user.id)
end

puts "Component ID: #{component.id}"
default_theme = Theme.find(-1)
unless default_theme.child_themes.include?(component)
  default_theme.child_themes << component
  default_theme.save!
  puts "Linked component to default theme"
end

