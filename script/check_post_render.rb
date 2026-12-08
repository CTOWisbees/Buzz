[71, 76].each do |tid|
  t = Topic.find(tid)
  puts "================== TOPIC #{t.id}: #{t.title} =================="
  puts "Category: #{t.category.name} (id: #{t.category_id})"
  puts "Tags: #{t.tags.map(&:name).join(', ')}"
  puts "\n--- POST RAW PREVIEW ---"
  puts t.first_post.raw[0..800]
  puts "\n--- POLLS COUNT ---"
  puts "Polls: #{t.polls.count}"
end

