# frozen_string_literal: true
require "net/http"
require "uri"

puts "=========================================================="
puts "=== Synchronizing WisBees Tag Section (/tag/wisbees) ==="
puts "=========================================================="

def fetch_url(url)
  uri = URI.parse(url)
  Net::HTTP.start(uri.host, uri.port, use_ssl: uri.scheme == "https", open_timeout: 10, read_timeout: 15) do |http|
    req = Net::HTTP::Get.new(uri)
    req["User-Agent"] = "Mozilla/5.0 (Windows NT 10.0; Win64; x64)"
    res = http.request(req)
    res.is_a?(Net::HTTPSuccess) ? res.body.to_s.force_encoding("UTF-8").scrub : nil
  end
rescue => e
  puts "Fetch error for #{url}: #{e.message}"
  nil
end

tag_wisbees = Tag.find_or_create_by!(name: "wisbees")
tag_initiatives = Tag.find_or_create_by!(name: "initiatives")

# 1. Clear 'wisbees' tag from all topics first
puts "Clearing 'wisbees' tag from all topics..."
TopicCustomField.where(name: "tags").delete_all if false
TopicTag.where(tag_id: tag_wisbees.id).delete_all
puts "Cleared wisbees tag associations."

# 2. Ensure authors exist
sprusty = User.find_by_username("S.Prusty") || User.new(username: "S.Prusty", email: "sprusty@wisbees.com", active: true, approved: true)
sprusty.save!(validate: false) if sprusty.new_record?

sankar = User.find_by_username("Sankar") || User.new(username: "Sankar", email: "sankar@wisbees.com", active: true, approved: true)
sankar.save!(validate: false) if sankar.new_record?

sys_w = User.find_by_username("System-Wisbees") || Discourse.system_user

# 3. Exactly 7 production topics for tag 'wisbees'
wisbees_topics = [
  {
    prod_id: 145,
    title: "Does an existing investor with an AMC have to complete the KYC formalities again in case of a new purchase/SIP?",
    cat_slug: "mutual-fund-faqs",
    author: sprusty,
    tags: [tag_wisbees],
    views: 42,
    created_at: Time.parse("2025-09-12 17:30:53 UTC"),
    bumped_at: Time.parse("2025-09-13 18:19:07 UTC")
  },
  {
    prod_id: 142,
    title: "What is a mutual fund and how do they work?",
    cat_slug: "mutual-fund-faqs",
    author: sprusty,
    tags: [tag_wisbees, tag_initiatives],
    views: 41,
    created_at: Time.parse("2025-09-10 15:42:04 UTC"),
    bumped_at: Time.parse("2025-09-10 19:17:38 UTC")
  },
  {
    prod_id: 109,
    title: "Anthem Biosciences Ltd. IPO",
    cat_slug: "ipo-nfo",
    author: sprusty,
    tags: [tag_wisbees],
    views: 34,
    created_at: Time.parse("2025-07-15 20:16:54 UTC"),
    bumped_at: Time.parse("2025-07-16 04:52:21 UTC")
  },
  {
    prod_id: 106,
    title: "What's buzzing in the market?",
    cat_slug: "market-trade-insights",
    author: sprusty,
    tags: [tag_wisbees],
    views: 55,
    created_at: Time.parse("2025-07-10 20:43:19 UTC"),
    bumped_at: Time.parse("2025-07-10 20:43:20 UTC")
  },
  {
    prod_id: 105,
    title: "HDFC's Arm HDB Finance Files for IPO — Everything You Need to Know",
    cat_slug: "ipo-nfo",
    author: sprusty,
    tags: [tag_wisbees],
    views: 51,
    created_at: Time.parse("2025-06-26 17:01:28 UTC"),
    bumped_at: Time.parse("2025-06-26 17:01:28 UTC")
  },
  {
    prod_id: 95,
    title: "Free Practical Tools and Resources",
    cat_slug: "general-wisbees",
    author: sprusty,
    tags: [tag_wisbees],
    views: 78,
    created_at: Time.parse("2025-05-10 09:36:10 UTC"),
    bumped_at: Time.parse("2025-05-13 04:04:46 UTC"),
    has_replies: true
  },
  {
    prod_id: 73,
    title: "New Initiatives at Wisbees",
    cat_slug: "general-wisbees",
    author: sys_w,
    tags: [tag_wisbees, tag_initiatives],
    views: 31,
    created_at: Time.parse("2025-04-19 04:59:19 UTC"),
    bumped_at: Time.parse("2025-04-19 04:59:20 UTC")
  }
]

# 4. Create or update each topic with exact tags and markdown
wisbees_topics.each_with_index do |tdata, idx|
  raw_md = fetch_url("https://forum.wisbees.com/raw/#{tdata[:prod_id]}/1")
  if raw_md.blank?
    puts "Could not fetch prod #{tdata[:prod_id]}, skipping"
    next
  end

  category = Category.find_by_slug(tdata[:cat_slug]) || Category.find_by(name: "General")
  topic = Topic.where("title ILIKE ?", "%#{tdata[:title][0..25]}%").first

  if topic.nil?
    creator = PostCreator.new(
      tdata[:author],
      title: tdata[:title],
      raw: raw_md,
      category: category.id,
      skip_validations: true
    )
    post = creator.create
    topic = post&.topic
    puts "[#{idx + 1}/7] Created: #{tdata[:title][0..45]}... (ID: #{topic.id})"
  else
    first_post = topic.first_post
    if first_post
      first_post.raw = raw_md
      first_post.user = tdata[:author]
      first_post.save!(validate: false)
      first_post.rebake!
    end
    topic.update_columns(title: tdata[:title], user_id: tdata[:author].id, category_id: category.id)
    puts "[#{idx + 1}/7] Updated: #{topic.title[0..45]}... (ID: #{topic.id})"
  end

  next unless topic

  # Apply exact tags
  topic.tags = tdata[:tags]
  topic.save!

  # If topic 95, add replies if not present
  if tdata[:has_replies] && topic.posts_count < 3
    if File.exist?("/src/post_95_2.md")
      p2_md = File.read("/src/post_95_2.md").force_encoding("UTF-8").scrub
      PostCreator.new(sankar, topic_id: topic.id, raw: p2_md, skip_validations: true).create
      puts "Added Reply 2 by Sankar"
    end
    if File.exist?("/src/post_95_3.md")
      p3_md = File.read("/src/post_95_3.md").force_encoding("UTF-8").scrub
      PostCreator.new(sprusty, topic_id: topic.id, raw: p3_md, skip_validations: true).create
      puts "Added Reply 3 by S.Prusty"
    end
  end

  # Set views and timestamps
  topic.update_columns(
    views: tdata[:views],
    created_at: tdata[:created_at],
    bumped_at: tdata[:bumped_at]
  )
end

puts "\n=== Recalculating tag counts ==="
Tag.all.each do |tag|
  Tag.reset_counters(tag.id, :topics)
end

puts "Tag 'wisbees' topic count: #{tag_wisbees.topics.count}"
puts "\n=========================================================="
puts "=== WisBees Tag Section Successfully Synchronized! ==="
puts "=========================================================="

