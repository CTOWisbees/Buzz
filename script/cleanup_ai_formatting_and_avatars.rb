# Cleanup script to:
# 1. Configure system avatar to use the crisp Wisbees W emblem (Upload #19) instead of the squished small wordmark logo.
# 2. Ensure System-Wisbees (#5) is used cleanly for BSE issues.
# 3. Strip AI-style "Step 1/2/3/4", Roman outline prefixes ("i) ", "ii) ", ...), and decorative emojis from all closed IPO/NFO topics.
# 4. Run updated publish_scraped_bse_ipos.rb and install_groww_ipo_dashboard.rb.

puts "=== 1. Fixing system avatar & site settings ==="
SiteSetting.use_site_small_logo_as_system_avatar = false

emblem_upload = Upload.find_by(id: 19)
if emblem_upload
  sys_user = User.find_by(id: -1)
  if sys_user
    ua = sys_user.user_avatar || sys_user.create_user_avatar!
    ua.update!(custom_upload_id: emblem_upload.id)
    sys_user.update_columns(uploaded_avatar_id: emblem_upload.id)
    puts "Updated system user (-1) avatar to Upload ##{emblem_upload.id} (#{emblem_upload.original_filename})"
  end

  wisbees_sys = User.find_by(username: "System-Wisbees")
  if wisbees_sys
    ua2 = wisbees_sys.user_avatar || wisbees_sys.create_user_avatar!
    ua2.update!(custom_upload_id: emblem_upload.id) if ua2.custom_upload_id != emblem_upload.id
    wisbees_sys.update_columns(uploaded_avatar_id: emblem_upload.id) if wisbees_sys.uploaded_avatar_id != emblem_upload.id
    puts "Verified System-Wisbees (##{wisbees_sys.id}) avatar is Upload ##{emblem_upload.id}"
  end
end

puts "\n=== 2. Cleaning AI 'Step' headings & emojis from legacy/closed IPO & NFO topics ==="
EMOJI_REGEX = /[\u{1F300}-\u{1FAFF}\u{2600}-\u{27BF}\u{FE0F}]/u

def clean_ai_markdown(raw)
  text = raw.dup

  # Strip emojis first while collapsing extra horizontal space they leave behind inside headings/lists/links
  lines = text.split("\n", -1).map do |line|
    cleaned = line.gsub(EMOJI_REGEX, "")
    # Collapse multiple spaces directly after markdown markers (#, -, >, spaces inside buttons)
    cleaned = cleaned.sub(/^(\s*#+\s+)\s+/, '\1')
    cleaned = cleaned.sub(/^(\s*[-*]\s+)\s+/, '\1')
    cleaned = cleaned.sub(/^(\s*>\s+)\s+/, '\1')
    cleaned = cleaned.sub(/^(\s+)\s+/, '\1') if cleaned.strip.start_with?("INVEST ", "APPLY ")
    # Fix link text spacing: [**... or [ **...
    cleaned = cleaned.gsub(/\[\s+/, "[")
    cleaned = cleaned.gsub(/\|\s{2,}/, "| ")

    # Specific AI Step heading replacements
    cleaned = cleaned.sub(
      /^(##\s*)Step\s*1\s*&\s*2:\s*Primary Market Scheme & Subscription Parameters\s*$/i,
      '\1Primary Market Scheme & Subscription Parameters'
    )
    cleaned = cleaned.sub(
      /^(##\s*)Step\s*1\s*&\s*2:\s*BSE Public Issues Watch & Security Details\s*$/i,
      '\1Issue Snapshot & BSE Security Details'
    )
    cleaned = cleaned.sub(
      /^(##\s*)Step\s*3:\s*Scheme Information Document \(SID\) In-Depth Analysis\s*$/i,
      '\1Scheme Information Document (SID) Analysis'
    )
    cleaned = cleaned.sub(
      /^(##\s*)Step\s*3:\s*Red Herring Prospectus \(RHP\) In-Depth Analysis\s*$/i,
      '\1Red Herring Prospectus (RHP) Analysis'
    )
    cleaned = cleaned.sub(
      /^(##\s*)Step\s*4:\s*Official Documents,\s*(?:Invest|Apply)\s*Button\s*&\s*(?:Community|Investor)\s*Voting\s*$/i,
      '\1Offer Documents & Application'
    )
    # Generic fallback for any remaining Step N heading
    cleaned = cleaned.sub(/^(#+\s*)Step\s+\d+(?:\s*&\s*\d+)?:\s*/i, '\1')

    # Strip Roman numeral outline markers like "### i) Company Overview"
    cleaned = cleaned.sub(/^(###\s+)(?:i|ii|iii|iv|v)\)\s+/i, '\1')

    # Normalize Community Sentiment heading
    cleaned = cleaned.sub(/^###\s+Community Sentiment & (?:Subscription|Investment) Decision\s*$/i, '### Investor Poll')
    cleaned = cleaned.sub(/^##\s+Community Sentiment & Poll\s*$/i, '## Investor Poll')

    # Normalize CTA button text so it reads cleanly without shouting ALL-CAPS + rocket
    if cleaned.strip == "INVEST IN THIS NFO VIA BSE MF PORTAL"
      cleaned = cleaned.sub("INVEST IN THIS NFO VIA BSE MF PORTAL", "Invest in this NFO via BSE MF Portal")
    elsif cleaned.strip == "APPLY / VIEW ON BSE OFFICIAL PORTAL"
      cleaned = cleaned.sub("APPLY / VIEW ON BSE OFFICIAL PORTAL", "Apply / View on BSE Official Portal")
    elsif cleaned.strip == "APPLY VIA BSE PUBLIC ISSUE PORTAL"
      cleaned = cleaned.sub("APPLY VIA BSE PUBLIC ISSUE PORTAL", "Apply via BSE Public Issue Portal")
    elsif cleaned.strip =~ /^APPLY FOR (.+) VIA BSE$/
      cleaned = cleaned.sub(/APPLY FOR (.+) VIA BSE/) do
        words = $1.split.map { |w| w == "IPO" ? "IPO" : w.capitalize }.join(" ")
        "Apply for #{words} via BSE"
      end
    end

    # Collapse duplicate spaces in markdown headings like "##  Key Financial Metrics" -> "## Key Financial Metrics"
    cleaned = cleaned.sub(/^(#+\s)\s+/, '\1')
    cleaned
  end

  lines.join("\n")
end

target_topic_ids = [14, 15, 16, 17, 19, 20, 21, 23, 27, 33, 34, 57, 58, 59, 60, 61]
updated_count = 0

target_topic_ids.each do |tid|
  post = Post.find_by(topic_id: tid, post_number: 1)
  next unless post

  new_raw = clean_ai_markdown(post.raw)
  if new_raw != post.raw
    post.raw = new_raw
    post.save!
    post.rebake!
    updated_count += 1
    puts "Cleaned & rebaked Topic ##{tid}: #{post.topic.title}"
  else
    puts "Topic ##{tid} already clean."
  end
end

puts "Total closed/legacy topics cleaned: #{updated_count}"

puts "\n=== 3. Running publish_scraped_bse_ipos.rb ==="
load Rails.root.join("script/publish_scraped_bse_ipos.rb").to_s

puts "\n=== 4. Updating Groww Dashboard Theme Component & bot-flair CSS ==="
load Rails.root.join("script/install_groww_ipo_dashboard.rb").to_s

puts "\n=== ALL DONE ==="
