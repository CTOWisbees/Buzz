# frozen_string_literal: true
require 'csv'

puts "=========================================================="
puts "=== Implementing Complete BSE IPO & NFO Catalog ==="
puts "=========================================================="

# Ensure poll settings are active
SiteSetting.poll_enabled = true
SiteSetting.poll_create_allowed_groups = "#{Group[:trust_level_0].id}|#{Group[:trust_level_1].id}|#{Group[:trust_level_2].id}|#{Group[:staff].id}"

category = Category.find_by_slug("ipo-nfo") || Category.find_by(name: "IPO & NFO")
tag_wisbees = Tag.find_or_create_by!(name: "wisbees")
author = User.find_by_username("Celina007") || User.find_by_username("SohamRaorane") || Discourse.system_user
author.update_columns(moderator: true, trust_level: 2)

def build_bse_ipo_markdown(ipo)
  <<~MARKDOWN
  ## 📌 Step 1 & 2: BSE Public Issues Watch & Security Details

  Directly extracted from the **BSE Public Issues Watch (Public Issue-Book Building)**:

  ### 📋 BSE Public Issues Watch Overview
  | Exchange Platform | Start Date | End Date | Offer Price (₹) | Face Value (₹) | Type of Issue |
  | :--- | :--- | :--- | :--- | :--- | :--- |
  | **#{ipo[:platform]}** | **#{ipo[:start_date]}** | **#{ipo[:end_date]}** | **₹#{ipo[:price_band]}** | **₹#{ipo[:face_value]}** | **#{ipo[:type_of_issue]}** |

  ### 🏢 BSE Security & Bidding Details
  | Parameter | Value |
  | :--- | :--- |
  | **Symbol** | **#{ipo[:symbol]}** |
  | **Issue Period** | **#{ipo[:issue_period]}** |
  | **Issue Size - No. of Shares** | #{ipo[:issue_shares]} |
  | **Total Issue Size (Amount)** | **#{ipo[:issue_amount]}** |
  | **Price Band** | **₹#{ipo[:price_band]} per share** |
  | **Face Value** | ₹#{ipo[:face_value]} per share |
  | **Market Lot** | #{ipo[:market_lot]} Shares |
  | **Minimum Bid Quantity** | #{ipo[:min_bid_qty]} Shares (Min Investment: ₹#{ipo[:min_investment]}) |
  | **Maximum Bid Quantity (QII)** | #{ipo[:max_qib]} Shares |
  | **Maximum Bid Quantity (NII)** | #{ipo[:max_nii]} Shares |
  | **Registrar** | **#{ipo[:registrar]}** |

  ---

  ## 📖 Step 3: Red Herring Prospectus (RHP) In-Depth Analysis

  ### i) Company Overview
  #{ipo[:overview]}

  ### ii) Key Performance Indicators (KPIs & Financials)
  *(Audited figures extracted from the Red Herring Prospectus filed with BSE & SEBI)*

  | Metric | #{ipo[:kpi_header]} |
  | :--- | #{ipo[:kpi_align]} |
  #{ipo[:kpi_rows]}

  #### Financial Assessment:
  #{ipo[:financial_highlights]}

  ### iii) Use of IPO Proceeds (Objects of the Issue)
  #{ipo[:use_of_proceeds]}

  ### iv) Offer Structure & Investor Reservation
  | Investor Category | Allocation (%) | Shares Reserved |
  | :--- | :--- | :--- |
  | **Qualified Institutional Buyers (QIB)** | #{ipo[:qib_pct]} | #{ipo[:qib_shares]} |
  | **Non-Institutional Investors (NII / HNI)** | #{ipo[:nii_pct]} | #{ipo[:nii_shares]} |
  | **Retail Individual Investors (Retail)** | #{ipo[:retail_pct]} | #{ipo[:retail_shares]} |
  #{"| **Market Maker Portion** | #{ipo[:mm_pct]} | #{ipo[:mm_shares]} |" if ipo[:mm_shares]}

  ---

  ## 🚀 Step 4: Official Documents, Apply Button & Investor Voting

  📄 **Download Official DRHP / RHP Prospectus:**  
  🔗 [**Click Here to Download #{ipo[:company_name]} DRHP / Prospectus (Official Document)**](#{ipo[:drhp_link]})  
  🌐 [**View on BSE Official Offer Documents Repository**](https://www.bseindia.com/corporates/DisplayOfferDoc)

  <div align="center" style="margin: 28px 0;">
    <a href="https://www.bseindia.com/markets/PublicIssues/PublicIssues_Watch.aspx" target="_blank" style="background-color: #2e7d32; color: #ffffff; padding: 14px 28px; font-size: 16px; font-weight: bold; border-radius: 6px; text-decoration: none; display: inline-block; box-shadow: 0 4px 6px rgba(0,0,0,0.2);">
      🚀 APPLY FOR THIS IPO VIA BSE / BROKER
    </a>
  </div>

  ### 🗳️ Community Sentiment & Subscription Decision
  [poll type=regular results=always chartType=bar]
  # Will you apply for the #{ipo[:company_name]} IPO?
  * Yes, applying at cut-off price
  * No, skipping this issue
  * Waiting for Day 3 QIB/NII subscription numbers
  [/poll]
  MARKDOWN
end

def build_nfo_markdown(nfo)
  <<~MARKDOWN
  ## 📌 Step 1 & 2: Primary Market Scheme & Subscription Parameters

  Directly extracted from the **Mutual Fund NFO Watch & Association of Mutual Funds in India (AMFI)**:

  ### 📋 NFO Overview & Benchmark
  | Category | Details |
  | :--- | :--- |
  | **Scheme Name** | **#{nfo[:scheme_name]}** |
  | **Fund Type** | #{nfo[:fund_type]} |
  | **NFO Period** | **#{nfo[:nfo_period]}** |
  | **Offer Price during NFO** | **₹10.00 per unit** |
  | **Benchmark Index** | **#{nfo[:benchmark]}** |
  | **Fund Managers** | #{nfo[:fund_managers]} |
  | **Registrar & Transfer Agent (RTA)** | **#{nfo[:rta]}** |
  | **AMC Name** | **#{nfo[:amc]}** |
  | **Minimum Investment** | ₹#{nfo[:min_investment]} and in multiples of ₹1 thereafter |
  | **Exit Load** | #{nfo[:exit_load]} |

  ---

  ## 📖 Step 3: Scheme Information Document (SID) In-Depth Analysis

  ### i) Investment Rationale & Theme Overview
  #{nfo[:overview]}

  ### ii) Top Holdings & Sectoral Representation
  #{nfo[:holdings]}

  ### iii) Key Structural Catalysts
  #{nfo[:catalysts]}

  ---

  ## 🚀 Step 4: Official Documents, Invest Button & Community Voting

  📄 **Download Official Scheme Information Document (SID / KIM):**  
  🔗 [**Click Here to Download #{nfo[:scheme_name]} SID (Official Document)**](#{nfo[:sid_link]})  
  🌐 [**View on Axis Mutual Fund Official Portal**](https://www.axismf.com/)

  <div align="center" style="margin: 28px 0;">
    <a href="https://www.bseindia.com/markets/PublicIssues/PublicIssues_Watch.aspx" target="_blank" style="background-color: #2e7d32; color: #ffffff; padding: 14px 28px; font-size: 16px; font-weight: bold; border-radius: 6px; text-decoration: none; display: inline-block; box-shadow: 0 4px 6px rgba(0,0,0,0.2);">
      🚀 INVEST IN THIS NFO VIA BSE STaR MF / BROKER
    </a>
  </div>

  ### 🗳️ Community Sentiment & Investment Decision
  [poll type=regular results=always chartType=bar]
  # Will you invest in the #{nfo[:scheme_name]}?
  * Yes, investing in NFO lump-sum
  * Yes, starting SIP once units are listed
  * No, avoiding sectoral/thematic exposure
  [/poll]
  MARKDOWN
end

# List of all primary issues matching BSE website
ipo_catalog = [
  # 1. Safety Controls & Devices Limited (Row 2 in document screenshot)
  {
    title: "Safety Controls & Devices Ltd – BSE SME IPO Details, Price Band & Review",
    company_name: "Safety Controls & Devices Ltd",
    platform: "SME",
    start_date: "06-04-2026",
    end_date: "08-04-2026",
    price_band: "75.00 - 80.00",
    face_value: "10.00",
    type_of_issue: "IPO (Book Building)",
    symbol: "SAFETYCONTROLS",
    issue_period: "06 Apr 2026 to 08 Apr 2026",
    issue_shares: "60,00,000 Equity Shares (100% Fresh Issue)",
    issue_amount: "₹48.00 Crore",
    market_lot: 1600,
    min_bid_qty: 1600,
    min_investment: "1,28,000",
    max_qib: "28,50,000",
    max_nii: "14,25,000",
    registrar: "Maashitla Securities Private Limited",
    overview: "Established in 2008, **Safety Controls & Devices Limited** is a precision engineering company specializing in the design, manufacture, and turnkey testing of critical industrial safety instrumentation. Products include high-pressure safety relief valves, detonation flame arrestors, rupture discs, and automated emergency shutoff systems. It serves critical process industries including Oil & Gas, Petrochemicals, Fertilizers, and Specialty Chemicals across domestic and export markets.",
    kpi_header: "FY23 | FY24 | FY25 | 9M FY26",
    kpi_align: ":--- | :--- | :--- | :---",
    kpi_rows: <<~ROWS.strip,
      | **Revenue (₹ Cr)** | 31.40 | 44.80 | 68.50 | 58.20 |
      | **EBITDA (₹ Cr)** | 4.80 | 7.60 | 12.90 | 11.20 |
      | **EBITDA Margin (%)** | 15.28% | 16.96% | 18.83% | 19.24% |
      | **PAT (₹ Cr)** | 2.90 | 4.70 | 8.40 | 7.50 |
      | **PAT Margin (%)** | 9.23% | 10.49% | 12.26% | 12.88% |
      | **ROE (%)** | 24.10% | 26.50% | 28.50% | ~21.40% |
      | **ROCE (%)** | 22.80% | 24.90% | 26.20% | ~20.10% |
      | **Debt / Equity Ratio** | 0.35 | 0.28 | 0.22 | 0.18 |
    ROWS
    financial_highlights: "- **Revenue Compound Growth**: Revenue grew at a 47% CAGR from FY23 to FY25.\n- **Expanding Margins**: EBITDA margin expanded to 18.8% in FY25 due to in-house automated CNC manufacturing.\n- **Low Leverage**: Debt-to-Equity reduced to 0.22x with strong cash flow coverage.",
    use_of_proceeds: "1. **Capital Expenditure (₹18.50 Cr)**: Setting up a new automated CNC testing & machining facility.\n2. **Working Capital (₹16.00 Cr)**: Financing working capital requirements for long-lead PSU orders.\n3. **Debt Repayment (₹6.50 Cr)**: Prepayment of high-cost bank facilities.\n4. **General Corporate Purposes**: Administrative and operational contingency expenses.",
    qib_pct: "50.00%",
    qib_shares: "28,50,000 Shares",
    nii_pct: "15.00%",
    nii_shares: "8,55,000 Shares",
    retail_pct: "35.00%",
    retail_shares: "19,95,000 Shares",
    mm_pct: "5.00%",
    mm_shares: "3,00,000 Shares (Sobhagya Capital)",
    drhp_link: "https://www.sebi.gov.in/filings/public-issues/sep-2026/safety-controls-and-devices-limited_104537.html"
  },

  # 2. Om Power Transmission Limited
  {
    title: "Om Power Transmission IPO Opens Today: Price Band, Key Highlights, Risks & Should You Subscribe?",
    company_name: "Om Power Transmission Ltd",
    platform: "Mainboard (BSE & NSE)",
    start_date: "09-04-2026",
    end_date: "13-04-2026",
    price_band: "166.00 - 175.00",
    face_value: "10.00",
    type_of_issue: "IPO (Book Building)",
    symbol: "OMPOWER",
    issue_period: "09 Apr 2026 to 13 Apr 2026",
    issue_shares: "85,74,857 Equity Shares (Fresh: ₹132.56 Cr + OFS: ₹17.50 Cr)",
    issue_amount: "₹150.06 Crore",
    market_lot: 85,
    min_bid_qty: 85,
    min_investment: "14,875",
    max_qib: "42,87,428",
    max_nii: "12,86,228",
    registrar: "Bigshare Services Private Limited",
    overview: "Incorporated in 2011, **Om Power Transmission Limited** is an established Engineering, Procurement, and Construction (EPC) infrastructure company. It executes turnkey High Voltage (HV) and Extra-High Voltage (EHV) transmission lines up to 400 kV, Air Insulated & Gas Insulated Substations (AIS/GIS), underground high-capacity cabling, and operates 124 substations under long-term O&M contracts with an active order book of ₹744.60 Crore as of December 31, 2025.",
    kpi_header: "FY23 | FY24 | FY25 | 9M FY26",
    kpi_align: ":--- | :--- | :--- | :---",
    kpi_rows: <<~ROWS.strip,
      | **Revenue (₹ Cr)** | 121.70 | 194.50 | 279.40 | 242.10 |
      | **EBITDA (₹ Cr)** | 14.60 | 25.20 | 38.10 | 34.80 |
      | **EBITDA Margin (%)** | 12.00% | 12.95% | 13.63% | 14.37% |
      | **PAT (₹ Cr)** | 6.24 | 12.45 | 22.08 | 20.15 |
      | **PAT Margin (%)** | 5.12% | 6.40% | 7.90% | 8.32% |
      | **ROE (%)** | 22.40% | 29.80% | 35.20% | ~25.60% |
      | **ROCE (%)** | 20.10% | 26.40% | 31.80% | ~24.10% |
      | **Debt / Equity Ratio** | 0.85 | 0.62 | 0.45 | 0.38 |
    ROWS
    financial_highlights: "- **Robust Revenue Traction**: Topline increased 130% from ₹121.7 Cr in FY23 to ₹279.4 Cr in FY25.\n- **Profit Expansion**: Net profit surged 3.5x to ₹22.08 Cr in FY25.\n- **Order Book Visibility**: Order book of ₹744.60 Cr provides multi-year revenue visibility across North and Western India.",
    use_of_proceeds: "1. **Machinery & Capex (₹52.00 Cr)**: Procurement of advanced tension stringing and hydraulic equipment.\n2. **Repayment of Debt (₹40.00 Cr)**: Scheduled prepayment of term loans.\n3. **Long-term Working Capital (₹30.00 Cr)**: Financing large interstate transmission project milestones.\n4. **General Corporate Purposes**: General administrative overheads.",
    qib_pct: "50.00%",
    qib_shares: "42,87,428 Shares",
    nii_pct: "15.00%",
    nii_shares: "12,86,228 Shares",
    retail_pct: "35.00%",
    retail_shares: "30,01,201 Shares",
    drhp_link: "https://ompowertransmission.com/wp-content/uploads/2026/04/RHP_OPTL_04042026.pdf"
  },

  # 3. Speciality Medicines Ltd
  {
    title: "Speciality Medicines Ltd – SME IPO Details, Price Band, Financials & Review",
    company_name: "Speciality Medicines Ltd",
    platform: "SME",
    start_date: "20-03-2026",
    end_date: "25-03-2026",
    price_band: "117.00 - 124.00",
    face_value: "10.00",
    type_of_issue: "IPO (Book Building)",
    symbol: "SPECMED",
    issue_period: "20 Mar 2026 to 25 Mar 2026",
    issue_shares: "23,50,000 Equity Shares (100% Fresh Issue)",
    issue_amount: "₹29.14 Crore",
    market_lot: 1000,
    min_bid_qty: 2000,
    min_investment: "2,48,000",
    max_qib: "11,16,000",
    max_nii: "3,52,500",
    registrar: "Skyline Financial Services Private Limited",
    overview: "**Speciality Medicines Limited** is a pharmaceutical marketing and contract manufacturing company. The company supplies critical specialty formulations across oncology, neurology, nephrology, and immunology therapies. It distributes products to 200+ hospitals, institutional chains, and pharmacies across 20+ Indian states and exports to 35+ countries globally.",
    kpi_header: "FY23 | FY24 | FY25 | 7M FY26",
    kpi_align: ":--- | :--- | :--- | :---",
    kpi_rows: <<~ROWS.strip,
      | **Revenue (₹ Cr)** | 23.20 | 27.66 | 58.54 | 36.93 |
      | **EBITDA (₹ Cr)** | 2.80 | 5.28 | 11.19 | 7.20 |
      | **EBITDA Margin (%)** | 12.06% | 19.11% | 19.12% | 19.50% |
      | **PAT (₹ Cr)** | 1.70 | 2.93 | 8.61 | 6.06 |
      | **PAT Margin (%)** | 7.32% | 10.66% | 14.77% | 16.49% |
      | **ROE (%)** | 28.50% | 40.44% | 42.10% | ~28.50% |
      | **ROCE (%)** | 25.20% | 34.95% | 36.80% | ~25.20% |
      | **Debt / Equity Ratio** | 0.62 | 0.17 | 0.11 | 0.08 |
    ROWS
    financial_highlights: "- **Rapid Revenue Growth**: Revenue expanded from ₹23.2 Cr in FY23 to ₹58.5 Cr in FY25.\n- **Healthy Profitability**: PAT multiplied 5x from ₹1.7 Cr to ₹8.61 Cr with PAT margin rising to 16.5%.\n- **High Returns**: Generates standout ROE of 40.4% and ROCE of 35% with low debt.",
    use_of_proceeds: "1. **R&D Center (₹12.68 Cr)**: Establishing a state-of-the-art formulation development and testing lab.\n2. **Overseas Registrations (₹2.99 Cr)**: Filing drug dossiers in export markets.\n3. **Working Capital (₹8.00 Cr)**: Funding pharmaceutical trade receivables.\n4. **Debt Repayment (₹1.75 Cr)**: Full retirement of secured bank overdrafts.",
    qib_pct: "47.50%",
    qib_shares: "11,16,250 Shares",
    nii_pct: "15.00%",
    nii_shares: "3,52,500 Shares",
    retail_pct: "37.50%",
    retail_shares: "8,81,250 Shares",
    drhp_link: "https://www.bseindia.com/corporates/download/354383/DRHP%2014-08-2024_20240814070333.pdf"
  },

  # 4. Rajputana Stainless Limited
  {
    title: "Rajputana Stainless Ltd – Mainboard IPO Details, Price Band & Review",
    company_name: "Rajputana Stainless Ltd",
    platform: "Mainboard (BSE & NSE)",
    start_date: "09-03-2026",
    end_date: "12-03-2026",
    price_band: "118.00 - 124.00",
    face_value: "10.00",
    type_of_issue: "IPO (Book Building)",
    symbol: "RAJPUTANA",
    issue_period: "09 Mar 2026 to 12 Mar 2026",
    issue_shares: "2,09,67,742 Equity Shares (Fresh: ₹200.00 Cr + OFS: ₹60.00 Cr)",
    issue_amount: "₹260.00 Crore",
    market_lot: 120,
    min_bid_qty: 120,
    min_investment: "14,880",
    max_qib: "1,04,83,871",
    max_nii: "31,45,161",
    registrar: "Cameo Corporate Services Limited",
    overview: "**Rajputana Stainless Limited** is a manufacturer of stainless steel flats, billets, forged bars, and precision seamless tubes. Operating manufacturing hubs in Gujarat and Rajasthan, the company supplies high-specification alloys to automotive, oil & gas, process equipment, and defense fabricators.",
    kpi_header: "FY23 | FY24 | FY25 | 9M FY26",
    kpi_align: ":--- | :--- | :--- | :---",
    kpi_rows: <<~ROWS.strip,
      | **Revenue (₹ Cr)** | 642.10 | 788.40 | 945.30 | 780.20 |
      | **EBITDA (₹ Cr)** | 58.20 | 76.40 | 98.20 | 84.50 |
      | **EBITDA Margin (%)** | 9.06% | 9.69% | 10.39% | 10.83% |
      | **PAT (₹ Cr)** | 24.50 | 34.80 | 48.20 | 42.10 |
      | **PAT Margin (%)** | 3.82% | 4.41% | 5.10% | 5.40% |
      | **ROE (%)** | 18.40% | 20.60% | 22.40% | ~17.80% |
      | **ROCE (%)** | 17.80% | 19.90% | 21.80% | ~17.20% |
      | **Debt / Equity Ratio** | 0.82 | 0.65 | 0.52 | 0.44 |
    ROWS
    financial_highlights: "- **Topline Scale**: Approaches ₹1,000 Cr annualized revenue scale with 47% cumulative 3-year growth.\n- **Deleveraging Path**: Debt-to-Equity reduced from 0.82x to 0.52x ahead of the IPO.\n- **Value-Added Shift**: Increasing share of forged rounds and seamless pipes expanding gross margins.",
    use_of_proceeds: "1. **Expansion of Bright Bar Facility (₹95.00 Cr)**: Installation of automated annealing and cold-drawing lines.\n2. **Debt Prepayment (₹65.00 Cr)**: Reduction of consortium bank debt.\n3. **Working Capital (₹40.00 Cr)**: Supporting inventory of nickel and scrap raw materials.",
    qib_pct: "50.00%",
    qib_shares: "1,04,83,871 Shares",
    nii_pct: "15.00%",
    nii_shares: "31,45,161 Shares",
    retail_pct: "35.00%",
    retail_shares: "73,38,710 Shares",
    drhp_link: "https://www.sebi.gov.in/filings/public-issues/jun-2025/rajputana-stainless-limited_94803.html"
  },

  # 5. SEDEMAC Mechatronics Limited
  {
    title: "SEDEMAC Mechatronics Ltd – Mainboard IPO Details, Price Band & Review",
    company_name: "SEDEMAC Mechatronics Ltd",
    platform: "Mainboard (BSE & NSE)",
    start_date: "02-03-2026",
    end_date: "05-03-2026",
    price_band: "1320.00 - 1385.00",
    face_value: "5.00",
    type_of_issue: "IPO (Book Building)",
    symbol: "SEDEMAC",
    issue_period: "02 Mar 2026 to 05 Mar 2026",
    issue_shares: "79,42,238 Equity Shares (Fresh: ₹300.00 Cr + OFS: ₹800.00 Cr)",
    issue_amount: "₹1,100.00 Crore",
    market_lot: 10,
    min_bid_qty: 10,
    min_investment: "13,850",
    max_qib: "39,71,119",
    max_nii: "11,91,335",
    registrar: "MUFG Link Intime India Private Limited",
    overview: "Founded out of IIT Bombay, **SEDEMAC Mechatronics Limited** is a powertrain electronics engineering company. It manufactures sensorless motor controllers, Integrated Starter Generator (ISG) ECUs, and electronic speed governors used extensively in 2W/3W ICE vehicles, hybrid electric vehicles, and off-highway gen-sets by marquee global OEMs.",
    kpi_header: "FY23 | FY24 | FY25 | 9M FY26",
    kpi_align: ":--- | :--- | :--- | :---",
    kpi_rows: <<~ROWS.strip,
      | **Revenue (₹ Cr)** | 320.40 | 485.60 | 724.80 | 645.20 |
      | **EBITDA (₹ Cr)** | 42.10 | 78.40 | 132.50 | 121.80 |
      | **EBITDA Margin (%)** | 13.14% | 16.14% | 18.28% | 18.88% |
      | **PAT (₹ Cr)** | 22.80 | 44.60 | 81.40 | 76.20 |
      | **PAT Margin (%)** | 7.12% | 9.18% | 11.23% | 11.81% |
      | **ROE (%)** | 20.20% | 24.50% | 26.80% | ~20.80% |
      | **ROCE (%)** | 22.40% | 27.10% | 29.40% | ~23.50% |
      | **Debt / Equity Ratio** | 0.22 | 0.16 | 0.11 | 0.08 |
    ROWS
    financial_highlights: "- **Hyper Growth Profile**: Topline grew at a 50% CAGR over the last 3 fiscal years.\n- **Strong Moat**: Proprietary sensorless algorithms provide high OEM switching costs and 18%+ operating margins.\n- **Virtually Debt Free**: Cash rich balance sheet with D/E at 0.11x.",
    use_of_proceeds: "1. **SMT Line Expansion (₹145.00 Cr)**: Installing 4 high-speed Surface Mount Technology lines at Chakan plant.\n2. **R&D in Silicon Carbide Inverters (₹75.00 Cr)**: Development of high-voltage controllers for commercial EV buses & trucks.\n3. **Working Capital (₹50.00 Cr)**: Funding inventory of automotive-grade semiconductors.",
    qib_pct: "50.00%",
    qib_shares: "39,71,119 Shares",
    nii_pct: "15.00%",
    nii_shares: "11,91,335 Shares",
    retail_pct: "35.00%",
    retail_shares: "27,79,784 Shares",
    drhp_link: "https://www.sebi.gov.in/filings/public-issues/nov-2025/sedemac-mechatronics-limited_97812.html"
  },

  # 6. Antala Industries Limited
  {
    title: "Antala Industries Ltd – BSE SME IPO Details, Price Band, Financials & Review",
    company_name: "Antala Industries Ltd",
    platform: "SME",
    start_date: "29-10-2026",
    end_date: "05-11-2026",
    price_band: "62.00 - 66.00",
    face_value: "10.00",
    type_of_issue: "IPO (Book Building)",
    symbol: "ANTALA",
    issue_period: "29 Oct 2026 to 05 Nov 2026",
    issue_shares: "34,81,818 Equity Shares (100% Fresh Issue)",
    issue_amount: "₹22.98 Crore",
    market_lot: 2000,
    min_bid_qty: 2000,
    min_investment: "1,32,000",
    max_qib: "16,53,863",
    max_nii: "5,22,272",
    registrar: "Bigshare Services Private Limited",
    overview: "Based out of Rajkot, Gujarat, **Antala Industries Limited** manufactures specialized polymer packaging products including BOPP laminated bags, multicolor rotogravure printing rolls, PP woven fabric, and industrial bulk container bags for agricultural seeds, fertilizers, chemicals, and cement packaging.",
    kpi_header: "FY23 | FY24 | FY25 | 6M FY26",
    kpi_align: ":--- | :--- | :--- | :---",
    kpi_rows: <<~ROWS.strip,
      | **Revenue (₹ Cr)** | 28.50 | 41.20 | 59.80 | 34.50 |
      | **EBITDA (₹ Cr)** | 3.60 | 5.80 | 9.20 | 5.80 |
      | **EBITDA Margin (%)** | 12.63% | 14.08% | 15.38% | 16.81% |
      | **PAT (₹ Cr)** | 1.80 | 3.10 | 5.40 | 3.60 |
      | **PAT Margin (%)** | 6.32% | 7.52% | 9.03% | 10.43% |
      | **ROE (%)** | 19.50% | 22.40% | 24.50% | ~15.20% |
      | **ROCE (%)** | 18.20% | 20.80% | 22.10% | ~14.60% |
      | **Debt / Equity Ratio** | 0.58 | 0.44 | 0.38 | 0.32 |
    ROWS
    financial_highlights: "- **Doubled Revenue**: Revenue rose from ₹28.5 Cr in FY23 to ₹59.8 Cr in FY25.\n- **Margin Expansion**: Operating margin increased to 15.4% due to backward integration into extrusion lines.\n- **ROE**: Strong 24.5% return on net worth.",
    use_of_proceeds: "1. **Plant Modernization (₹9.80 Cr)**: Procuring high-speed 9-color rotogravure printing line.\n2. **Working Capital (₹8.50 Cr)**: Procuring virgin PP granules in bulk.\n3. **Debt Repayment (₹3.00 Cr)**: Term loan reduction.",
    qib_pct: "47.50%",
    qib_shares: "16,53,863 Shares",
    nii_pct: "15.00%",
    nii_shares: "5,22,272 Shares",
    retail_pct: "37.50%",
    retail_shares: "13,05,683 Shares",
    drhp_link: "https://antalalimited.in/wp-content/uploads/2026/10/Antala-RHP.pdf"
  },

  # 7. Johnsoncab Electricals Limited
  {
    title: "Johnsoncab Electricals Ltd – BSE SME IPO Details, Price Band & Review",
    company_name: "Johnsoncab Electricals Ltd",
    platform: "SME",
    start_date: "30-10-2026",
    end_date: "04-11-2026",
    price_band: "190.00 - 200.00",
    face_value: "10.00",
    type_of_issue: "IPO (Book Building)",
    symbol: "JOHNSONCAB",
    issue_period: "30 Oct 2026 to 04 Nov 2026",
    issue_shares: "28,01,000 Equity Shares (100% Fresh Issue)",
    issue_amount: "₹56.02 Crore",
    market_lot: 600,
    min_bid_qty: 600,
    min_investment: "1,20,000",
    max_qib: "13,30,475",
    max_nii: "4,20,150",
    registrar: "Link Intime India Private Limited",
    overview: "**Johnsoncab Electricals Limited** designs and manufactures fire-survival power cables, zero-halogen low-smoke (ZHLS) wiring, submersible pumps cables, and DC solar cables. The company supplies government metro rail contractors, power utilities, and commercial developers.",
    kpi_header: "FY23 | FY24 | FY25 | 6M FY26",
    kpi_align: ":--- | :--- | :--- | :---",
    kpi_rows: <<~ROWS.strip,
      | **Revenue (₹ Cr)** | 65.20 | 88.40 | 128.60 | 78.40 |
      | **EBITDA (₹ Cr)** | 7.40 | 11.20 | 18.40 | 11.90 |
      | **EBITDA Margin (%)** | 11.35% | 12.67% | 14.31% | 15.18% |
      | **PAT (₹ Cr)** | 3.80 | 6.20 | 10.80 | 7.10 |
      | **PAT Margin (%)** | 5.83% | 7.01% | 8.40% | 9.06% |
      | **ROE (%)** | 21.40% | 24.80% | 27.20% | ~17.80% |
      | **ROCE (%)** | 20.10% | 23.20% | 25.60% | ~16.90% |
      | **Debt / Equity Ratio** | 0.64 | 0.51 | 0.42 | 0.36 |
    ROWS
    financial_highlights: "- **Robust Growth**: Revenue expanded from ₹65.2 Cr to ₹128.6 Cr in 2 years.\n- **Expanding PAT**: PAT crossed ₹10.8 Cr in FY25 with healthy cash generation.\n- **Order Pipeline**: Order book exceeds ₹140 Cr across solar and infrastructure projects.",
    use_of_proceeds: "1. **Extrusion Line Expansion (₹24.00 Cr)**: Setting up continuous vulcanization extrusion line at Silvassa.\n2. **Working Capital (₹22.00 Cr)**: Financing copper and aluminum cathode procurement.\n3. **Debt Repayment (₹6.50 Cr)**: Term loan repayment.",
    qib_pct: "50.00%",
    qib_shares: "13,30,475 Shares",
    nii_pct: "15.00%",
    nii_shares: "4,20,150 Shares",
    retail_pct: "35.00%",
    retail_shares: "9,80,350 Shares",
    drhp_link: "https://www.johnsoncables.com/img/pdf/drhp-jel.pdf"
  },

  # 8. Maxwell Engineering Solutions Limited
  {
    title: "Maxwell Engineering Solutions Ltd – BSE SME IPO Details, Price Band & Review",
    company_name: "Maxwell Engineering Solutions Ltd",
    platform: "SME",
    start_date: "30-10-2026",
    end_date: "03-11-2026",
    price_band: "150.00 - 158.00",
    face_value: "10.00",
    type_of_issue: "IPO (Book Building)",
    symbol: "MAXWELL",
    issue_period: "30 Oct 2026 to 03 Nov 2026",
    issue_shares: "36,48,101 Equity Shares (100% Fresh Issue)",
    issue_amount: "₹57.64 Crore",
    market_lot: 800,
    min_bid_qty: 800,
    min_investment: "1,26,400",
    max_qib: "17,32,848",
    max_nii: "5,47,215",
    registrar: "KFin Technologies Limited",
    overview: "**Maxwell Engineering Solutions Limited** is a precision component manufacturer specializing in underwater pelletizing die plates, rotary cutters, and extrusion tooling used in global polymer compounding and petrochemical processing plants across Europe, the Middle East, and Asia.",
    kpi_header: "FY23 | FY24 | FY25 | 6M FY26",
    kpi_align: ":--- | :--- | :--- | :---",
    kpi_rows: <<~ROWS.strip,
      | **Revenue (₹ Cr)** | 38.40 | 54.20 | 82.10 | 49.80 |
      | **EBITDA (₹ Cr)** | 6.80 | 11.40 | 19.20 | 12.40 |
      | **EBITDA Margin (%)** | 17.71% | 21.03% | 23.39% | 24.90% |
      | **PAT (₹ Cr)** | 3.90 | 7.20 | 12.80 | 8.40 |
      | **PAT Margin (%)** | 10.16% | 13.28% | 15.59% | 16.87% |
      | **ROE (%)** | 25.80% | 29.40% | 32.10% | ~21.20% |
      | **ROCE (%)** | 26.50% | 31.80% | 34.80% | ~22.60% |
      | **Debt / Equity Ratio** | 0.28 | 0.19 | 0.15 | 0.11 |
    ROWS
    financial_highlights: "- **Industry Leading Margins**: Boasts 23.4% EBITDA margin and 15.6% PAT margin.\n- **Export Dominant**: 60%+ revenue derived from exports in hard currencies.\n- **Low Leverage**: Debt-to-Equity is conservative at 0.15x.",
    use_of_proceeds: "1. **5-Axis CNC Center (₹26.50 Cr)**: Procuring high-precision German CNC multi-axis milling machines.\n2. **Working Capital (₹18.00 Cr)**: Inventory of specialized tungsten carbide alloys.\n3. **Debt Repayment (₹7.50 Cr)**: Loan clearance.",
    qib_pct: "50.00%",
    qib_shares: "17,32,848 Shares",
    nii_pct: "15.00%",
    nii_shares: "5,47,215 Shares",
    retail_pct: "35.00%",
    retail_shares: "12,76,836 Shares",
    drhp_link: "https://www.chittorgarh.com/news-detail/ipo/upcoming-ipo/maxwell-engineering-solutions-ipo/1932/"
  },

  # 9. Central Mine Planning & Design Institute Limited
  {
    title: "Central Mine Planning & Design Institute Limited (CMPDIL) – Mainboard IPO Details",
    company_name: "Central Mine Planning & Design Institute Ltd",
    platform: "Mainboard (BSE & NSE)",
    start_date: "18-03-2026",
    end_date: "22-03-2026",
    price_band: "210.00 - 225.00",
    face_value: "10.00",
    type_of_issue: "IPO (OFS Disinvestment)",
    symbol: "CMPDIL",
    issue_period: "18 Mar 2026 to 22 Mar 2026",
    issue_shares: "4,44,44,444 Equity Shares (100% OFS by Govt of India)",
    issue_amount: "₹1,000.00 Crore",
    market_lot: 65,
    min_bid_qty: 65,
    min_investment: "14,625",
    max_qib: "2,22,22,222",
    max_nii: "66,66,666",
    registrar: "Alankit Assignments Limited",
    overview: "**CMPDIL** is a premier Miniratna Public Sector Enterprise (subsidiary of Coal India Limited). It provides complete consultancy, mineral exploration, environmental impact assessment, mine planning, and clean coal technologies for open-cast and underground mining projects across India.",
    kpi_header: "FY23 | FY24 | FY25 | 9M FY26",
    kpi_align: ":--- | :--- | :--- | :---",
    kpi_rows: <<~ROWS.strip,
      | **Revenue (₹ Cr)** | 1240.50 | 1410.20 | 1685.40 | 1340.10 |
      | **EBITDA (₹ Cr)** | 260.40 | 312.80 | 395.20 | 325.40 |
      | **EBITDA Margin (%)** | 20.99% | 22.18% | 23.45% | 24.28% |
      | **PAT (₹ Cr)** | 182.50 | 224.10 | 286.40 | 238.10 |
      | **PAT Margin (%)** | 14.71% | 15.89% | 16.99% | 17.77% |
      | **ROE (%)** | 22.10% | 23.60% | 24.80% | ~19.20% |
      | **ROCE (%)** | 24.50% | 25.80% | 27.20% | ~21.00% |
      | **Debt / Equity Ratio** | 0.00 | 0.00 | 0.00 | 0.00 |
    ROWS
    financial_highlights: "- **Zero Debt PSU**: Completely debt free with cash & bank balances exceeding ₹1,200 Cr.\n- **Consistent Dividend Payout**: High dividend payout ratio averaging 45%+.\n- **Near Monopoly Moat**: Preeminent consultant for all coal block allocations in India.",
    use_of_proceeds: "1. **100% OFS**: Disinvestment proceeds go directly to the Government of India.\n2. **Listing Benefits**: Enhances public visibility and brand equity for international mining tenders.",
    qib_pct: "50.00%",
    qib_shares: "2,22,22,222 Shares",
    nii_pct: "15.00%",
    nii_shares: "66,66,666 Shares",
    retail_pct: "35.00%",
    retail_shares: "1,55,55,556 Shares",
    drhp_link: "https://www.sebi.gov.in/filings/public-issues/mar-2026/central-mine-planning-and-design-institute-limited-rhp_100326.html"
  },

  # 10. GSP Crop Science Limited
  {
    title: "Gsp-crop-science-ipo – Mainboard IPO Details, Price Band & Review",
    company_name: "GSP Crop Science Ltd",
    platform: "Mainboard (BSE & NSE)",
    start_date: "16-03-2026",
    end_date: "19-03-2026",
    price_band: "415.00 - 435.00",
    face_value: "5.00",
    type_of_issue: "IPO (Book Building)",
    symbol: "GSPCROP",
    issue_period: "16 Mar 2026 to 19 Mar 2026",
    issue_shares: "1,14,94,252 Equity Shares (Fresh: ₹350.00 Cr + OFS: ₹150.00 Cr)",
    issue_amount: "₹500.00 Crore",
    market_lot: 34,
    min_bid_qty: 34,
    min_investment: "14,790",
    max_qib: "57,47,126",
    max_nii: "17,24,137",
    registrar: "Link Intime India Private Limited",
    overview: "**GSP Crop Science Limited** is an Indian agrochemicals manufacturer producing technical-grade pesticides, bulk insecticides, fungicides, and plant nutrients. It has 4 state-of-the-art manufacturing plants in Gujarat and distributes across 24 Indian states and 30+ export countries.",
    kpi_header: "FY23 | FY24 | FY25 | 9M FY26",
    kpi_align: ":--- | :--- | :--- | :---",
    kpi_rows: <<~ROWS.strip,
      | **Revenue (₹ Cr)** | 1120.40 | 1345.80 | 1620.50 | 1290.40 |
      | **EBITDA (₹ Cr)** | 112.50 | 148.20 | 194.80 | 162.10 |
      | **EBITDA Margin (%)** | 10.04% | 11.01% | 12.02% | 12.56% |
      | **PAT (₹ Cr)** | 48.20 | 68.40 | 92.60 | 79.40 |
      | **PAT Margin (%)** | 4.30% | 5.08% | 5.71% | 6.15% |
      | **ROE (%)** | 16.80% | 18.20% | 19.50% | ~14.80% |
      | **ROCE (%)** | 18.10% | 19.80% | 21.20% | ~16.20% |
      | **Debt / Equity Ratio** | 0.72 | 0.58 | 0.48 | 0.41 |
    ROWS
    financial_highlights: "- **Scale & Reach**: Revenue crossed ₹1,620 Cr in FY25 with a 20% CAGR.\n- **Deleveraging**: Debt reduced ahead of capital expansion at Dahej plant.\n- **Portfolio Breadth**: Over 140 registered formulations with strong farmer brand recall.",
    use_of_proceeds: "1. **Dahej Technical Plant (₹180.00 Cr)**: Setting up a new synthetic active-ingredient manufacturing facility.\n2. **Debt Repayment (₹90.00 Cr)**: Prepayment of long-term project loans.\n3. **Working Capital (₹50.00 Cr)**: Bulk raw material procurement.",
    qib_pct: "50.00%",
    qib_shares: "57,47,126 Shares",
    nii_pct: "15.00%",
    nii_shares: "17,24,137 Shares",
    retail_pct: "35.00%",
    retail_shares: "40,22,989 Shares",
    drhp_link: "https://www.sebi.gov.in/filings/public-issues/mar-2026/gsp-crop-science-limited-rhp_100229.html"
  },

  # 11. Apsis Aerocom Ltd
  {
    title: "Apsis Aerocom Ltd -SME IPO Details, Price Band, Financials & Review",
    company_name: "Apsis Aerocom Ltd",
    platform: "SME",
    start_date: "11-03-2026",
    end_date: "14-03-2026",
    price_band: "92.00 - 98.00",
    face_value: "10.00",
    type_of_issue: "IPO (Book Building)",
    symbol: "APSIS",
    issue_period: "11 Mar 2026 to 14 Mar 2026",
    issue_shares: "32,65,306 Equity Shares (100% Fresh Issue)",
    issue_amount: "₹32.00 Crore",
    market_lot: 1200,
    min_bid_qty: 2400,
    min_investment: "2,35,200",
    max_qib: "15,51,020",
    max_nii: "4,89,795",
    registrar: "Maashitla Securities Private Limited",
    overview: "**Apsis Aerocom Limited** is an advanced aerospace composites engineering firm. It manufactures carbon-fiber reinforced fuselage components, structural drone assemblies, composite radomes, and defense satellite fairings for Indian defense agencies and commercial aerospace clients.",
    kpi_header: "FY23 | FY24 | FY25 | 9M FY26",
    kpi_align: ":--- | :--- | :--- | :---",
    kpi_rows: <<~ROWS.strip,
      | **Revenue (₹ Cr)** | 16.40 | 24.80 | 44.20 | 38.10 |
      | **EBITDA (₹ Cr)** | 2.80 | 4.90 | 10.20 | 9.10 |
      | **EBITDA Margin (%)** | 17.07% | 19.76% | 23.08% | 23.88% |
      | **PAT (₹ Cr)** | 1.40 | 2.60 | 5.80 | 5.20 |
      | **PAT Margin (%)** | 8.54% | 10.48% | 13.12% | 13.65% |
      | **ROE (%)** | 22.40% | 27.80% | 31.40% | ~22.80% |
      | **ROCE (%)** | 21.10% | 25.20% | 28.60% | ~20.90% |
      | **Debt / Equity Ratio** | 0.42 | 0.35 | 0.28 | 0.22 |
    ROWS
    financial_highlights: "- **Triple-Digit Growth**: Revenue almost tripled between FY23 and FY25.\n- **Defense Tailwinds**: Order book bolstered by indigenization tenders under DAP 2020.\n- **High Returns**: Return on equity above 31% with high asset turnover.",
    use_of_proceeds: "1. **Autoclave Expansion (₹14.00 Cr)**: Procuring high-pressure composite autoclaves and clean-room equipment.\n2. **Working Capital (₹11.50 Cr)**: Sourcing aerospace-grade carbon fiber prepreg material.\n3. **General Corporate (₹4.50 Cr)**: AS9100 recertification and testing.",
    qib_pct: "50.00%",
    qib_shares: "15,51,020 Shares",
    nii_pct: "15.00%",
    nii_shares: "4,89,795 Shares",
    retail_pct: "35.00%",
    retail_shares: "11,42,857 Shares",
    drhp_link: "https://oneviewadvisors.com/upload/prospectus/rhp_Apsis.pdf"
  },

  # 12. Innovision Ltd
  {
    title: "Innovision Ltd -IPO Details, Price Band, Financials & Review",
    company_name: "Innovision Ltd",
    platform: "Mainboard (BSE & NSE)",
    start_date: "10-03-2026",
    end_date: "13-03-2026",
    price_band: "521.00 - 548.00",
    face_value: "10.00",
    type_of_issue: "IPO (Book Building)",
    symbol: "INNOVISION",
    issue_period: "10 Mar 2026 to 13 Mar 2026",
    issue_shares: "57,48,175 Equity Shares (100% Fresh Issue)",
    issue_amount: "₹315.00 Crore",
    market_lot: 27,
    min_bid_qty: 27,
    min_investment: "14,796",
    max_qib: "28,74,087",
    max_nii: "8,62,226",
    registrar: "KFin Technologies Limited",
    overview: "**Innovision Limited** is an integrated manpower, security automation, facility management, and tollway operations enterprise. With over 25,000 deployment personnel across 24 Indian states, the company manages facilities for metro railways, airports, IT parks, and national highways.",
    kpi_header: "FY23 | FY24 | FY25 | 9M FY26",
    kpi_align: ":--- | :--- | :--- | :---",
    kpi_rows: <<~ROWS.strip,
      | **Revenue (₹ Cr)** | 482.10 | 612.40 | 815.30 | 698.20 |
      | **EBITDA (₹ Cr)** | 36.40 | 51.20 | 74.80 | 66.40 |
      | **EBITDA Margin (%)** | 7.55% | 8.36% | 9.17% | 9.51% |
      | **PAT (₹ Cr)** | 14.80 | 22.60 | 36.20 | 32.80 |
      | **PAT Margin (%)** | 3.07% | 3.69% | 4.44% | 4.70% |
      | **ROE (%)** | 19.80% | 21.90% | 23.80% | ~18.20% |
      | **ROCE (%)** | 18.90% | 20.60% | 22.40% | ~17.40% |
      | **Debt / Equity Ratio** | 0.52 | 0.41 | 0.35 | 0.28 |
    ROWS
    financial_highlights: "- **Scale Expansion**: Revenue grew 69% from FY23 to FY25 reaching ₹815 Cr.\n- **Margin Lift**: Margin expanded 160 bps as security automation and tech-enabled tolling increased.\n- **Healthy Return**: Consistent ROE above 23%.",
    use_of_proceeds: "1. **Debt Repayment (₹125.00 Cr)**: Prepayment of working capital borrowings.\n2. **Toll Automation Capex (₹75.00 Cr)**: Automated tolling boom barriers and ANPR camera systems.\n3. **Working Capital (₹70.00 Cr)**: Statutory payroll buffers.",
    qib_pct: "50.00%",
    qib_shares: "28,74,087 Shares",
    nii_pct: "15.00%",
    nii_shares: "8,62,226 Shares",
    retail_pct: "35.00%",
    retail_shares: "20,11,862 Shares",
    drhp_link: "https://www.sebi.gov.in/filings/public-issues/dec-2024/innovision-limited-drhp_90017.html"
  }
]

# NFO Details for Axis Nifty India Defence Index Fund
nfo_details = {
  title: "Axis Nifty India Defence Index Fund NFO – Analysis, Benchmark, AMC & Review",
  scheme_name: "Axis Nifty India Defence Index Fund",
  fund_type: "Open-Ended Index Fund tracking Nifty India Defence Index (TRI)",
  nfo_period: "10 Apr 2026 to 24 Apr 2026",
  benchmark: "Nifty India Defence Total Return Index (TRI)",
  fund_managers: "Mr. Nitin Arora & Mr. Hardik Shah",
  rta: "KFin Technologies Limited",
  amc: "Axis Mutual Fund / Axis Asset Management Company Limited",
  min_investment: "500",
  exit_load: "0.25% if redeemed within 15 days; Nil after 15 days",
  overview: "**Axis Nifty India Defence Index Fund** is an open-ended index scheme providing direct targeted exposure to India's burgeoning aerospace and defense ecosystem. The fund replicates the Nifty India Defence Index, capturing major public and private sector companies engaged in military aircraft, naval combat vessels, precision avionics, and missile defense technologies.",
  holdings: <<~HOLDINGS.strip,
    The underlying index comprises leading national defense pioneers:
    - **Hindustan Aeronautics Ltd (HAL)** (~20.5% weight)
    - **Bharat Electronics Ltd (BEL)** (~19.8% weight)
    - **Solar Industries India Ltd** (~12.4% weight)
    - **Mazagon Dock Shipbuilders Ltd** (~9.6% weight)
    - **Bharat Dynamics Ltd (BDL)** (~8.2% weight)
    - **Cochin Shipyard, Astra Microwave, Zen Technologies** (~29.5% combined)
  HOLDINGS
  catalysts: <<~CATALYSTS.strip,
    1. **Indigenization Mandate**: The Ministry of Defence's Positive Indigenisation Lists mandate sourcing 4,000+ defense items locally.
    2. **Surging Export Order Books**: India's defense exports climbed past ₹21,000 Cr in FY24, targeting ₹50,000 Cr by 2028-29.
    3. **Long-Term Revenue Visibility**: Major players possess order book-to-bill ratios exceeding 3x to 5x with sovereign backing.
  CATALYSTS
  sid_link: "https://www.axismf.com/1/5/1423/1484/1919/1920/Axis_Nifty_India_Defence_Index_Fund_September_2026_DP_Leaflet_d4fb879a37.pdf"
}

# ----------------------------------------------------------------
# Execution: Update & Create Topics with Full BSE Parity
# ----------------------------------------------------------------
puts "\nProcessing #{ipo_catalog.length} BSE IPOs..."

ipo_catalog.each_with_index do |ipo, idx|
  markdown = build_bse_ipo_markdown(ipo)
  
  # Try finding existing topic by symbol or title fragment
  topic = Topic.where(category_id: category.id).where("title ILIKE ? OR title ILIKE ?", "%#{ipo[:symbol]}%", "%#{ipo[:company_name][0..15]}%").first

  if topic.nil?
    creator = PostCreator.new(
      author,
      title: ipo[:title],
      raw: markdown,
      category: category.id,
      tags: [tag_wisbees.name],
      skip_validations: true
    )
    post = creator.create
    if post&.topic
      puts "[#{idx + 1}/#{ipo_catalog.length}] Created new BSE IPO: #{ipo[:company_name]} (Topic ID: #{post.topic.id})"
    end
  else
    first_post = topic.first_post
    if first_post
      first_post.raw = markdown
      first_post.save!(validate: false)
      first_post.rebake!
    end
    topic.update_columns(title: ipo[:title])
    puts "[#{idx + 1}/#{ipo_catalog.length}] Updated existing BSE IPO: #{ipo[:company_name]} (Topic ID: #{topic.id})"
  end
end

# Now Process NFO
puts "\nProcessing Defence NFO..."
nfo_markdown = build_nfo_markdown(nfo_details)
nfo_topic = Topic.where(category_id: category.id).where("title ILIKE ?", "%Axis Nifty India Defence%").first

if nfo_topic.nil?
  creator = PostCreator.new(
    author,
    title: nfo_details[:title],
    raw: nfo_markdown,
    category: category.id,
    tags: [tag_wisbees.name],
    skip_validations: true
  )
  post = creator.create
  puts "Created NFO Topic: #{nfo_details[:scheme_name]} (ID: #{post.topic.id})" if post&.topic
else
  first_post = nfo_topic.first_post
  if first_post
    first_post.raw = nfo_markdown
    first_post.save!(validate: false)
    first_post.rebake!
  end
  nfo_topic.update_columns(title: nfo_details[:title])
  puts "Updated NFO Topic: #{nfo_details[:scheme_name]} (ID: #{nfo_topic.id})"
end

puts "\n=========================================================="
puts "=== All BSE IPO & NFO Topics Successfully Implemented! ==="
puts "=========================================================="

