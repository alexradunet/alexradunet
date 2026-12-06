# Alex Radu — Curriculum Vitae

**Agentic AI Engineer**

Senior software engineer (.NET · TypeScript)

I build with AI agents, and I build the tools that run them. Ten years of range: payments, platforms, industrial systems. Most of my recent production work was designed, directed, and reviewed agent-first. I pick up any stack in weeks: the idioms are the easy part, the engineering judgment is what transfers.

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

- Built the monorepo's local-development CLI, designed with AI agents as first-class users: guided onboarding with automatic fixes, one database per Git worktree, and a JSON mode that agents drive end to end.
- Reduced .NET 10 build warnings from 2,220 to 784 and added a zero-warning CI gate.
- Made the flaky Selenium UI tests reliable: deterministic waits, retries with backoff and jitter, and a flakiness benchmark.
- Production reliability: removed N+1 queries in NHibernate and EF Core with SQL-count tests in CI, fixed a memory leak in background jobs, added Application Insights alerts and Grafana dashboards, and shipped a hotfix for a release-blocking login incident.
- Built an AI pull-request review that flags risky queries against large production tables.

*Stack: C#/.NET 10, TypeScript, PowerShell, Selenium, Azure, Application Insights, Grafana, AI agents (Copilot, Claude Code)*

### Senior Software Engineer · Medius (Expensya) — Payments / CFO Team
**Sep 2023 — Apr 2026** · Remote

Core payment features for a CFO spend platform during an expansion that tripled processing volumes.

- Built a payment layer over Adyen and Swan that keeps providers swappable: adding one takes days rather than weeks.
- Built the Adyen integration: card issuing, webhooks, multi-currency support, MT940 export.
- Migrated the card platform from AngularJS to React with a feature-flagged rollout.
- Scrum Master for 9 months alongside development; mentored three junior engineers.
- Wrote the team's specs and spike documents.

*Stack: C#/.NET, TypeScript/React, Flutter, Playwright, Adyen, Swan*

### Senior Software Engineer · Waters Corporation
**Mar 2022 — Aug 2023** · Brașov, Romania (Hybrid)

Enterprise data management tools for scientific instruments.

- Sped up a data migration tool through architectural refactoring.
- Modernized multiple projects from .NET Core 3.1 to .NET 6 LTS.
- Localized Identity Server pages for 15+ languages; set up the team's REST API standards and BDD test suites.

*Stack: C#/.NET 6, SQL Server, WiX, XUnit, SpecFlow*

### Software Engineer → Technical Lead · Siemens
**Apr 2018 — Feb 2022** · Brașov, Romania

Industrial IoT, logistics, and security software.

- Led a team of 4 building .NET hardware-device simulators, reducing hardware-testing dependency.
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
