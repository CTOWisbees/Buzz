Theme.all.each do |t|
  puts "Theme ID: #{t.id} | Name: #{t.name} | Default: #{t.default?} | Component: #{t.component?}"
  t.theme_fields.each do |f|
    puts "  Field: #{f.target} / #{f.name} (length: #{f.value.to_s.length})"
  end
end

