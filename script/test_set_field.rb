c = Theme.find(1)
c.set_field(target: :common, name: "scss", value: "/* test scss */")
c.set_field(target: :common, name: "header", value: "<!-- test header -->")
c.save!
puts "Theme fields saved: #{c.theme_fields.count}"
c.theme_fields.each do |f|
  puts "  Field: #{f.name} (target_id: #{f.target_id})"
end

