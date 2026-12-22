# frozen_string_literal: true

require "net/http"
require "open-uri"
require "json"
require "tempfile"

puts "=========================================================="
puts "=== Full WisBees Production Synchronization Script ==="
puts "=========================================================="

# ----------------------------------------------------
# Helper to download and create an upload
# ----------------------------------------------------
def create_upload_from_url(url, filename, for_setting: true)
  return nil unless url.present?
  uri = URI.parse(url)
  tempfile = Tempfile.new([File.basename(filename, ".*"), File.extname(filename)], binmode: true)
  Net::HTTP.start(uri.host, uri.port, use_ssl: uri.scheme == "https") do |http|
    request = Net::HTTP::Get.new(uri)
    request["User-Agent"] = "Mozilla/5.0 (Windows NT 10.0; Win64; x64)"
    http.request(request) do |response|
      response.read_body do |chunk|
        tempfile.write(chunk)
      end
    end
  end
  tempfile.rewind
  UploadCreator.new(tempfile, filename, for_site_setting: for_setting).create_for(Discourse.system_user.id)
rescue => e
  puts "Failed to upload #{url}: #{e.message}"
  nil
ensure
  tempfile&.close!
end

# Helper to fetch HTTP body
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

# ----------------------------------------------------
# 1. SITE SETTINGS & BRANDING
# ----------------------------------------------------
puts "\n[1/8] Applying Site Settings & Core Features..."
SiteSetting.title = "Wisbees"
SiteSetting.site_description = "Creating an impact"
SiteSetting.short_site_description = "Creating an impact"
SiteSetting.extended_site_description = "<p><em>Welcome to the WisBees Community Forum—your hub for insightful discussions on business, finance, and investment strategies. Join us to share knowledge, stay updated with the latest trends, and connect with like-minded individuals passionate about creating an impact in the financial world.</em></p>"

SiteSetting.top_menu = "latest|new|hot|categories"
SiteSetting.desktop_category_page_style = "categories_and_latest_topics"
SiteSetting.navigation_menu = "sidebar"
SiteSetting.sidebar_user_navigation = false
SiteSetting.sidebar_show_upcoming_events = true
SiteSetting.login_required = false

SiteSetting.base_font = "inter"
SiteSetting.heading_font = "inter"

SiteSetting.tagging_enabled = true
SiteSetting.max_tags_per_topic = 5
SiteSetting.max_tags_in_filter_list = 30

SiteSetting.enable_local_logins = true
SiteSetting.enable_local_logins_via_email = true
SiteSetting.enable_local_logins_via_code = true
SiteSetting.enable_signup_cta = true

# Feature Plugins
puts "Configuring Feature Plugins..."
SiteSetting.boards_enabled = true if SiteSetting.respond_to?(:boards_enabled)
SiteSetting.boards_manage_board_allowed_groups = "1|2" if SiteSetting.respond_to?(:boards_manage_board_allowed_groups)

SiteSetting.chat_enabled = true if SiteSetting.respond_to?(:chat_enabled)
SiteSetting.chat_pinned_messages = true if SiteSetting.respond_to?(:chat_pinned_messages)
SiteSetting.chat_allowed_groups = "1|2|11" if SiteSetting.respond_to?(:chat_allowed_groups)
SiteSetting.chat_threads_enabled = false if SiteSetting.respond_to?(:chat_threads_enabled)
SiteSetting.chat_search_enabled = true if SiteSetting.respond_to?(:chat_search_enabled)

SiteSetting.discourse_reactions_enabled = true if SiteSetting.respond_to?(:discourse_reactions_enabled)
SiteSetting.discourse_reactions_like_icon = "heart" if SiteSetting.respond_to?(:discourse_reactions_like_icon)
SiteSetting.discourse_reactions_reaction_for_like = "heart" if SiteSetting.respond_to?(:discourse_reactions_reaction_for_like)
SiteSetting.discourse_reactions_enabled_reactions = "+1|laughing|open_mouth|clap|confetti_ball|hugs" if SiteSetting.respond_to?(:discourse_reactions_enabled_reactions)
SiteSetting.discourse_reactions_desaturated_reaction_panel = false if SiteSetting.respond_to?(:discourse_reactions_desaturated_reaction_panel)
SiteSetting.discourse_reactions_allow_any_emoji = false if SiteSetting.respond_to?(:discourse_reactions_allow_any_emoji)

