# Tollgate

**A secure Azure environment that can only be changed through a gated CI/CD pipeline.**

Every change is written as Terraform, checked automatically on a pull request, and deployed only after approval. The goal is to stop common cloud mistakes, like open ports, public storage and leaked credentials, before they reach Azure.

> 🚧 **In progress.** The remote state foundation is live. The pipeline and its gates come next.

## How it will work

```mermaid
flowchart LR
    A[Pull request] --> B{Security gates}
    B -- fail --> C[Merge blocked]
    B -- pass --> D[Merge and approve]
    D --> E[Deploy to Azure]
    E --> F[Activity Log and alerts]
```

## Status

| Stage | Status |
| --- | --- |
| Remote Terraform state | ✅ Done |
| Logging workspace and pipeline identities | 🔨 Next |
| GitHub Actions login with OIDC (no stored secrets) | Planned |
| Security gates: Checkov, gitleaks, Terraform plan | Planned |
| Network, Linux VM, Key Vault and storage | Planned |
| Approval-gated deployment | Planned |
| KQL alert for new Owner role assignments | Planned |

## Security decisions so far

- **State is stored in Azure, not in Git or on a laptop.** Versioning and soft delete allow recovery from a bad or deleted state file.
- **Storage account keys are disabled.** Access requires an Entra ID login with an assigned role.
- **Public blob access is off, and TLS 1.2 is the minimum.**
- **Terraform can't destroy the state storage,** using `prevent_destroy`.

## Repository layout

| Path | Purpose |
| --- | --- |
| `bootstrap/` | Foundations the pipeline depends on, applied by hand |
| `docs/design-notes/` | What each component does, the risk it covers, and how it was tested |
| `notes/LEARNING.md` | Build log: what I did, what broke, and how I fixed it |
| `sandbox/` | Early Terraform practice, to be removed |

## Built with

Terraform · Azure · Entra ID · GitHub Actions · Checkov · gitleaks · KQL
