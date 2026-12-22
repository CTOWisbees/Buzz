theme = Theme.new(name: "Test Theme Component", component: true)
puts "Theme methods with field: #{theme.methods.grep(/field/)}"