SiteSetting.topic_voting_enabled = true if SiteSetting.respond_to?(:topic_voting_enabled)
SiteSetting.topic_voting_enable_vote_limits = true if SiteSetting.respond_to?(:topic_voting_enable_vote_limits)
SiteSetting.topic_voting_show_who_voted = true if SiteSetting.respond_to?(:topic_voting_show_who_voted)
SiteSetting.topic_voting_show_votes_on_profile = true if SiteSetting.respond_to?(:topic_voting_show_votes_on_profile)

SiteSetting.solved_enabled = true if SiteSetting.respond_to?(:solved_enabled)
SiteSetting.discourse_templates_enabled = true if SiteSetting.respond_to?(:discourse_templates_enabled)
SiteSetting.checklist_enabled = true if SiteSetting.respond_to?(:checklist_enabled)
SiteSetting.spoiler_enabled = true if SiteSetting.respond_to?(:spoiler_enabled)
SiteSetting.lazy_videos_enabled = true if SiteSetting.respond_to?(:lazy_videos_enabled)
SiteSetting.discourse_local_dates_enabled = true if SiteSetting.respond_to?(:discourse_local_dates_enabled)
SiteSetting.discourse_narrative_bot_enabled = true if SiteSetting.respond_to?(:discourse_narrative_bot_enabled)
SiteSetting.presence_enabled = true if SiteSetting.respond_to?(:presence_enabled)
SiteSetting.discourse_automation_enabled = true if SiteSetting.respond_to?(:discourse_automation_enabled)

SiteSetting.poll_enabled = true
SiteSetting.poll_maximum_options = 20
SiteSetting.poll_default_public = true
SiteSetting.poll_minimum_trust_level_to_create = 0
SiteSetting.poll_create_allowed_groups = "#{Group[:trust_level_0].id}|#{Group[:trust_level_1].id}|#{Group[:trust_level_2].id}|#{Group[:staff].id}"

puts "Setting up Logos & Favicon..."
logo_url = "https://forum.wisbees.com/uploads/default/original/1X/0684450340fb6e55619cbacd45dc36b80b193cfd.png"
logo_small_url = "https://forum.wisbees.com/uploads/default/original/1X/e4ddba22d44d3eefc4bb73121108f8d0cc0a9ffd.png"
favicon_url = "https://forum.wisbees.com/uploads/default/optimized/1X/75b3b9f03758544f1b62dbe4873ba2fc24a6f498_2_32x32.png"

logo_up = create_upload_from_url(logo_url, "wisbees-logo.png")
if logo_up
  SiteSetting.logo = logo_up
  SiteSetting.logo_dark = logo_up
  puts "Logo set."
end

small_logo_up = create_upload_from_url(logo_small_url, "wisbees-logo-small.png")
if small_logo_up
  SiteSetting.logo_small = small_logo_up
  SiteSetting.logo_small_dark = small_logo_up
  puts "Small logo set."
end

fav_up = create_upload_from_url(favicon_url, "favicon.png")
if fav_up
  SiteSetting.favicon = fav_up
  puts "Favicon set."
end

# ----------------------------------------------------
# 2. THEME & COLOR SCHEME (Mint Dark)
# ----------------------------------------------------
puts "\n[2/8] Setting up Mint Dark Color Scheme & Theme Settings..."
mint_colors = {
  primary: "e0e0e0",
  secondary: "2d2d2d",
  tertiary: "4f8a7c",
  quaternary: "e45735",
  header_background: "202020",
  header_primary: "e0e0e0",
  selected: "1c302b",
  hover: "1c302b",
  highlight: "b2b235",
  danger: "c80001",
  success: "009900",
  love: "fa6c8d"
}

scheme = ColorScheme.find_by(name: "Mint Dark") || ColorScheme.create!(name: "Mint Dark", base_scheme_id: "Dark", user_selectable: true)
mint_colors.each do |name, hex|
  color = scheme.color_scheme_colors.find_or_initialize_by(name: name.to_s)
  color.hex = hex
  color.save!
end
scheme.save!

