//
//  CardCatalog.swift
//  Uno_Feature
//
//  Created by Shaun Sheffey on 6/10/26.
//

import Foundation

// Global database compiled straight from the application video stream configuration
let globalCardCatalog: [CreditCard] = [
    // MARK: - American Express
    CreditCard(name: "American Express Platinum Card (Personal)", issuer: "American Express", imageName: "amex_plat_p", rewardsSummary: "5X points on direct flights; 1X on other purchases"),
    CreditCard(name: "Amex Blue Business Plus", issuer: "American Express", imageName: "amex_blue_biz", rewardsSummary: "2X points on everyday business purchases up to $50k/year"),
    CreditCard(name: "Amex Gold (Personal)", issuer: "American Express", imageName: "amex_gold_p", rewardsSummary: "4X points at Restaurants & US Supermarkets; 1X elsewhere"),
    CreditCard(name: "Amex Gold Card (Business)", issuer: "American Express", imageName: "amex_gold_biz", rewardsSummary: "4X points on top 2 select business categories each billing cycle"),
    CreditCard(name: "Amex Platinum Card (Business)", issuer: "American Express", imageName: "amex_plat_biz", rewardsSummary: "5X points on flights and prepaid hotels on AmexTravel.com"),
    CreditCard(name: "Blue Cash Everyday", issuer: "American Express", imageName: "amex_bce", rewardsSummary: "3% Cash Back on US Supermarkets, Online Retail, & Gas"),
    CreditCard(name: "Blue Cash Preferred Card", issuer: "American Express", imageName: "amex_bcp", rewardsSummary: "6% Cash Back on US Supermarkets & Streaming Services"),
    CreditCard(name: "Coinbase One", issuer: "American Express", imageName: "coinbase_one", rewardsSummary: "Crypto back rewards on all standard retail spend categories"),
    CreditCard(name: "Delta SkyMiles Gold", issuer: "American Express", imageName: "delta_gold", rewardsSummary: "2X miles on Delta flights, Restaurants, and US Supermarkets"),
    CreditCard(name: "Delta SkyMiles Platinum", issuer: "American Express", imageName: "delta_plat", rewardsSummary: "3X miles on Delta flights and purchases made directly with hotels"),
    CreditCard(name: "Delta SkyMiles Reserve", issuer: "American Express", imageName: "delta_reserve", rewardsSummary: "3X miles on Delta purchases; complimentary Sky Club access"),
    CreditCard(name: "Hilton Honors American Express Aspire Card", issuer: "American Express", imageName: "hilton_aspire", rewardsSummary: "14X points on Hilton hotels; 7X on flights and dining"),
    CreditCard(name: "Hilton Honors American Express Surpass Card", issuer: "American Express", imageName: "hilton_surpass", rewardsSummary: "12X points on Hilton hotels; 6X on restaurants, supermarkets & gas"),
    CreditCard(name: "Marriott Bonvoy Brilliant", issuer: "American Express", imageName: "marriott_brilliant", rewardsSummary: "6X points on Marriott properties; 3X on dining and flights"),
    
    // MARK: - Bank of America
    CreditCard(name: "Alaska Airlines Visa Signature", issuer: "Bank of America", imageName: "alaska_visa", rewardsSummary: "3X miles on Alaska Airlines; Companion Fare tiering included"),
    CreditCard(name: "Bank of America Customized Cash Rewards", issuer: "Bank of America", imageName: "boa_custom_cash", rewardsSummary: "3% in chosen category; 2% grocery/wholesale; 1% base"),
    CreditCard(name: "Bank of America Premium Rewards", issuer: "Bank of America", imageName: "boa_premium", rewardsSummary: "2X points on travel and dining; 1.5X points on all other purchases"),
    CreditCard(name: "Bank of America Travel Rewards", issuer: "Bank of America", imageName: "boa_travel", rewardsSummary: "1.5X points on all purchases; no foreign transaction fees"),
    CreditCard(name: "Bank of America Unlimited Cash Rewards", issuer: "Bank of America", imageName: "boa_unlimited", rewardsSummary: "Unlimited 1.5% cash back on all purchases with no categories"),
    
    // MARK: - Barclays
    CreditCard(name: "JetBlue Plus", issuer: "Barclays", imageName: "jetblue_plus", rewardsSummary: "6X points on JetBlue; 2X points at restaurants & grocery stores"),
    
    // MARK: - Bilt
    CreditCard(name: "Blue Card", issuer: "Bilt", imageName: "bilt_blue", rewardsSummary: "1X points on rent payments fee-free; 3X on dining; 2X on travel"),
    CreditCard(name: "Obsidian Card", issuer: "Bilt", imageName: "bilt_obsidian", rewardsSummary: "Premium status tiering paired with proprietary statement credit multipliers"),
    
    // MARK: - Citibank (Listed as Citi in-app)
    CreditCard(name: "Palladium Card", issuer: "Citi", imageName: "citi_palladium", rewardsSummary: "Premium concierge mapping and targeted travel multiplier structures"),
    
    // MARK: - Capital One
    CreditCard(name: "Capital One Venture", issuer: "Capital One", imageName: "capone_venture", rewardsSummary: "2X miles on every purchase; 5X miles on hotels and rental cars"),
    CreditCard(name: "Capital One Venture Rewards", issuer: "Capital One", imageName: "capone_venture_rew", rewardsSummary: "2X miles on all everyday categories with flexible point transfer options"),
    CreditCard(name: "Capital One Venture X Rewards Credit Card", issuer: "Capital One", imageName: "capone_venture_x", rewardsSummary: "2X miles base; 10X on hotels/rentals via portal; $300 travel credit"),
    CreditCard(name: "Quicksilver Rewards", issuer: "Capital One", imageName: "capone_quicksilver", rewardsSummary: "1.5% cash back on every purchase; flat-rate earnings structure"),
    CreditCard(name: "Quicksilver Secured Rewards", issuer: "Capital One", imageName: "capone_quick_secured", rewardsSummary: "1.5% cash back on all standard retail spend with deposit backing"),
    CreditCard(name: "QuicksilverOne Cash Rewards", issuer: "Capital One", imageName: "capone_quicksilverone", rewardsSummary: "1.5% flat cash back designed for builders with credit tracking tools"),
    CreditCard(name: "Savor Cash Rewards", issuer: "Capital One", imageName: "capone_savor_cash", rewardsSummary: "4% cash back on dining, entertainment, & streaming; 3% at grocery stores"),
    CreditCard(name: "Savor Rewards", issuer: "Capital One", imageName: "capone_savor_rew", rewardsSummary: "Premium dining rewards profile featuring 4% multipliers"),
    CreditCard(name: "SavorOne Rewards", issuer: "Capital One", imageName: "capone_savorone", rewardsSummary: "3% cash back on dining, entertainment, streaming, and grocery items"),
    CreditCard(name: "Spark Cash Plus", issuer: "Capital One", imageName: "capone_spark_plus", rewardsSummary: "Unlimited 2% cash back for business owners with zero preset spend limit"),
    CreditCard(name: "Spark Cash for Business", issuer: "Capital One", imageName: "capone_spark_biz", rewardsSummary: "2% flat-rate cash back targeted across commercial expense codes"),
    CreditCard(name: "Venture X Business", issuer: "Capital One", imageName: "capone_venturex_biz", rewardsSummary: "2X miles baseline; 10X on hotels; 5X on flights through portal"),
    CreditCard(name: "VentureOne", issuer: "Capital One", imageName: "capone_ventureone", rewardsSummary: "1.25X miles on all transactions; no annual fee travel rewards options"),
    
    // MARK: - Chase
    CreditCard(name: "Aeroplan Credit Card", issuer: "Chase", imageName: "chase_aeroplan", rewardsSummary: "3X points on Air Canada, dining, and grocery stores; point flight steps"),
    CreditCard(name: "Amazon Prime Visa", issuer: "Chase", imageName: "chase_amazon_prime", rewardsSummary: "5% back on Amazon.com and Whole Foods Market with prime registration"),
    CreditCard(name: "Chase Freedom Flex", issuer: "Chase", imageName: "chase_freedom_flex", rewardsSummary: "5% cash back on quarterly rotating merchant category codes; 3% dining"),
    CreditCard(name: "Chase Sapphire Reserve", issuer: "Chase", imageName: "chase_sapphire_reserve", rewardsSummary: "3X travel & dining points; $300 annual statement credits; priority pass"),
    CreditCard(name: "Freedom Unlimited", issuer: "Chase", imageName: "chase_freedom_unlimited", rewardsSummary: "1.5% flat cash back on base purchases; 3% on dining & drugstores"),
    CreditCard(name: "IHG Rewards Club Premier", issuer: "Chase", imageName: "chase_ihg_premier", rewardsSummary: "Up to 26X points at IHG hotels; 5X on dining, gas, and travel bookings"),
    CreditCard(name: "Ink Business Cash", issuer: "Chase", imageName: "chase_ink_cash", rewardsSummary: "5% cash back on office supplies and utilities; 2% on gas & dining"),
    CreditCard(name: "Ink Business Preferred", issuer: "Chase", imageName: "chase_ink_preferred", rewardsSummary: "3X points on travel, shipping, internet, cable, and phone services"),
    CreditCard(name: "Ink Business Unlimited", issuer: "Chase", imageName: "chase_ink_unlimited", rewardsSummary: "Unlimited 1.5% cash back on all commercial business expenditures"),
    CreditCard(name: "Ink Business Unlimited (Secondary Entry)", issuer: "Chase", imageName: "chase_ink_unlimited_2", rewardsSummary: "Flat-rate cash back utility for secondary fleet routing setups"),
    CreditCard(name: "Marriott Bonvoy Bold Credit Card", issuer: "Chase", imageName: "chase_bonvoy_bold", rewardsSummary: "3X points at Marriott properties; 2X on generalized travel options"),
    CreditCard(name: "Marriott Bonvoy Boundless", issuer: "Chase", imageName: "chase_bonvoy_boundless", rewardsSummary: "6X points at participating Marriott properties; 3X on global dining"),
    CreditCard(name: "Sapphire Preferred", issuer: "Chase", imageName: "chase_sapphire_preferred", rewardsSummary: "2X travel; 3X dining/streaming/online grocery; 10% annual point bonuses"),
    CreditCard(name: "Sapphire Reserve for Business", issuer: "Chase", imageName: "chase_sapphire_biz", rewardsSummary: "Ultimate Rewards infrastructure for premium corporate spend optimization"),
    CreditCard(name: "Slate Edge", issuer: "Chase", imageName: "chase_slate_edge", rewardsSummary: "0% intro APR windows paired with step-down structural interest adjustments"),
    CreditCard(name: "Southwest Rapid Rewards Plus", issuer: "Chase", imageName: "chase_southwest_plus", rewardsSummary: "2X points on Southwest purchases, rapid rewards utilities, and local transit"),
    CreditCard(name: "Southwest Rapid Rewards Priority Credit Card", issuer: "Chase", imageName: "chase_southwest_priority", rewardsSummary: "3X points on Southwest; annual travel credits; tier qualifying points"),
    CreditCard(name: "United Club Card", issuer: "Chase", imageName: "chase_united_club", rewardsSummary: "4X miles on United; full United Club lounge membership access privileges"),
    CreditCard(name: "United Explorer", issuer: "Chase", imageName: "chase_united_explorer", rewardsSummary: "2X miles on United, dining, and hotel bookings; free checked bag tier"),
    CreditCard(name: "United Gateway Card", issuer: "Chase", imageName: "chase_united_gateway", rewardsSummary: "2X miles on United purchases, gas stations, and local transit options"),
    CreditCard(name: "United Quest Card", issuer: "Chase", imageName: "chase_united_quest", rewardsSummary: "3X miles on United; 2X on travel, dining, and streaming frameworks"),
    CreditCard(name: "World of Hyatt Credit Card", issuer: "Chase", imageName: "chase_hyatt", rewardsSummary: "4X points at Hyatt; 2X on restaurants, flights, and gym memberships"),
    
    // MARK: - Citi (Continued)
    CreditCard(name: "AAdvantage Executive World Elite Mastercard", issuer: "Citi", imageName: "citi_aa_exec", rewardsSummary: "4X miles on American Airlines; Admirals Club membership inclusions"),
    CreditCard(name: "AAdvantage Platinum Select World Elite Mastercard", issuer: "Citi", imageName: "citi_aa_plat", rewardsSummary: "2X miles on AA flights, restaurants, and gas stations"),
    CreditCard(name: "American Airlines AAdvantage MileUp Card", issuer: "Citi", imageName: "citi_aa_mileup", rewardsSummary: "2X miles on American Airlines purchases and grocery stores"),
    CreditCard(name: "Citi Custom Cash", issuer: "Citi", imageName: "citi_custom_cash", rewardsSummary: "5% cash back in top spending category up to $500 monthly index limits"),
    CreditCard(name: "Citi Diamond Preferred", issuer: "Citi", imageName: "citi_diamond_pref", rewardsSummary: "Extended balance transfer windows with customized card tier access"),
    CreditCard(name: "Citi Double Cash", issuer: "Citi", imageName: "citi_double_cash", rewardsSummary: "2% cash back flat rate: 1% when you buy plus 1% as you pay off"),
    CreditCard(name: "Citi Strata Card", issuer: "Citi", imageName: "citi_strata", rewardsSummary: "Flexible ThankYou point acceleration on mid-tier daily expenses"),
    CreditCard(name: "Citi Strata Premier", issuer: "Citi", imageName: "citi_strata_premier", rewardsSummary: "3X ThankYou points on restaurants, supermarkets, gas stations, and flights"),
    CreditCard(name: "Costco Anywhere Visa", issuer: "Citi", imageName: "citi_costco", rewardsSummary: "4% on gas/EV; 3% on restaurants & travel; 2% on Costco items"),
    CreditCard(name: "Costco Anywhere Visa Business", issuer: "Citi", imageName: "citi_costco_biz", rewardsSummary: "4% commercial gas tiers; 3% travel; 2% on standard wholesale warehouse volume"),
    
    // MARK: - Clipper
    CreditCard(name: "Clipper Card", issuer: "Clipper", imageName: "clipper", rewardsSummary: "Regional transit value matching across Northern California transit systems"),
    
    // MARK: - Discover
    CreditCard(name: "Discover it Cash Back", issuer: "Discover", imageName: "discover_cash_back", rewardsSummary: "5% cash back on quarterly rotating merchant category codes upon activation"),
    CreditCard(name: "Discover it Miles", issuer: "Discover", imageName: "discover_miles", rewardsSummary: "1.5X miles matching engine options on all operational credit spend categories"),
    
    // MARK: - Gemini
    CreditCard(name: "Gemini Card", issuer: "Gemini", imageName: "gemini_crypto", rewardsSummary: "Up to 3% crypto rewards back options clearing instantly into asset values"),
    
    // MARK: - Goldman Sachs
    CreditCard(name: "Apple Card", issuer: "Goldman Sachs", imageName: "apple_card", rewardsSummary: "3% Daily Cash back on Apple/select merchants; 2% on Apple Pay purchases"),
    
    // MARK: - HSBC
    CreditCard(name: "HSBC Elite", issuer: "HSBC", imageName: "hsbc_elite", rewardsSummary: "Global travel privileges paired with high-tier point accruals"),
    CreditCard(name: "HSBC Premier Credit Card", issuer: "HSBC", imageName: "hsbc_premier", rewardsSummary: "1X relationship points matching across international expense classes"),
    
    // MARK: - Navy Federal
    CreditCard(name: "Navy Federal CashRewards", issuer: "Navy Federal", imageName: "navy_fed_cash", rewardsSummary: "Up to 1.75% cash back flat rate for credit union account holders"),
    
    // MARK: - Nu
    CreditCard(name: "Nu Credit Card", issuer: "Nu", imageName: "nubank", rewardsSummary: "Zero fee international flexibility options mapping through Mastercard ecosystems"),
    
    // MARK: - PNC Bank
    CreditCard(name: "PNC BusinessOptions Visa", issuer: "PNC", imageName: "pnc_biz_options", rewardsSummary: "Custom commercial cash rebates or point generation programs"),
    CreditCard(name: "PNC Cash Rewards Visa", issuer: "PNC", imageName: "pnc_cash_rewards", rewardsSummary: "4% gas; 3% dining; 2% grocery; 1% base up to yearly limits"),
    CreditCard(name: "PNC Points Visa", issuer: "PNC", imageName: "pnc_points", rewardsSummary: "4X points base per dollar with regional banking multi-tier bonuses"),
    
    // MARK: - Petal
    CreditCard(name: "Petal 2", issuer: "Petal", imageName: "petal_2", rewardsSummary: "Up to 1.5% cash back structural tiering following consistent basic payments"),
    
    // MARK: - Ramp
    CreditCard(name: "Corporate Card", issuer: "Ramp", imageName: "ramp_corp", rewardsSummary: "1.5% cash back everywhere; advanced expense controls and visibility"),
    
    // MARK: - Redwood Credit Union
    CreditCard(name: "Visa Platinum", issuer: "Redwood Credit Union", imageName: "rcu_plat", rewardsSummary: "Fixed interest profiles for local community checking members"),
    CreditCard(name: "Visa Signature", issuer: "Redwood Credit Union", imageName: "rcu_signature", rewardsSummary: "Enhanced lifestyle security structures matched to baseline credit points"),
    
    // MARK: - Robinhood
    CreditCard(name: "Gold Card", issuer: "Robinhood", imageName: "robinhood_gold", rewardsSummary: "Flat 3% cash back everywhere applied cleanly to brokerage investments"),
    
    // MARK: - SoFi
    CreditCard(name: "SoFi Credit Card", issuer: "SoFi", imageName: "sofi_card", rewardsSummary: "2% unlimited cashback applied directly towards financial account loans or investments"),
    
    // MARK: - Synchrony Bank
    CreditCard(name: "PayPal Cashback Mastercard", issuer: "Synchrony", imageName: "paypal_cashback", rewardsSummary: "3% back on PayPal wallet transactions; 2% on general retail purchases"),
    CreditCard(name: "Venmo Credit Card", issuer: "Synchrony", imageName: "venmo_card", rewardsSummary: "3% back on top spending category; 2% on second; 1% on other things"),
    
    // MARK: - TD Bank
    CreditCard(name: "Target Circle Card", issuer: "TD Bank", imageName: "target_circle", rewardsSummary: "5% discount at Target stores and online; free standard shipping options"),
    
    // MARK: - U.S. Bank
    CreditCard(name: "U.S. Bank Altitude Go Visa Signature Card", issuer: "U.S. Bank", imageName: "usbank_altitude_go", rewardsSummary: "4X points on dining and food deliveries; 2X on grocery and streaming"),
    CreditCard(name: "U.S. Bank Shield Visa", issuer: "U.S. Bank", imageName: "usbank_shield", rewardsSummary: "Fixed structure card safety metrics for regional credit security"),
    CreditCard(name: "U.S. Bank Shopper Cash Rewards Visa Signature Card", issuer: "U.S. Bank", imageName: "usbank_shopper_cash", rewardsSummary: "6% back on two chosen retailers; 3% on one choice daily category"),
    CreditCard(name: "US Bank Altitude Reserve", issuer: "U.S. Bank", imageName: "usbank_altitude_res", rewardsSummary: "3X points on mobile wallets and travel; $325 annual food credits"),
    CreditCard(name: "US Bank Cash+ Visa Signature Card", issuer: "U.S. Bank", imageName: "usbank_cash_plus", rewardsSummary: "5% back on two chosen categories; 2% on everyday essentials choices"),
    
    // MARK: - Wells Fargo
    CreditCard(name: "Wells Fargo Active Cash", issuer: "Wells Fargo", imageName: "wf_active_cash", rewardsSummary: "Unlimited 2% cash back flat on purchases; cell phone insurance"),
    CreditCard(name: "Wells Fargo Autograph", issuer: "Wells Fargo", imageName: "wf_autograph", rewardsSummary: "Unlimited 3X points on dining, travel, gas, transit, and streaming services"),
    CreditCard(name: "Wells Fargo Autograph Journey Card", issuer: "Wells Fargo", imageName: "wf_autograph_journey", rewardsSummary: "5X points on hotels; 4X on airlines; 3% on travel, dining, and transit")
]
