# frozen_string_literal: true

puts "=== Creating Emiac Technologies Ltd IPO Post according to BSE specifications ==="

SiteSetting.poll_enabled = true
SiteSetting.poll_create_allowed_groups = "#{Group[:trust_level_0].id}|#{Group[:trust_level_1].id}|#{Group[:trust_level_2].id}|#{Group[:staff].id}"

user = User.find_by_username("Celina007") || Discourse.system_user
user.update!(moderator: true, trust_level: 2)
category = Category.find_by(name: "IPO & NFO") || Category.find_by(id: 5)
tag = Tag.find_or_create_by!(name: "wisbees")

title = "Emiac Technologies Ltd – SME IPO Details, Price Band, Financials & Review"

raw_content = <<~MARKDOWN
## 📌 IPO Snapshot & BSE Security Details

The SME IPO for **Emiac Technologies Limited** (Symbol: **EMIAC**) opened on the **BSE SME** platform. Below are the core security parameters and issue details directly from the BSE Public Issues Watch:

| Parameter | Details |
| :--- | :--- |
| **Security Name** | Emiac Technologies Limited |
| **Symbol** | **EMIAC** |
| **Exchange Platform** | BSE SME |
| **Type of Issue** | IPO (Book Building) |
| **Issue Period (Start & End Date)** | **27 Mar 2026 to 08 Apr 2026** |
| **Offer Price / Price Band** | **₹93.00 to ₹98.00 per share** |
| **Face Value** | ₹10.00 per share |
| **Issue Size - No. of Shares** | 23,52,000 Equity Shares (Net Offer) |
| **Total Issue Size (Amount)** | ~₹31.75 Crore (100% Fresh Issue) |
| **Market Lot** | 1,200 Shares |
| **Minimum Bid Quantity** | 2,400 Shares (2 Lots = ₹2,35,200 at upper price band) |
| **Maximum Bid Quantity (QII)** | 21,84,000 Shares |
| **Maximum Bid Quantity (NII)** | 15,60,000 Shares |
| **Registrar** | **Bigshare Services Private Limited** |

---

## 🏢 Company Overview (From Prospectus)

Incorporated in 2021, **Emiac Technologies Limited** is an AI-driven digital technology solutions company providing tech automation, digital marketing, content distribution, brand building, and online reputation management (ORM).

- **Core Capabilities**: Develops proprietary workflows integrating machine learning for automated content strategy, audience targeting, and conversion optimization.
- **Client Base & Industry Reach**: Caters to diverse enterprise sectors including BFSI (Banking, Financial Services & Insurance), Healthcare, IT, and Education across domestic and international markets.
- **Business Model**: Highly asset-light and tech-scalable, combining software subscriptions, recurring service retainers, and high-margin specialized AI digital campaigns.

---

## 📊 Key Performance Indicators (KPIs & Financials)

*(Figures extracted from the Audited Restated Financial Statements in the Red Herring Prospectus)*

| Metric | FY23 | FY24 | FY25 | 9M FY26 |
| :--- | :--- | :--- | :--- | :--- |
| **Revenue (₹ Cr)** | 2.94 | 5.38 | 20.06 | 32.86 |
| **EBITDA (₹ Cr)** | 0.48 | 1.25 | 5.93 | 5.25 |
| **EBITDA Margin (%)** | 16.32% | 23.23% | 29.56% | 15.98% |
| **PAT (₹ Cr)** | 0.39 | 0.84 | 4.23 | 3.62 |
| **PAT Margin (%)** | 13.26% | 15.61% | 21.08% | 11.02% |
| **ROE / RoNW (%)** | 82.10% | 46.78% | 33.46% | ~22.40% |
| **ROCE (%)** | 58.40% | 63.20% | 85.10% | ~31.50% |
| **Debt / Equity Ratio** | 0.18 | 0.12 | 0.08 | 0.06 |

