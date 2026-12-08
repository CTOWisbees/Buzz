# script/update_bse_particular_links.rb

PARTICULAR_BSE_MAP = {
  # 1. Johnsoncab Electricals Ltd (Topic 59)
  59 => {
    name: "Johnsoncab Electricals Ltd",
    bse_particular_url: "https://www.bseindia.com/markets/publicIssues/DisplayIPO?id=4917&type=IPO&idtype=1&status=F&IPONo=8071&startdt=30/10/2026",
    btn_text: "🚀 APPLY FOR JOHNSONCAB IPO VIA BSE"
  },
  # 2. Emiac Technologies Ltd (Topic 27)
  27 => {
    name: "Emiac Technologies Ltd",
    bse_particular_url: "https://www.bseindia.com/markets/publicIssues/DisplayIPO?id=4519&type=IPO&idtype=1&sta=L&IPONo=7661&startdt=27-03-2026",
    btn_text: "🚀 APPLY FOR EMIAC IPO VIA BSE"
  },
  # 3. Antala Industries Ltd (Topic 58)
  58 => {
    name: "Antala Industries Ltd",
    bse_particular_url: "https://www.bseindia.com/markets/publicIssues/DisplayIPO?id=4916&type=IPO&idtype=1&status=F&IPONo=8070&startdt=29/10/2026",
    btn_text: "🚀 APPLY FOR ANTALA IPO VIA BSE"
  },
  # 4. Safety Controls & Devices Ltd (Topic 57)
  57 => {
    name: "Safety Controls & Devices Ltd",
    bse_particular_url: "https://www.bseindia.com/stock-share-price/safety-controls--devices-ltd/scdl/544746/",
    btn_text: "🚀 APPLY / VIEW ON BSE OFFICIAL PORTAL"
  },
  # 5. Om Power Transmission Ltd (Topic 15)
  15 => {
    name: "Om Power Transmission Ltd",
    bse_particular_url: "https://www.bseindia.com/stock-share-price/om-power-transmission-ltd/ompower/544750/",
    btn_text: "🚀 APPLY / VIEW ON BSE OFFICIAL PORTAL"
  },
  # 6. Speciality Medicines Ltd (Topic 16)
  16 => {
    name: "Speciality Medicines Ltd",
    bse_particular_url: "https://www.bseindia.com/stock-share-price/speciality-medicines-ltd/spml/544738/",
    btn_text: "🚀 APPLY / VIEW ON BSE OFFICIAL PORTAL"
  },
  # 7. Central Mine Planning & Design Institute Ltd (CMPDIL) (Topic 17)
  17 => {
    name: "Central Mine Planning & Design Institute Ltd",
    bse_particular_url: "https://www.bseindia.com/stock-share-price/central-mine-planning-design-institute-ltd/CMPDI/544739/",
    btn_text: "🚀 APPLY / VIEW ON BSE OFFICIAL PORTAL"
  },
  # 8. Innovision Ltd (Topic 20)
  20 => {
    name: "Innovision Ltd",
    bse_particular_url: "https://www.bseindia.com/stock-share-price/innovision-ltd/innovision/544732/",
    btn_text: "🚀 APPLY / VIEW ON BSE OFFICIAL PORTAL"
  },
  # 9. Rajputana Stainless Ltd (Topic 21)
  21 => {
    name: "Rajputana Stainless Ltd",
    bse_particular_url: "https://www.bseindia.com/stock-share-price/rajputana-stainless-ltd/rajputanast/530833/",
    btn_text: "🚀 APPLY / VIEW ON BSE OFFICIAL PORTAL"
  },
  # 10. SEDEMAC Mechatronics Ltd (Topic 23)
  23 => {
    name: "SEDEMAC Mechatronics Ltd",
    bse_particular_url: "https://www.bseindia.com/stock-share-price/sedemac-mechatronics-ltd/sedemac/544723/",
    btn_text: "🚀 APPLY / VIEW ON BSE OFFICIAL PORTAL"
  },
  # 11. GSP Crop Science Ltd (Topic 61)
  61 => {
    name: "GSP Crop Science Ltd",
    bse_particular_url: "https://www.bseindia.com/stock-share-price/gsp-crop-science-ltd/gspcrop/544733/",
    btn_text: "🚀 APPLY / VIEW ON BSE OFFICIAL PORTAL"
  },
  # 12. Apsis Aerocom Ltd (Topic 19)
  19 => {
    name: "Apsis Aerocom Ltd",
    bse_particular_url: "https://www.bseindia.com/publicissue",
    btn_text: "🚀 APPLY VIA BSE PUBLIC ISSUE PORTAL"
  },
  # 13. Maxwell Engineering Solutions Ltd (Topic 60)
  60 => {
    name: "Maxwell Engineering Solutions Ltd",
    bse_particular_url: "https://www.bseindia.com/publicissue",
    btn_text: "🚀 APPLY VIA BSE PUBLIC ISSUE PORTAL"
  },
  # 14. Axis Nifty India Defence Index Fund NFO (Topic 14)
  14 => {
    name: "Axis Nifty India Defence Index Fund",
    bse_particular_url: "https://www.bseindia.com/mutualfund",
    btn_text: "🚀 INVEST IN THIS NFO VIA BSE MF PORTAL"
  }
}