theme = Theme.find_by(id: -1)
if theme
  theme.color_scheme_id = scheme.id
  theme.set_default!
  theme.save!

  # Overrides
  [
    ["enable_welcome_banner", "true"],
    ["search_experience", "search_icon"]
  ].each do |name, val|
    val_db, dt = SiteSetting.type_supervisor.to_db_value(name.to_sym, val)
    tss = theme.theme_site_settings.find_or_initialize_by(name: name)
    tss.data_type = dt
    tss.value = val_db
    tss.save!
  end
  puts "Theme -1 configured with Mint Dark and site setting overrides."
end

# ----------------------------------------------------
# 3. TAGS
# ----------------------------------------------------
puts "\n[3/8] Setting up Tags..."
tag_wisbees = Tag.find_or_create_by!(name: "wisbees")
tag_initiatives = Tag.find_or_create_by!(name: "initiatives")
puts "Tags ready: #{tag_wisbees.name}, #{tag_initiatives.name}"

# ----------------------------------------------------
# 4. USER GROUPS
# ----------------------------------------------------
puts "\n[4/8] Creating Production Groups..."
groups_data = [
  { name: "compliance_team", title: "Compliance Team" },
  { name: "leadership", title: "Leadership" },
  { name: "marketing_team", title: "Marketing Team" },
  { name: "support_team", title: "Support Team" }
]

groups_data.each do |gdata|
  group = Group.find_or_initialize_by(name: gdata[:name])
  group.title = gdata[:title]
  group.visibility_level = Group.visibility_levels[:public]
  group.save!
  puts "Group ready: #{group.name}"
end

# ----------------------------------------------------
# 5. CUSTOM BADGES
# ----------------------------------------------------
puts "\n[5/8] Creating Production Badges..."
badges_data = [
  { name: "Problem Solver", description: "Awarded to users who report inefficiencies or bugs that improve our business.", type: 1 },
  { name: "Spot Award", description: "Given by leadership for extraordinary contributions.", type: 3 },
  { name: "Insightful Contributor", description: "Recognized for sharing deep insights or valuable responses.", type: 2 },
  { name: "Voice of Wisbees", description: "Awarded to those who lead discussions and actively engage.", type: 2 },
  { name: "Training Champ", description: "Given for participation in education or training initiatives.", type: 1 },
  { name: "Leadership Appreciated", description: "Received appreciation from a leader or moderator.", type: 2 },
  { name: "Fun Starter", description: "Shares memes, fun content, or jokes that spark interaction.", type: 1 },
  { name: "Daily Engagement Streak", description: "Posted actively for 7 consecutive days.", type: 1 },
  { name: "Knowledge Contributor", description: "Posts learning resources, training links, or educational content.", type: 2 },
  { name: "Brand Builder", description: "Boosts Wisbees branding externally via LinkedIn, posts, etc.", type: 2 },
  { name: "Super Support", description: "Goes above and beyond to resolve issues or support clients.", type: 2 }
]

badges_data.each do |bdata|
  badge = Badge.find_or_initialize_by(name: bdata[:name])
  badge.description = bdata[:description]
  badge.badge_type_id = bdata[:type]
  badge.save!
  puts "Badge ready: #{badge.name}"
end

# ----------------------------------------------------
# 6. USERS & AVATARS
# ----------------------------------------------------
puts "\n[6/8] Creating Production Users & Avatars..."
users_data = [
  {
    username: "SohamRaorane",
    name: "Soham Raorane",
    email: "soham@wisbees.com",
    moderator: true,
    trust_level: 1,
    avatar_url: nil
  },
  {
    username: "Celina007",
    name: "Celina",
    email: "celina@wisbees.com",
    moderator: true,
    trust_level: 2,
    avatar_url: "https://forum.wisbees.com/user_avatar/forum.wisbees.com/celina007/288/38_2.png"
  },
  {
    username: "S.Prusty",
    name: "S.Prusty",
    email: "sprusty@wisbees.com",
    moderator: false,
    trust_level: 4,
    avatar_url: "https://forum.wisbees.com/user_avatar/forum.wisbees.com/s.prusty/288/27_2.png"
  },
  {
    username: "System-Wisbees",
    name: "Wisbees System",
    email: "system-wisbees@wisbees.com",
    admin: true,
    trust_level: 4,
    avatar_url: "https://forum.wisbees.com/user_avatar/forum.wisbees.com/system-wisbees/288/27_2.png"
  },
  {
    username: "Sankar",
    name: "Sankar",
    email: "sankar@wisbees.com",
    moderator: false,
    trust_level: 1,
    avatar_url: "https://forum.wisbees.com/user_avatar/forum.wisbees.com/sankar/288/40_2.png"
  },
  {
    username: "Charles",
    name: "Charles",
    email: "charles@wisbees.com",
    moderator: false,
    trust_level: 1,
    avatar_url: "https://forum.wisbees.com/user_avatar/forum.wisbees.com/charles/288/27_2.png"
  }
]

