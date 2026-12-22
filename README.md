# Course catalogue lakehouse on AWS

Synthetic course data → S3 → Auto Loader → SCD Type 2 → dbt gold,
built with Terraform, Databricks Asset Bundles and GitHub Actions.

## Roadmap
- [ ] Terraform: S3, remote state, IAM for Unity Catalog
- [ ] Unity Catalog: storage credential, external location, catalog, grants
- [ ] Lakeflow Declarative Pipeline: Auto Loader + AUTO CDC (SCD Type 2) + expectations
- [ ] dbt staging and gold models, run as a Databricks job
- [ ] CI/CD with GitHub Actions
