t = Theme.find(-1)
puts "Theme: #{t.name} (id: #{t.id})"
puts "Default: #{t.default?}"
t.theme_fields.each do |f|
  puts "Field: target_id=#{f.target_id} name=#{f.name} size=#{f.value.to_s.length}"
end

