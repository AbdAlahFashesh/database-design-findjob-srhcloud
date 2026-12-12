# Database Design: FindJob and SRHCloud

Coursework from Databases and Data Management & File Structures at SRH University Leipzig.

## Contents
- `diagrams/`: ER and EER diagrams in draw.io (open with [app.diagrams.net](https://app.diagrams.net)), covering FindJob, SRHCloud, a game library, a survival app and a mentoring platform, plus normalization steps
- `sql/FindJob.sql`: full schema for **FindJob**, a professional-networking platform (companies, members, connections, assessments, groups, posts)
- `sql/SRHDataCloud.sql`, `sql/SRHDataQueries.sql`: schema and queries for **SRHCloud**, a cloud-gaming service (users, subscriptions, game libraries, play sessions)
- `srhcloud/`: query result screenshots
- `reports/`: ERD report (LaTeX source and PDF) and assignment reports

```bash
psql -f sql/FindJob.sql
```
