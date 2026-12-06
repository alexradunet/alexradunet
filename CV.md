# Alex Radu — Curriculum Vitae

**Agentic AI Engineer**

Senior software engineer (.NET · TypeScript)

I build with AI agents, and I build the tools that run them. Ten years of range, on purpose: payments, platforms, industrial systems — adopting AI early at every company, from my last year at Siemens through Waters to Medius, where most of my recent production work was designed, directed, and reviewed agent-first. I own every line the agents ship. I pick up any stack in weeks because the idioms are the easy part — the engineering judgment is what transfers.

**Core strengths:** agentic engineering workflows · AI-assisted delivery · enterprise .NET/TypeScript platforms · developer experience · production reliability · technical leadership

**Location:** Brașov, Romania · Open to remote work, employment or B2B contracting
**Web:** [alexradu.net](https://alexradu.net)
**GitHub:** [@alexradunet](https://github.com/alexradunet)
**LinkedIn:** [in/alexradunet](https://www.linkedin.com/in/alexradunet/)

---

## Experience

### Senior Software Engineer · Medius — Developer Experience & Platform Stability
**Apr 2026 — Dec 2026** · Remote

Developer tooling, build quality, test stability, performance, and observability for the core invoice-processing platform: a large .NET monorepo with a legacy web front end. Delivered agent-first, with adversarial review before every pull request.

- Built the standard local-development CLI for the monorepo, designed with AI agents as first-class users: guided onboarding with automatic fixes, one database per Git worktree for parallel work, and a JSON mode that agents drive end to end — plus the agent skills and repo guidance to go with it.
- Cut .NET 10 build warnings from 2,220 to 784 (604 of them NuGet vulnerability warnings) and enforced a zero-warning CI gate.
- Led the initiative against flaky Selenium UI tests: deterministic waits, retries with backoff and jitter, and a flakiness benchmark to measure the results.
- Hardened production: removed N+1 queries in NHibernate and EF Core with SQL-count tests in CI, fixed ~1.24 GB memory growth in background jobs, added Application Insights alerts and Grafana dashboards, and shipped the hotfix for a release-blocking login incident.
- Built an AI pull-request review that flags risky queries against the largest production tables.

*Stack: C#/.NET 10, TypeScript, PowerShell, Selenium, Azure, Application Insights, Grafana, AI agents (Copilot, Claude Code)*

### Senior Software Engineer · Medius (Expensya) — Payments / CFO Team
**Sep 2023 — Apr 2026** · Remote

Core payment features for a CFO spend platform during a strategic expansion that tripled processing volumes.

- Architected a provider-agnostic payment layer over Adyen and Swan: adding a provider takes days rather than weeks.
- Built the Adyen integration end to end: card issuing, webhooks, multi-currency support, MT940 export automation.
- Led the AngularJS → React migration of the card platform: feature-flagged rollout, 80%+ test coverage, zero disruption to delivery — and used it to onboard the team to React.
- Scrum Master for 9 months alongside full development; mentored three junior engineers.
- Authored the specs and spike documents that became team reference standards.

*Stack: C#/.NET, TypeScript/React, Flutter, Playwright, Adyen, Swan*

### Senior Software Engineer · Waters Corporation
**Mar 2022 — Aug 2023** · Brașov, Romania (Hybrid)

Enterprise data management tools for scientific instruments.

- Made a data migration tool 25% faster through architectural refactoring.
- Led the .NET Core 3.1 → .NET 6 LTS modernization across multiple projects.
- Localized Identity Server pages for 15+ languages; established the team's REST API standards and BDD test suites.

*Stack: C#/.NET 6, SQL Server, WiX, XUnit, SpecFlow*

### Software Engineer → Technical Lead · Siemens
**Apr 2018 — Feb 2022** · Brașov, Romania

Industrial IoT, logistics, and security software; progressed from individual contributor to Technical Lead.

- Led a team of 4 building .NET hardware-device simulators — cut hardware-testing dependency by 70%.
- Built an Android logistics app (Xamarin.Forms, MapBox) and an OPC UA client for real-time fuel monitoring.
- Built enterprise data migration tooling (Java/Spring Boot) and a full-stack security-scanning prototype (Angular, NestJS).
- Mentored interns in C#/.NET and Blazor; brought early AI tooling into the team's workflow in my last year.

*Stack: C#/.NET, Java, Angular, NestJS, OPC UA, Xamarin*

### Software Engineer · FuelPlus Group
**Jan 2016 — May 2018** · Brașov, Romania

First role: full-stack developer on a hosted SaaS fuel-management platform in a 6-person Scrum team.

- Built transaction processing, batch invoicing, and workflow automation in Java + Spring.
- Built reporting dashboards and the REST APIs for mobile integration.

*Stack: Java, Spring, JavaScript, MySQL*

---

## Education

**Master's Degree · Advanced IT Systems** — Universitatea Transilvania din Brașov, 2018–2020
*Dissertation: location-based markerless AR mobile app with geolocation integration.*

**Bachelor's Degree · Information Technology** — Universitatea Transilvania din Brașov, 2014–2018
*Final project: Android social app with geolocation-based features. Volunteered at BEST Brașov.*

---

## Certifications

- **Microsoft 70-483: Programming in C#** · Issued October 2020

---

## Open Source

I keep up to speed with new technologies by building with them. Most of my projects are conclusions from that learning, adapted to what I need and want — agentic workflows, local-first AI, self-hosted infrastructure, creative apps. Everything is at [github.com/alexradunet](https://github.com/alexradunet).

---

*This CV is the canonical source. Always available at [github.com/alexradunet/alexradunet/blob/main/CV.md](https://github.com/alexradunet/alexradunet/blob/main/CV.md).*
