# frozen_string_literal: true

require "net/http"
require "open-uri"
require "tempfile"

puts "=== Configuring Wisbees Platform to match forum.wisbees.com ==="

# Helper to download and create an upload
def create_upload_from_url(url, filename, for_setting: true)
  return nil unless url.present?
  uri = URI.parse(url)
  tempfile = Tempfile.new([File.basename(filename, ".*"), File.extname(filename)], binmode: true)
  Net::HTTP.start(uri.host, uri.port, use_ssl: uri.scheme == "https") do |http|
    request = Net::HTTP::Get.new(uri)
    request["User-Agent"] = "Discourse"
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

# 1. Site Settings
puts "Applying site settings..."
SiteSetting.title = "Wisbees"
SiteSetting.site_description = "Creating an impact"
SiteSetting.short_site_description = "Creating an impact"
SiteSetting.extended_site_description = "<p><em>Welcome to the WisBees Community Forum—your hub for insightful discussions on business, finance, and investment strategies. Join us to share knowledge, stay updated with the latest trends, and connect with like-minded individuals passionate about creating an impact in the financial world.</em></p>"
SiteSetting.top_menu = "latest|hot|categories"
SiteSetting.navigation_menu = "sidebar"
SiteSetting.login_required = false

# Welcome banner defaults are already active (enable_welcome_banner=true, above_topic_content, top_menu_pages)

# Logos
logo_url = "https://forum.wisbees.com/uploads/default/original/1X/0684450340fb6e55619cbacd45dc36b80b193cfd.png"
logo_small_url = "https://forum.wisbees.com/uploads/default/original/1X/e4ddba22d44d3eefc4bb73121108f8d0cc0a9ffd.png"
favicon_url = "https://forum.wisbees.com/uploads/default/optimized/1X/75b3b9f03758544f1b62dbe4873ba2fc24a6f498_2_32x32.png"

puts "Downloading and uploading logos..."
logo_upload = create_upload_from_url(logo_url, "wisbees-logo.png")
if logo_upload
  SiteSetting.logo = logo_upload
  SiteSetting.logo_dark = logo_upload
  puts "Logo uploaded and set!"
end

small_logo_upload = create_upload_from_url(logo_small_url, "wisbees-logo-small.png")
if small_logo_upload
  SiteSetting.logo_small = small_logo_upload
  SiteSetting.logo_small_dark = small_logo_upload
  puts "Small logo uploaded and set!"
end

favicon_upload = create_upload_from_url(favicon_url, "favicon.png")
if favicon_upload
  SiteSetting.favicon = favicon_upload
  puts "Favicon uploaded and set!"
end

# 2. Color Scheme & Theme
puts "Setting up Mint Dark color scheme..."
mint_colors = {
  primary: "e0e0e0",
  secondary: "2d2d2d",
  tertiary: "4f8a7c",
  quaternary: "e45735",
  header_background: "202020",
  header_primary: "e0e0e0",
  highlight: "b2b235",
  danger: "c80001",
  success: "009900",
  love: "fa6c8d"
}

scheme = ColorScheme.find_by(name: "Mint Dark")
if !scheme
  scheme = ColorScheme.create!(
    name: "Mint Dark",
    base_scheme_id: "Dark",
    user_selectable: true
  )
end

mint_colors.each do |name, hex|
  color = scheme.color_scheme_colors.find_or_initialize_by(name: name.to_s)
  color.hex = hex
  color.save!
end
scheme.save!

# Setup Foundation theme (-1) and Horizon theme (-2)
foundation = Theme.find_by(id: -1)
if foundation
  foundation.set_default!
  foundation.update_columns(color_scheme_id: scheme.id, dark_color_scheme_id: scheme.id)
  puts "Foundation theme set to Mint Dark and default."
end

horizon = Theme.find_by(id: -2)
if horizon
  horizon.update_columns(color_scheme_id: scheme.id, dark_color_scheme_id: scheme.id, user_selectable: true)
end

# 3. Users & Avatars
puts "Setting up users..."
admin_user = User.find_by_username("admin") || User.where(admin: true).first

def get_or_create_user(username, name, email)
  u = User.find_by_username(username)
  return u if u
  u = User.new(
    username: username,
    name: name,
    email: email,
    active: true,
    approved: true
  )
  u.save!(validate: false)
  u.activate
  u
end

user_soham = get_or_create_user("SohamRaorane", "Soham Raorane", "soham@wisbees.com")
user_celina = get_or_create_user("Celina007", "Celina", "celina@wisbees.com")
user_prusty = get_or_create_user("S.Prusty", "S.Prusty", "sprusty@wisbees.com")