puts "=== UPDATING ALL IPO & NFO TOPICS WITH PARTICULAR BSE PAGES ==="

PARTICULAR_BSE_MAP.each do |topic_id, config|
  topic = Topic.find_by(id: topic_id)
  unless topic
    puts "Topic #{topic_id} not found, skipping."
    next
  end

  post = topic.first_post
  unless post
    puts "Topic #{topic_id} has no first_post, skipping."
    next
  end

  raw = post.raw.dup

  # 1. Replace the old broken PublicIssues_Watch link in the Apply Button
  # Matches any href to PublicIssues_Watch.aspx or DisplayIPO.aspx
  raw = raw.gsub(/href="https:\/\/www\.bseindia\.com\/markets\/PublicIssues\/PublicIssues_Watch\.aspx"/i, "href=\"#{config[:bse_particular_url]}\"")
  raw = raw.gsub(/href="https:\/\/www\.bseindia\.com\/markets\/publicIssues\/publicissues_watch"/i, "href=\"#{config[:bse_particular_url]}\"")
  raw = raw.gsub(/href="https:\/\/www\.bseindia\.com\/markets\/publicIssues\/DisplayIPO\.aspx\?[^"]+"/i, "href=\"#{config[:bse_particular_url]}\"")

  # Also update the button text if found
  raw = raw.gsub(/🚀 APPLY FOR THIS IPO VIA BSE \/ BROKER/i, config[:btn_text])
  raw = raw.gsub(/🚀 INVEST IN THIS NFO VIA BSE STaR MF \/ BROKER/i, config[:btn_text])
  raw = raw.gsub(/🚀 Apply for EMIAC IPO/i, config[:btn_text])

  # 2. Replace any old DisplayOfferDoc links with the company's particular BSE page or ipodrhp
  raw = raw.gsub(/https:\/\/www\.bseindia\.com\/corporates\/DisplayOfferDoc\.aspx/i, config[:bse_particular_url])
  raw = raw.gsub(/https:\/\/www\.bseindia\.com\/corporates\/DisplayOfferDoc/i, config[:bse_particular_url])
  raw = raw.gsub(/View on BSE Official Offer Documents Repository/i, "View #{config[:name]} on BSE Official Portal")

  if topic_id == 27
    raw = raw.gsub(/https:\/\/www\.bseindia\.com\/markets\/publicIssues\/DisplayIPO\?[^)\s]+/i, config[:bse_particular_url])
  end

  post.update_columns(raw: raw)
  post.rebake!
  puts "✓ Topic #{topic_id} (#{config[:name]}): Button & Portal pointing to #{config[:bse_particular_url]}"
end

puts "\n=== ALL TOPICS SUCCESSFULLY UPDATED WITH PARTICULAR BSE DESTINATIONS ==="

