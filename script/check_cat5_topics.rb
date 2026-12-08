cat5 = Category.find(5)
cat12 = Category.find(12)

puts "=== CATEGORY 5: #{cat5.name} (ACTIVE DASHBOARD) ==="
cat5.topics.where(archetype: 'regular').order(id: :desc).each do |t|
  puts "ID: #{t.id} | #{t.title} | Tags: #{t.tags.map(&:name).join(', ')}"
end

puts "\n=== CATEGORY 12: #{cat12.name} (CLOSED & PAST IPOS) ==="
puts "Total closed topics: #{cat12.topics.where(archetype: 'regular').count}"
cat12.topics.where(archetype: 'regular').order(id: :desc).limit(5).each do |t|
  puts "Closed sample: ID #{t.id} | #{t.title}"
end
