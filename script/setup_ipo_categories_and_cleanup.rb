# Setup Closed & Past IPOs category and organize topics
admin = User.find_by(username: "system") || User.find_by(admin: true) || User.first
parent_cat = Category.find(5) # IPO & NFO

# 1. Find or create subcategory 'Closed & Past IPOs'
closed_cat = Category.find_by(parent_category_id: parent_cat.id, slug: "closed-past-ipos")
unless closed_cat
  closed_cat = Category.create!(
    name: "Closed & Past IPOs",
    slug: "closed-past-ipos",
    color: "808285",
    text_color: "FFFFFF",
    parent_category_id: parent_cat.id,
    user_id: admin.id,
    description: "Archive of past BSE public issues and expired IPOs that have completed their bidding deadline."
  )
  puts "Created subcategory 'Closed & Past IPOs' (id: #{closed_cat.id})"
else
  puts "Found existing subcategory 'Closed & Past IPOs' (id: #{closed_cat.id})"
end

# 2. Check all topics currently in Category 5 (parent)
# Move old/expired topics whose deadline has passed to the subcategory
today = Date.today
puts "Current date: #{today}"

parent_cat.topics.where(archetype: 'regular').each do |topic|
  # Skip category description topic
  next if topic.id == parent_cat.topic_id
  
  first_post = topic.first_post
  next unless first_post
  raw = first_post.raw
  
  # Check if topic has an end date mentioned in post
  # Typically: End Date | 08-04-2026 or similar
  end_date = nil
  if raw =~ /End Date\s*\|\s*(\d{2}[-\/]\d{2}[-\/]\d{4})/i
    begin
      end_date = Date.parse($1)
    rescue => e
    end
  elsif raw =~ /(\d{2}\s+[A-Za-z]{3}\s+\d{4})\s*to\s*(\d{2}\s+[A-Za-z]{3}\s+\d{4})/i
    begin
      end_date = Date.parse($2)
    rescue => e
    end
  end
  
  # If end date is in the past (e.g. earlier than today), move to closed_cat
  # Or if it's an old seed topic without live dates
  is_past = false
  if end_date
    is_past = (end_date < today)
    puts "Topic ##{topic.id} '#{topic.title}' has End Date: #{end_date} -> Past? #{is_past}"
  else
    # Check if created a while ago and not one of the new live BSE issues
    if topic.created_at < 1.day.ago
      is_past = true
      puts "Topic ##{topic.id} '#{topic.title}' has no future end date and older created_at -> Moving to Closed"
    end
  end
  
  if is_past
    topic.change_category_to_id(closed_cat.id)
    # Add closed tag
    DiscourseTagging.tag_topic_by_names(topic, Guardian.new(admin), ["closed-ipo"])
    puts "  -> MOVED to Closed & Past IPOs (id: #{closed_cat.id})"
  else
    puts "  -> KEPT in Active IPO & NFO (id: #{parent_cat.id})"
  end
end

puts "\nCategory 5 topics after reorganization:"
parent_cat.topics.where(archetype: 'regular').each do |t|
  puts "  Active ID: #{t.id} | #{t.title}"
end

puts "\nClosed Category topics count: #{closed_cat.topics.where(archetype: 'regular').count}"