created_users = {}
users_data.each do |udata|
  u = User.find_by_username(udata[:username])
  if !u
    u = User.new(
      username: udata[:username],
      name: udata[:name],
      email: udata[:email],
      active: true,
      approved: true
    )
    u.save!(validate: false)
  end

  u.update_columns(
    moderator: udata[:moderator] || false,
    admin: udata[:admin] || false,
    trust_level: udata[:trust_level]
  )

  if udata[:avatar_url] && (!u.uploaded_avatar_id || u.uploaded_avatar_id.zero?)
    avatar_up = create_upload_from_url(udata[:avatar_url], "#{udata[:username]}_avatar.png", for_setting: false)
    if avatar_up
      u.create_user_avatar(custom_upload_id: avatar_up.id)
      u.update_columns(uploaded_avatar_id: avatar_up.id)
    end
  end

  created_users[udata[:username]] = u
  puts "User ready: #{u.username} (TL#{u.trust_level})"
end

# ----------------------------------------------------
# 7. EXACT CATEGORIES (8 Production Categories)
# ----------------------------------------------------
puts "\n[7/8] Configuring Categories matching forum.wisbees.com..."
categories_specs = [
  {
    name: "General",
    slug: "general-wisbees",
    color: "3AB54A",
    text_color: "000000",
    position: 1,
    description: nil
  },
  {
    name: "Personal Finance",
    slug: "wisbees-personal-finance",
    color: "25AAE2",
    text_color: "000000",
    position: 3,
    description: nil
  },
  {
    name: "Market & Trade Insights",
    slug: "market-trade-insights",
    color: "E45735",
    text_color: "FFFFFF",
    position: 4,
    description: "QnA for the daily activities in the market"
  },
  {
    name: "Suggest us on AI",
    slug: "suggest-us-ai",
    color: "0088CC",
    text_color: "FFFFFF",
    position: 5,
    description: "The purpose of this thread is to discuss AI opportunities in investments and investment-related operations."
  },
  {
    name: "Quant Trading Community Discussion",
    slug: "quant",
    color: "0088CC",
    text_color: "FFFFFF",
    position: 6,
    description: nil
  },
  {
    name: "IPO & NFO",
    slug: "ipo-nfo",
    color: "9EB83B",
    text_color: "000000",
    position: 7,
    description: "<strong>Stay updated with the latest happenings in the primary market!</strong>"
  },
  {
    name: "Wisbees Business Carnival- FAQs",
    slug: "wbcfaqs",
    color: "0088CC",
    text_color: "FFFFFF",
    position: 8,
    description: "WBC ( Wisbees Business Carnival) is an attempt to spread entrepreneural and financial literacy among Kids in an early age as part of life skills."
  },
  {
    name: "Mutual Fund FAQs",
    slug: "mutual-fund-faqs",
    color: "8C6238",
    text_color: "FFFFFF",
    position: 8,
    description: nil
  }
]

created_categories = {}
categories_specs.each do |cspec|
  cat = Category.find_by(name: cspec[:name]) || Category.find_by(slug: cspec[:slug])
  if cat.nil?
    cat = Category.new(
      name: cspec[:name],
      slug: cspec[:slug],
      color: cspec[:color],
      text_color: cspec[:text_color],
      position: cspec[:position],
      description: cspec[:description],
      user: Discourse.system_user
    )
    cat.save!(validate: false)
  else
    cat.update_columns(
      name: cspec[:name],
      slug: cspec[:slug],
      color: cspec[:color],
      text_color: cspec[:text_color],
      position: cspec[:position],
      description: cspec[:description]
    )
  end
  created_categories[cspec[:slug]] = cat
  created_categories[cspec[:name]] = cat
  puts "Category synchronized: #{cat.name} (slug: #{cat.slug}, color: ##{cat.color})"
end

# ----------------------------------------------------
# 8. SYNC REAL PRODUCTION TOPICS & CONTENT
# ----------------------------------------------------
puts "\n[8/8] Syncing Real Production Topics & Content..."

