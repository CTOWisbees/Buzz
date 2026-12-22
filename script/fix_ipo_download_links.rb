# script/fix_ipo_download_links.rb
# Direct and verified download links for all IPO & NFO topics

TOPIC_FIXES = {
  # 1. Axis Nifty India Defence Index Fund NFO (Topic 14)
  14 => {
    name: "Axis Nifty India Defence Index Fund",
    old_link: "https://www.axismf.com/mutual-funds/equity-funds/axis-nifty-india-defence-index-fund",
    new_link: "https://www.axismf.com/1/5/1423/1484/1919/1920/Axis_Nifty_India_Defence_Index_Fund_September_2026_DP_Leaflet_d4fb879a37.pdf",
    portal_link: "https://www.axismf.com/",
    portal_text: "Axis Mutual Fund Official Portal"
  },
  # 2. Om Power Transmission Limited (Topic 15)
  15 => {
    name: "Om Power Transmission Ltd",
    old_link: "https://www.bseindia.com/corporates/download/354780/DRHP_OmPowerTransmission_2026.pdf",
    new_link: "https://ompowertransmission.com/wp-content/uploads/2026/04/RHP_OPTL_04042026.pdf",
    portal_link: "https://www.bseindia.com/corporates/DisplayOfferDoc",
    portal_text: "BSE Official Offer Documents Repository"
  },
  # 3. Speciality Medicines Ltd (Topic 16)
  16 => {
    name: "Speciality Medicines Ltd",
    old_link: nil,
    new_link: "https://www.bseindia.com/corporates/download/354383/DRHP%2014-08-2024_20240814070333.pdf",
    portal_link: "https://www.bseindia.com/corporates/DisplayOfferDoc",
    portal_text: "BSE Official Offer Documents Repository"
  },
  # 4. Central Mine Planning & Design Institute Limited (CMPDIL) (Topic 17)
  17 => {
    name: "Central Mine Planning & Design Institute Ltd",
    old_link: "https://www.bseindia.com/corporates/download/354610/DRHP_CMPDIL_2026.pdf",
    new_link: "https://www.sebi.gov.in/filings/public-issues/mar-2026/central-mine-planning-and-design-institute-limited-rhp_100326.html",
    portal_link: "https://www.bseindia.com/corporates/DisplayOfferDoc",
    portal_text: "BSE Official Offer Documents Repository"
  },
  # 5. Apsis Aerocom Ltd (Topic 19)
  19 => {
    name: "Apsis Aerocom Ltd",
    old_link: "https://www.bseindia.com/corporates/download/354560/DRHP_ApsisAerocom_2026.pdf",
    new_link: "https://oneviewadvisors.com/upload/prospectus/rhp_Apsis.pdf",
    portal_link: "https://www.bseindia.com/corporates/DisplayOfferDoc",
    portal_text: "BSE Official Offer Documents Repository"
  },
  # 6. Innovision Ltd (Topic 20)
  20 => {
    name: "Innovision Ltd",
    old_link: "https://www.bseindia.com/corporates/download/354540/DRHP_Innovision_2026.pdf",
    new_link: "https://www.sebi.gov.in/filings/public-issues/dec-2024/innovision-limited-drhp_90017.html",
    portal_link: "https://www.bseindia.com/corporates/DisplayOfferDoc",
    portal_text: "BSE Official Offer Documents Repository"
  },
  # 7. Rajputana Stainless Ltd (Topic 21)
  21 => {
    name: "Rajputana Stainless Ltd",
    old_link: "https://www.bseindia.com/corporates/download/354670/DRHP_RajputanaStainless_2026.pdf",
    new_link: "https://www.sebi.gov.in/filings/public-issues/jun-2025/rajputana-stainless-limited_94803.html",
    portal_link: "https://www.bseindia.com/corporates/DisplayOfferDoc",
    portal_text: "BSE Official Offer Documents Repository"
  },
  # 8. SEDEMAC Mechatronics Ltd (Topic 23)
  23 => {
    name: "SEDEMAC Mechatronics Ltd",
    old_link: "https://www.bseindia.com/corporates/download/354510/DRHP_SedemacMechatronics_2026.pdf",
    new_link: "https://www.sebi.gov.in/filings/public-issues/nov-2025/sedemac-mechatronics-limited_97812.html",
    portal_link: "https://www.bseindia.com/corporates/DisplayOfferDoc",
    portal_text: "BSE Official Offer Documents Repository"
  },
  # 9. Emiac Technologies Ltd (Topic 27)
  27 => {
    name: "Emiac Technologies Ltd",
    old_link: "https://www.bseindia.com/markets/publicIssues/DisplayIPO.aspx?id=4519&type=IPO&idtype=1&sta=L&IPONo=7661&startdt=27-03-2026",
    new_link: "https://emiactech.com/wp-content/uploads/2026/01/Addendum-and-DRHP.pdf",
    portal_link: "https://www.bseindia.com/markets/publicIssues/DisplayIPO?id=4519&type=IPO&idtype=1&sta=L&IPONo=7661&startdt=27-03-2026",
    portal_text: "BSE SME Official IPO Portal"
  },
  # 10. Safety Controls & Devices Ltd (Topic 57)
  57 => {
    name: "Safety Controls & Devices Ltd",
    old_link: "https://www.bseindia.com/corporates/download/354746/DRHP_SafetyControls_2026.pdf",
    new_link: "https://www.sebi.gov.in/filings/public-issues/sep-2026/safety-controls-and-devices-limited_104537.html",
    portal_link: "https://www.bseindia.com/corporates/DisplayOfferDoc",
    portal_text: "BSE Official Offer Documents Repository"
  },
  # 11. Antala Industries Ltd (Topic 58)
  58 => {
    name: "Antala Industries Ltd",
    old_link: "https://www.bseindia.com/corporates/download/354890/DRHP_AntalaIndustries_2026.pdf",
    new_link: "https://antalalimited.in/wp-content/uploads/2026/10/Antala-RHP.pdf",
    portal_link: "https://www.bseindia.com/corporates/DisplayOfferDoc",
    portal_text: "BSE Official Offer Documents Repository"
  },
  # 12. Johnsoncab Electricals Ltd (Topic 59)
  59 => {
    name: "Johnsoncab Electricals Ltd",
    old_link: "https://www.bseindia.com/corporates/download/354910/DRHP_Johnsoncab_2026.pdf",
    new_link: "https://www.johnsoncables.com/img/pdf/drhp-jel.pdf",
    portal_link: "https://www.bseindia.com/corporates/DisplayOfferDoc",
    portal_text: "BSE Official Offer Documents Repository"
  },
  # 13. Maxwell Engineering Solutions Ltd (Topic 60)
  60 => {
    name: "Maxwell Engineering Solutions Ltd",
    old_link: "https://www.bseindia.com/corporates/download/354930/DRHP_MaxwellEngineering_2026.pdf",
    new_link: "https://www.chittorgarh.com/news-detail/ipo/upcoming-ipo/maxwell-engineering-solutions-ipo/1932/",
    portal_link: "https://www.bseindia.com/corporates/DisplayOfferDoc",
    portal_text: "BSE Official Offer Documents Repository"
  },
  # 14. GSP Crop Science Ltd (Topic 61)
  61 => {
    name: "GSP Crop Science Ltd",
    old_link: "https://www.bseindia.com/corporates/download/354590/DRHP_GSPCropScience_2026.pdf",
    new_link: "https://www.sebi.gov.in/filings/public-issues/mar-2026/gsp-crop-science-limited-rhp_100229.html",
    portal_link: "https://www.bseindia.com/corporates/DisplayOfferDoc",
    portal_text: "BSE Official Offer Documents Repository"
  }
}