# Avatars
celina_avatar_url = "https://forum.wisbees.com/user_avatar/forum.wisbees.com/celina007/288/38_2.png"
celina_upload = create_upload_from_url(celina_avatar_url, "celina_avatar.png", for_setting: false)
if celina_upload
  user_celina.create_user_avatar! unless user_celina.user_avatar
  user_celina.user_avatar.update_columns(custom_upload_id: celina_upload.id)
  user_celina.update_columns(uploaded_avatar_id: celina_upload.id)
  puts "Celina avatar updated."
end

prusty_avatar_url = "https://forum.wisbees.com/user_avatar/forum.wisbees.com/s.prusty/288/27_2.png"
prusty_upload = create_upload_from_url(prusty_avatar_url, "prusty_avatar.png", for_setting: false)
if prusty_upload
  user_prusty.create_user_avatar! unless user_prusty.user_avatar
  user_prusty.user_avatar.update_columns(custom_upload_id: prusty_upload.id)
  user_prusty.update_columns(uploaded_avatar_id: prusty_upload.id)
  puts "S.Prusty avatar updated."
end

# 4. Tag: wisbees
tag_wisbees = Tag.find_or_create_by!(name: "wisbees")

# 5. Categories
puts "Creating Categories..."
categories_data = [
  {
    name: "IPO & NFO",
    color: "9EB83B",
    text_color: "000000",
    slug: "ipo-nfo",
    position: 1,
    description: "Stay updated with the latest happenings in the primary market!"
  },
  {
    name: "Wisbees Business Carnival- FAQs",
    color: "0088CC",
    text_color: "FFFFFF",
    slug: "wbcfaqs",
    position: 2,
    description: "WBC ( Wisbees Business Carnival) is an attempt to spread entrepreneural and financial literacy among Kids in an early age as part of life skills."
  },
  {
    name: "General",
    color: "3AB54A",
    text_color: "000000",
    slug: "general-wisbees",
    position: 3,
    description: "General discussions on business, finance, and investment."
  },
  {
    name: "Market & Trade Insights",
    color: "E45735",
    text_color: "FFFFFF",
    slug: "market-trade-insights",
    position: 4,
    description: "QnA for the daily activities in the market"
  },
  {
    name: "Mutual Fund FAQs",
    color: "8C6238",
    text_color: "FFFFFF",
    slug: "mutual-fund-faqs",
    position: 5,
    description: "Frequently asked questions and guides about Mutual Funds."
  },
  {
    name: "Personal Finance",
    color: "25AAE2",
    text_color: "000000",
    slug: "wisbees-personal-finance",
    position: 6,
    description: "Tips, tricks, and discussions on personal wealth and finance."
  },
  {
    name: "Suggest us on AI",
    color: "0088CC",
    text_color: "FFFFFF",
    slug: "suggest-us-ai",
    position: 7,
    description: "The purpose of this thread is to discuss AI opportunities in investments and investment-related operations."
  },
  {
    name: "Quant Trading Community Discussion",
    color: "0088CC",
    text_color: "FFFFFF",
    slug: "quant",
    position: 8,
    description: "Algorithmic, systematic, and quantitative trading discussions."
  }
]

created_categories = {}
categories_data.each do |cdata|
  cat = Category.find_by(name: cdata[:name])
  if cat.nil?
    cat = Category.new(
      name: cdata[:name],
      color: cdata[:color],
      text_color: cdata[:text_color],
      slug: cdata[:slug],
      position: cdata[:position],
      description: cdata[:description],
      user: admin_user
    )
    cat.save!(validate: false)
  else
    cat.update_columns(
      color: cdata[:color],
      text_color: cdata[:text_color],
      position: cdata[:position],
      description: cdata[:description]
    )
  end
  created_categories[cdata[:name]] = cat
  puts "Category ready: #{cat.name}"
end

