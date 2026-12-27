# Alex Radu — Curriculum Vitae

**Full-stack and agentic engineer**

Senior software engineer (.NET · TypeScript)

I build with AI agents, and I build the tools that run them. Ten years of range: payments, platforms, industrial systems. Most of my recent production work was designed and directed agent-first.

**Core strengths:** agentic engineering workflows · AI-assisted delivery · enterprise .NET/TypeScript platforms · developer experience · production reliability · technical leadership

**Location:** Romania · Open to remote work, employment or B2B contracting
**Web:** [alexradu.net](https://alexradu.net)
**GitHub:** [@alexradunet](https://github.com/alexradunet)
**LinkedIn:** [in/alexradunet](https://www.linkedin.com/in/alexradunet/)

---

## Experience

### Senior Software Engineer · Medius — Developer Experience & Platform Stability
**Mar 2026 — Dec 2026** · Remote

Developer tooling, build quality, test stability, performance, and observability for a large .NET monorepo. Delivered agent-first, with manual review of every pull request.

- Built the monorepo's local-development CLI, designed with AI agents as first-class users: guided onboarding with automatic fixes, one database per Git worktree, and a JSON mode that agents drive end to end.
- Reduced .NET 10 build warnings from 2,220 to 784 and added a zero-warning CI gate.
- Led the effort to make flaky Selenium UI tests reliable: deterministic waits, retries with backoff and jitter, and a flakiness benchmark.
- Worked on production reliability: removed N+1 queries in NHibernate and EF Core with SQL-count tests in CI, fixed a memory leak in background jobs, added Application Insights alerts and Grafana dashboards, and shipped a hotfix for a release-blocking login incident.
- Built an AI review process for pull requests, which flags risky queries against large production tables, and introduced shared agent skills and guidelines.

*Stack: C#/.NET 10, ASP.NET Core, EF Core, NHibernate, SQL Server, Redis, TypeScript, PowerShell, Selenium, Azure, Application Insights, Grafana, AI agents (Copilot, Claude Code)*

### Senior Software Engineer · Expensya (now Medius) — Payments / CFO Team
**Sep 2023 — Mar 2026** · Remote

Core payment features for a CFO spend platform during an expansion that tripled processing volumes.

- Helped design and build a provider-agnostic payment layer, the team's main focus. It supports Adyen and Swan, and is made so that a new provider takes days to add, not weeks.
- Worked on the Adyen integration: card issuing, webhooks, multi-currency support, MT940 export.
- Helped move the card platform from AngularJS to React, with a feature-flagged rollout.
- Scrum Master for nine months, alongside development.
- Wrote technical specs and spike documents for the team.

*Stack: C#/.NET, EF Core, TypeScript/React, AngularJS, Flutter, Playwright, Adyen, Swan*

### Software Engineer · Waters Corporation
**Mar 2022 — Aug 2023** · Romania (Hybrid)

Enterprise data management tools for scientific instruments.

- Made a data migration tool 25% faster by refactoring its architecture.
- Led the upgrade from .NET Core 3.1 to .NET 6 LTS across several projects.
- Localized Identity Server pages for 15+ languages; helped set the team's REST API standards and BDD test suites.

*Stack: C#, .NET 6, SQL Server, Identity Server, REST APIs, WiX, XUnit, SpecFlow*

### Software Engineer → Technical Lead · Siemens
**Apr 2018 — Feb 2022** · Romania

Many projects across industrial IoT, logistics, and security software. The most influential:

- Led a team of 4 building .NET hardware-device simulators, reducing hardware-testing dependency.
- Built an Android logistics app (Xamarin.Forms, MapBox) and an OPC UA client for real-time fuel monitoring.
- Built enterprise data migration tooling (Java/Spring Boot).
- Built a prototype security dashboard that scans software components for vulnerabilities (Angular, NestJS).
- Mentored students in C# and Blazor, teaching front end and back end with one technology.
- Brought early AI tooling into the team's workflow in my last year.

*Stack: C#, .NET, WPF, Blazor, Xamarin.Forms, MapBox, OPC UA, Java, Spring Boot, TypeScript, Angular, NgRx, RxJS, NestJS, PowerShell, Azure DevOps*

### Software Engineer · FuelPlus (now Skymetrix)
**Jan 2016 — May 2018** · Romania

First role: full-stack developer on a hosted SaaS fuel-management platform for aviation fuel suppliers, in a 6-person Scrum team.

- Worked on transaction processing, batch invoicing, and workflow automation in Java + Spring.
- Worked with an in-house metaprogramming language that generated database schemas, migrations, scaffolding, REST back ends and UI components.
- Worked on reporting dashboards and the REST APIs for mobile integration.

*Stack: Java 7, Spring 3, Spring Batch, JPA, Liquibase, Oracle Database, PL/SQL, JavaScript, jQuery, Ext JS*

---

## Education

**Master's Degree · Advanced IT Systems** — Universitatea Transilvania, 2018–2020
*Dissertation: location-based markerless AR mobile app with geolocation integration.*

**Bachelor's Degree · Information Technology** — Universitatea Transilvania, 2014–2018
*Final project: Android social app with geolocation-based features. Volunteered at BEST.*

---

## Certifications

- **Microsoft 70-483: Programming in C#** · Issued October 2020

---

## Open Source

I keep up to speed with new technologies by building with them. Most of my projects are conclusions from that learning, adapted to what I need and want — agentic workflows, local-first AI, self-hosted infrastructure, creative apps. Everything is at [github.com/alexradunet](https://github.com/alexradunet).

---

*This CV is the canonical source. Always available at [github.com/alexradunet/alexradunet/blob/main/CV.md](https://github.com/alexradunet/alexradunet/blob/main/CV.md).*
