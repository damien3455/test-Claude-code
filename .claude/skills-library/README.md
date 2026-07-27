# Skill library — 71 skills, inactive by default

Installed from the `PACK71skillsdossiers` pack. Nothing in this folder is
loaded or auto-triggered by Claude Code: skills only activate from
`.claude/skills/`. This keeps 71 overlapping descriptions out of the
trigger pool while keeping every skill versioned in git.

## Activating one

```bash
./.claude/skills-library/activate.sh cold-email        # copy into .claude/skills/
./.claude/skills-library/activate.sh --list            # show what is active
./.claude/skills-library/activate.sh --off cold-email  # deactivate
```

The pack's own advice: keep 5-6 active at a time. Past that, automatic
triggering gets unreliable because the descriptions start to look alike.

Original pack notes (French): `LISEZ-MOI.md`.

## ui-ux — 7 skills

| Skill | What it does |
|---|---|
| `banner-design` | Design banners for social media, ads, website heroes, creative assets, and print. |
| `brand` | Brand voice, visual identity, messaging frameworks, asset management, brand consistency. |
| `design` | Comprehensive design skill: brand identity, design tokens, UI styling, logo generation (55 styles, Gemini AI), corporate identity program (50 deliverabl... |
| `design-system` | Token architecture, component specifications, and slide generation. |
| `slides` | Create strategic HTML presentations with Chart.js, design tokens, responsive layouts, copywriting formulas, and contextual slide strategies. |
| `ui-styling` | Create beautiful, accessible user interfaces with shadcn/ui components (built on Radix UI + Tailwind), Tailwind CSS utility-first styling, and canvas-ba... |
| `ui-ux-pro-max` | UI/UX design intelligence for web and mobile. |

## marketing — 48 skills

| Skill | What it does |
|---|---|
| `ab-testing` | When the user wants to plan, design, or implement an A/B test or experiment, or build a growth experimentation program. |
| `ad-creative` | When the user wants to generate, iterate, or scale ad creative — headlines, descriptions, primary text, or full ad variations — for any paid advertising... |
| `ads` | When the user wants help with paid advertising campaigns on Google Ads, Meta (Facebook/Instagram), LinkedIn, Twitter/X, or other ad platforms. |
| `ai-seo` | When the user wants to optimize content for AI search engines, get cited by LLMs, or appear in AI-generated answers. |
| `analytics` | When the user wants to set up, improve, or audit analytics tracking and measurement. |
| `aso` | When the user wants to audit or optimize an App Store or Google Play listing. |
| `churn-prevention` | When the user wants to reduce churn, build cancellation flows, set up save offers, recover failed payments, or implement retention strategies. |
| `co-marketing` | When the user wants to find co-marketing partners, plan joint campaigns, or brainstorm partnership opportunities. |
| `cold-email` | Write B2B cold emails and follow-up sequences that get replies. |
| `community-marketing` | Build and leverage online communities to drive product growth and brand loyalty. |
| `competitor-profiling` | When the user wants to research, profile, or analyze competitors from their URLs. |
| `competitors` | When the user wants to create competitor comparison or alternative pages for SEO and sales enablement. |
| `content-strategy` | When the user wants to plan a content strategy, decide what content to create, or figure out what topics to cover. |
| `copy-editing` | When the user wants to edit, review, or improve existing marketing copy, or refresh outdated content. |
| `copywriting` | When the user wants to write, rewrite, or improve marketing copy for any page — including homepage, landing pages, pricing pages, feature pages, about p... |
| `cro` | When the user wants to optimize, improve, or increase conversions on any marketing page or form — including homepage, landing pages, pricing pages, feat... |
| `customer-research` | When the user wants to conduct, analyze, or synthesize customer research. |
| `directory-submissions` | When the user wants to submit their product to startup, SaaS, AI, agent, MCP, no-code, or review directories for backlinks, domain rating, and discovery. |
| `emails` | When the user wants to create or optimize an email sequence, drip campaign, automated email flow, or lifecycle email program. |
| `free-tools` | When the user wants to plan, evaluate, or build a free tool for marketing purposes — lead generation, SEO value, or brand awareness. |
| `image` | When the user wants to create, generate, edit, or optimize images for marketing — blog heroes, social graphics, product mockups, profile banners, listin... |
| `influencer-marketing` | When the user wants to run influencer, creator, or ambassador partnerships to promote their product — finding and vetting partners, structuring deals, b... |
| `launch` | When the user wants to plan a product launch, feature announcement, or release strategy. |
| `lead-magnets` | When the user wants to create, plan, or optimize a lead magnet for email capture or lead generation. |
| `marketing-council` | When the user wants multiple expert perspectives on a marketing question — a simulated board of advisors staffed by legendary marketers (Seth Godin, Dav... |
| `marketing-ideas` | When the user needs marketing ideas, inspiration, or strategies for their SaaS or software product. |
| `marketing-loops` | When the user wants to set up a recurring, self-running marketing workflow — a repeatable loop an AI agent runs on a cadence (weekly, daily, on a trigge... |
| `marketing-plan` | When the user needs a comprehensive marketing plan for a client, a company they advise, or their own product. |
| `marketing-psychology` | When the user wants to apply psychological principles, mental models, or behavioral science to marketing. |
| `offers` | When the user wants to design, construct, or improve an offer — the thing they actually sell — including value framing, bonus stacking, guarantee design... |
| `onboarding` | When the user wants to optimize post-signup onboarding, user activation, first-run experience, or time-to-value. |
| `paywalls` | When the user wants to create or optimize in-app paywalls, upgrade screens, upsell modals, or feature gates. |
| `popups` | When the user wants to create or optimize popups, modals, overlays, slide-ins, or banners for conversion purposes. |
| `pricing` | When the user wants help with pricing decisions, packaging, or monetization strategy. |
| `product-marketing` | When the user wants to create or update their product marketing context document. |
| `programmatic-seo` | When the user wants to create SEO-driven pages at scale using templates and data. |
| `prospecting` | When the user wants to find, qualify, and build a list of prospects to reach out to — across B2B SaaS, general B2B, or local small businesses. |
| `public-relations` | When the user wants help with public relations, earned media, press coverage, journalist outreach, or media strategy (not pull requests). |
| `referrals` | When the user wants to create, optimize, or analyze a referral program, affiliate program, or word-of-mouth strategy. |
| `revops` | When the user wants help with revenue operations, lead lifecycle management, or marketing-to-sales handoff processes. |
| `sales-enablement` | When the user wants to create sales collateral, pitch decks, one-pagers, objection handling docs, or demo scripts. |
| `schema` | When the user wants to add, fix, or optimize schema markup and structured data on their site. |
| `seo-audit` | When the user wants to audit, review, or diagnose SEO issues on their site. |
| `signup` | When the user wants to optimize signup, registration, account creation, or trial activation flows. |
| `site-architecture` | When the user wants to plan, map, or restructure their website's page hierarchy, navigation, URL structure, or internal linking. |
| `sms` | When the user wants to plan, build, or optimize SMS or MMS marketing — including welcome flows, abandoned cart texts, post-purchase, win-back, promotion... |
| `social` | When the user wants help creating, scheduling, or optimizing social media content for LinkedIn, Twitter/X, Instagram, TikTok, Facebook, or other platfor... |
| `video` | When the user wants to create, generate, or produce video content using AI tools or programmatic frameworks. |

## utilitaires — 16 skills

| Skill | What it does |
|---|---|
| `changelog-generator` | Automatically creates user-facing changelogs from git commits by analyzing commit history, categorizing changes, and transforming technical commits into... |
| `claude-api` | \|- Reference for the Claude API / Anthropic SDK — model ids, pricing, params, streaming, tool use, MCP, agents, caching, token counting, model migration. |
| `competitive-ads-extractor` | Extracts and analyzes competitors' ads from ad libraries (Facebook, LinkedIn, etc.) to understand what messaging, problems, and creative approaches are... |
| `content-research-writer` | Assists in writing high-quality content by conducting research, adding citations, improving hooks, iterating on outlines, and providing real-time feedba... |
| `developer-growth-analysis` | Analyzes your recent Claude Code chat history to identify coding patterns, development gaps, and areas for improvement, curates relevant learning resour... |
| `domain-name-brainstormer` | Generates creative domain name ideas for your project and checks availability across multiple TLDs (.com, .io, .dev, .ai, etc.). |
| `file-organizer` | Intelligently organizes your files and folders across your computer by understanding context, finding duplicates, suggesting better structures, and auto... |
| `image-enhancer` | Improves the quality of images, especially screenshots, by enhancing resolution, sharpness, and clarity. |
| `invoice-organizer` | Automatically organizes invoices and receipts for tax preparation by reading messy files, extracting key information, renaming them consistently, and so... |
| `lead-research-assistant` | Identifies high-quality leads for your product or service by analyzing your business, searching for target companies, and providing actionable contact s... |
| `meeting-insights-analyzer` | Analyzes meeting transcripts and recordings to uncover behavioral patterns, communication insights, and actionable feedback. |
| `raffle-winner-picker` | Picks random winners from lists, spreadsheets, or Google Sheets for giveaways, raffles, and contests. |
| `tailored-resume-generator` | Analyzes job descriptions and generates tailored resumes that highlight relevant experience, skills, and achievements to maximize interview chances |
| `twitter-algorithm-optimizer` | Analyze and optimize tweets for maximum reach using Twitter's open-source algorithm insights. |
| `video-downloader` | Download YouTube videos with customizable quality and format options. |
| `webapp-testing` | Toolkit for interacting with and testing local web applications using Playwright. |