# 6. Seed Topics with exact users, views and timestamps
puts "Seeding Topics matching Production Screenshot..."
topics_seed = [
  {
    title: "Axis Nifty India Defence Index Fund NFO",
    category: "IPO & NFO",
    user: user_soham,
    views: 52,
    date: DateTime.parse("2026-04-10 14:30:00"),
    tags: ["wisbees"],
    raw: "Axis Mutual Fund has launched the Axis Nifty India Defence Index Fund, an open-ended index fund replicating the Nifty India Defence Index.\n\n### Key Highlights:\n- **Benchmark**: Nifty India Defence Index\n- **Fund Manager**: Sachin Relekar\n- **Investment Objective**: Replicate performance of defence sector stocks in India.\n- **Risk Profile**: Very High Risk"
  },
  {
    title: "Om Power Transmission IPO Opens Today: Price Band, Key Highlights, Risks & Should You Subscribe?",
    category: "IPO & NFO",
    user: user_soham,
    views: 39,
    date: DateTime.parse("2026-04-09 11:15:00"),
    tags: ["wisbees"],
    raw: "Om Power Transmission IPO has opened for subscription today. Here are the key details and highlights.\n\n- **Price Band**: ₹120 to ₹128 per share\n- **Issue Size**: ₹450 Cr\n- **Lot Size**: 110 shares\n- **Use of Proceeds**: Capital expenditure and debt reduction."
  },
  {
    title: "Speciality Medicines Ltd – SME IPO Details",
    category: "IPO & NFO",
    user: user_celina,
    views: 47,
    date: DateTime.parse("2026-03-21 16:40:00"),
    tags: ["wisbees"],
    raw: "Speciality Medicines Ltd SME IPO is entering the primary market.\n\n- **Sector**: Pharmaceuticals & Healthcare\n- **Listing**: BSE SME\n- **Issue Price**: ₹95 per share\n- **Financials**: Revenue grew 34% YoY with steady EBITDA margins."
  },
  {
    title: "Central Mine Planning & Design Institute Limited",
    category: "IPO & NFO",
    user: user_celina,
    views: 23,
    date: DateTime.parse("2026-03-18 10:20:00"),
    tags: ["wisbees"],
    raw: "Discussion and prospectus review for Central Mine Planning & Design Institute Limited upcoming public offer."
  },
  {
    title: "Gsp-crop-science-ipo",
    category: "IPO & NFO",
    user: user_celina,
    views: 35,
    date: DateTime.parse("2026-03-16 12:00:00"),
    tags: ["wisbees"],
    raw: "GSP Crop Science Limited draft red herring prospectus (DRHP) filed with SEBI for its initial public offering."
  },
  {
    title: "Apsis Aerocom Ltd -SME IPO",
    category: "IPO & NFO",
    user: user_celina,
    views: 21,
    date: DateTime.parse("2026-03-11 15:30:00"),
    tags: ["wisbees"],
    raw: "Apsis Aerocom Ltd is launching an SME IPO to expand its aerospace component manufacturing capabilities."
  },
  {
    title: "Innovision Ltd -IPO",
    category: "IPO & NFO",
    user: user_celina,
    views: 18,
    date: DateTime.parse("2026-03-10 09:45:00"),
    tags: ["wisbees"],
    raw: "Innovision Limited IPO opens for bidding. Review of operational metrics and promoter background."
  },
  {
    title: "Rajputana Stainless Ltd – Mainboard IPO Details",
    category: "IPO & NFO",
    user: user_celina,
    views: 30,
    date: DateTime.parse("2026-03-09 14:10:00"),
    tags: ["wisbees"],
    raw: "Rajputana Stainless Ltd announces price band and issue dates for its mainboard IPO."
  },
  {
    title: "WisBees Business Carnival – FAQs",
    category: "Wisbees Business Carnival- FAQs",
    user: user_prusty,
    views: 124,
    date: DateTime.parse("2026-03-08 11:00:00"),
    tags: ["wisbees"],
    raw: "WisBees Business Carnival (WBC) is an attempt to spread entrepreneurial and financial literacy among kids at an early age as part of life skills."
  },
  {
    title: "SEDEMAC Mechatronics Ltd – Mainboard IPO",
    category: "IPO & NFO",
    user: user_celina,
    views: 17,
    date: DateTime.parse("2026-03-05 13:00:00"),
    tags: ["wisbees"],
    raw: "SEDEMAC Mechatronics Ltd announces draft prospectus filing."
  }
]

topics_seed.each do |tdata|
  existing = Topic.find_by(title: tdata[:title])
  cat = created_categories[tdata[:category]]
  next if !cat

  author = tdata[:user] || admin_user

  if existing.nil?
    creator = PostCreator.new(
      author,
      title: tdata[:title],
      raw: tdata[:raw],
      category: cat.id,
      tags: tdata[:tags],
      created_at: tdata[:date],
      skip_validations: true
    )
    post = creator.create
    if post&.topic
      post.topic.update_columns(
        views: tdata[:views],
        created_at: tdata[:date],
        bumped_at: tdata[:date],
        updated_at: tdata[:date]
      )
      puts "Created: #{tdata[:title]}"
    end
  else
    existing.update_columns(
      user_id: author.id,
      category_id: cat.id,
      views: tdata[:views],
      created_at: tdata[:date],
      bumped_at: tdata[:date],
      updated_at: tdata[:date]
    )
    puts "Updated: #{existing.title}"
  end
end

puts "\n=== Wisbees Platform setup complete! ==="