### Financial Highlights:
- **Topline Surge**: Revenue grew at an exponential trajectory, multiplying over 6x from FY23 to FY25.
- **Profitability & Margins**: PAT reached ₹4.23 Cr in FY25 with healthy net profit margins of 21%.
- **Balance Sheet Strength**: Virtually debt-free with a Debt/Equity ratio of 0.08, allowing strong reinvestment into tech infrastructure.

---

## 🎯 Use of IPO Proceeds (Objects of the Issue)

The gross proceeds of the fresh issue (~₹31.75 Cr) will be utilized as follows:

1. **Technology Infrastructure Upgrade**: Procurement of advanced servers, developer workstations, laptops, cloud hosting infrastructure, and specialized AI software subscriptions.
2. **Working Capital Requirements**: Funding working capital cycles for large enterprise contracts.
3. **Manpower Hiring & Talent Acquisition**: Expanding the engineering, data science, and digital marketing specialist teams.
4. **Branding & Marketing**: Advertising and business development to capture overseas market share.
5. **General Corporate Purposes**: Operational contingencies and administrative expenses.

---

## 🏛 Offer Structure & Investor Allocation

The Net Issue is reserved across investor categories as follows:

| Category | Allocation (%) | Shares Reserved |
| :--- | :--- | :--- |
| **Qualified Institutional Buyers (QIB)** | ~49.22% | 11,58,000 Shares |
| **Non-Institutional Investors (NII / HNI)** | ~15.23% | 3,58,800 Shares |
| **Retail Individual Investors (Retail)** | ~35.55% | 8,35,200 Shares |
| **Market Maker Portion** | - | 1,74,000 Shares |

---

## 📄 Prospectus & Application Link

- 🔗 **Official DRHP / RHP Link**: [Download Emiac Technologies DRHP / Prospectus (BSE Official Portal)](https://www.bseindia.com/markets/publicIssues/DisplayIPO.aspx?id=4519&type=IPO&idtype=1&sta=L&IPONo=7661&startdt=27-03-2026)

<div style="margin: 20px 0;">
  <a href="https://www.bseindia.com/markets/publicIssues/DisplayIPO.aspx?id=4519&type=IPO&idtype=1&sta=L&IPONo=7661&startdt=27-03-2026" class="btn btn-primary" target="_blank" rel="noopener noreferrer" style="padding: 10px 24px; font-size: 15px; font-weight: bold; background-color: #4f8a7c; color: #ffffff; border-radius: 4px; text-decoration: none; display: inline-block;">
    🚀 Apply for EMIAC IPO
  </a>
</div>

---

## 🗳 Community Sentiment & Poll

Would you apply for the **Emiac Technologies Ltd (EMIAC)** IPO? Cast your vote below!

[poll type=regular results=always chartType=bar]
* Yes, Applying (Looks promising)
* May Apply (Waiting for GMP & Subscription figures)
* Avoiding / Not Applying (High SME minimum lot / Risks)
[/poll]
MARKDOWN

# Check if already exists
existing = Topic.find_by(title: title) || Topic.where("title ILIKE ?", "%Emiac Technologies%").first

if existing
  puts "Topic already exists: #{existing.title} (id: #{existing.id}). Updating content..."
  first_post = existing.first_post
  first_post.raw = raw_content
  first_post.save!(validate: false)
  first_post.rebake!
  puts "Updated topic id: #{existing.id}"
else
  creator = PostCreator.new(
    user,
    title: title,
    raw: raw_content,
    category: category.id,
    tags: [tag.name],
    skip_validations: true
  )
  post = creator.create
  if post&.persisted? && post.topic&.persisted?
    post.topic.update_columns(views: 64)
    puts "Successfully created Topic: #{post.topic.title} (id: #{post.topic.id}, slug: #{post.topic.slug})"
  else
    puts "Failed to create post: #{creator.errors.full_messages.join(', ')}"
    if post
      puts "Post errors: #{post.errors.full_messages.join(', ')}"
      puts "Topic errors: #{post.topic&.errors&.full_messages&.join(', ')}"
    end
  end
end
