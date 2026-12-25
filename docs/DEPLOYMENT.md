# AI DealRadar deployment and monetization queue

## Deployment
- Version: 0.2.0
- Public site: https://ai-dealradar.omiora.workers.dev/
- Health: https://ai-dealradar.omiora.workers.dev/health
- Worker: ai-dealradar, D1 binding: DB (ai-dealradar-db)
- Maintenance cron: 0 1 * * * (06:30 IST daily). It audits at most 12 allowlisted URLs via HEAD with bounded timeouts, flags redirects and errors for manual review, and records runs. First cloud execution pending on deployment day.
- AI generation disabled; no paid services requested. Free-plan quotas apply across the account. Do not upgrade or activate paid services without owner approval.
- No affiliate links approved at launch. Public product links are ordinary provider URLs; only an explicitly approved HTTPS referral link gets affiliate disclosure.
- Tests: Node 24+ with built-in SQLite: node tests/worker.test.mjs. Tests exercise the Worker with in-memory D1-shaped bindings, not the Cloudflare runtime; live homepage/search/category/health were also verified.

## Affiliate opportunity queue (researched 2026-12-25)
These are application links, NOT tracking links. Program terms, geographic eligibility, compensation, and withdrawal requirements must be verified at signup. No applications submitted.

| Product | Official application | Advertised terms | Fit |
| --- | --- | --- | --- |
| QuillBot | https://quillbot.com/affiliates | Advertises up to 20% commission; free signup and approval required | Students and writing |
| Grammarly | https://www.grammarly.com/affiliates | Commission for eligible referrals; program terms apply | English learners and students |
| ElevenLabs | https://elevenlabs.io/affiliates | Up to 22% for qualifying subscriptions over 12 months | Narration and educational creators |
| Descript | https://www.descript.com/affiliate | Advertises $25 per referred new subscriber; approval and payout terms apply | Video and audio creators |

## Next steps
1. Owner completes affiliate applications, authenticates, reviews program terms and payout eligibility. No paid memberships needed for site deployment.
2. Insert only the owner's approved referral URL in affiliate_links, with the correct product ID and status 'approved'. Never use application URLs as affiliate links.
3. Create genuinely useful articles based on first-party evidence; add no fabricated rankings, reviews, prices, or discounts.
4. Implement privacy-aware aggregate click and conversion reporting, a secure admin interface, and draft generation within verified free limits. Keep publication gated for accuracy and program compliance.
