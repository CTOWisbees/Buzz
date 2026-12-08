c = Theme.find(1)
puts "Theme: #{c.name} component: #{c.component?} enabled: #{c.enabled}"
puts "Child themes of Foundation: #{Theme.find(-1).child_themes.pluck(:id, :name)}"
c.theme_fields.each do |f|
  puts "Field: #{f.name} (target: #{f.target_id}) val length: #{f.value.length}"
end