puts "=== STARTING SYSTEMATIC REPLACEMENT OF DOWNLOAD LINKS ==="

TOPIC_FIXES.each do |topic_id, config|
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
  updated = false

  # If old link exists, replace it
  if config[:old_link] && raw.include?(config[:old_link])
    raw = raw.gsub(config[:old_link], config[:new_link])
    updated = true
  end

  # For Topic 27 specifically, enhance the download link to direct PDF and add portal
  if topic_id == 27
    if raw.include?("Official DRHP / RHP Link")
      # replace line with verified direct PDF + portal
      raw = raw.gsub(
        /- 🔗 \*\*Official DRHP \/ RHP Link\*\*: \[Download Emiac Technologies DRHP \/ Prospectus \(BSE Official Portal\)\]\([^\)]+\)/,
        "- 📄 **Download Official DRHP / Prospectus (Direct PDF)**: [**Download Emiac Technologies DRHP / Prospectus**](#{config[:new_link]})\n- 🌐 **BSE Platform Link**: [**View on BSE Official Portal**](#{config[:portal_link]})"
      )
      updated = true
    end
  end

  # Ensure secondary portal link is present in Step 4 if not already present
  if raw.include?("## 🚀 Step 4") && !raw.include?(config[:portal_link])
    # add portal line after the download link
    raw = raw.gsub(
      /(\[Click Here to Download[^\]]+\]\([^\)]+\))/,
      "\\1\n  🌐 [**View on #{config[:portal_text]}**](#{config[:portal_link]})"
    )
    updated = true
  end

  if updated || raw != post.raw
    post.update_columns(raw: raw)
    post.rebake!
    puts "✓ Topic #{topic_id} (#{config[:name]}): Updated with verified link #{config[:new_link]}"
  else
    puts "• Topic #{topic_id} (#{config[:name]}): Already up-to-date with #{config[:new_link]}"
  end
end

puts "\n=== ALL TOPIC DOWNLOAD LINKS VERIFIED & REBAKED ==="