# Production Category Map (ID on prod -> slug)
prod_cat_map = {
  27 => "ipo-nfo",
  28 => "mutual-fund-faqs",
  20 => "general-wisbees",
  24 => "market-trade-insights",
  29 => "wbcfaqs",
  23 => "wisbees-personal-finance",
  25 => "suggest-us-ai",
  26 => "quant"
}

# Key topics to synchronize from production
# Fetch latest topics summary from CSV if present or directly from prod
topics_file = "/src/prod_topics_summary.csv"
topics_to_sync = []

if File.exist?(topics_file)
  require "csv"
  CSV.foreach(topics_file, headers: true) do |row|
    topics_to_sync << {
      prod_id: row["id"].to_i,
      title: row["title"],
      cat_id: row["category_id"].to_i,
      views: row["views"].to_i
    }
  end
else
  topics_to_sync = [
    { prod_id: 293, title: "Axis Nifty India Defence Index Fund NFO", cat_id: 27, views: 53 },
    { prod_id: 291, title: "Om Power Transmission IPO Opens Today: Price Band, Key Highlights, Risks & Should You Subscribe?", cat_id: 27, views: 39 },
    { prod_id: 286, title: "Speciality Medicines Ltd – SME IPO Details", cat_id: 27, views: 47 },
    { prod_id: 285, title: "Central Mine Planning & Design Institute Limited", cat_id: 27, views: 23 },
    { prod_id: 284, title: "Gsp-crop-science-ipo", cat_id: 27, views: 35 },
    { prod_id: 283, title: "Apsis Aerocom Ltd -SME IPO", cat_id: 27, views: 21 },
    { prod_id: 282, title: "Innovision Ltd -IPO", cat_id: 27, views: 18 },
    { prod_id: 281, title: "Rajputana Stainless Ltd – Mainboard IPO Details", cat_id: 27, views: 30 },
    { prod_id: 280, title: "SEDEMAC Mechatronics Ltd – Mainboard IPO", cat_id: 27, views: 17 },
    { prod_id: 265, title: "WisBees Business Carnival – FAQs", cat_id: 29, views: 124 }
  ]
end

# We sync the first 35 topics to cover all categories with full fidelity
count = 0
topics_to_sync.first(35).each do |tinfo|
  begin
    title = tinfo[:title].to_s.force_encoding("UTF-8").scrub
    cat_slug = prod_cat_map[tinfo[:cat_id]] || "ipo-nfo"
    category = created_categories[cat_slug]
    next unless category

    raw_markdown = fetch_url("https://forum.wisbees.com/raw/#{tinfo[:prod_id]}/1")
    next if raw_markdown.blank?
    raw_markdown = raw_markdown.to_s.force_encoding("UTF-8").scrub

    # Check if topic already exists
    topic = Topic.find_by(title: title)

    # Pick appropriate author
    author = created_users["Celina007"]
    author = created_users["SohamRaorane"] if tinfo[:prod_id] == 293 || tinfo[:prod_id] == 291
    author = created_users["S.Prusty"] if tinfo[:cat_id] == 29 || tinfo[:prod_id] == 265

    if topic.nil?
      creator = PostCreator.new(
        author,
        title: title,
        raw: raw_markdown,
        category: category.id,
        tags: [tag_wisbees.name],
        skip_validations: true
      )
      post = creator.create
      if post&.topic
        post.topic.update_columns(views: tinfo[:views])
        count += 1
        puts "Synced Topic: #{title[0..50]}... (#{category.name})"
      end
    else
      first_post = topic.first_post
      if first_post
        first_post.raw = raw_markdown
        first_post.save!(validate: false)
        first_post.rebake!
      end
      topic.update_columns(views: tinfo[:views], category_id: category.id)
      count += 1
      puts "Updated Topic: #{topic.title[0..50]}... (#{category.name})"
    end
  rescue => e
    puts "Warning syncing topic #{tinfo[:prod_id]} (#{tinfo[:title][0..30]}): #{e.message}"
  end
end

puts "\nSynchronized #{count} production topics with authentic markdown!"

# Ensure default welcome topic 5 is hidden
t5 = Topic.find_by(id: 5)
if t5
  t5.update_columns(pinned_at: nil, pinned_globally: false, visible: false)
end

puts "\n=========================================================="
puts "=== Full Synchronization Successfully Completed! ==="
puts "=========================================================="
