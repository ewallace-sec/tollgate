# Design note 01: Remote Terraform state

**What it is:** State is Terraform's list of which resources in Azure belong to this project. It lives in a locked-down Azure storage account instead of on my laptop.

**Risk it covers:** On a laptop, the state file could be lost or corrupted, and nothing else could use it, including the pipeline. In Git, it could expose secrets, because state can store passwords in plain text. The storage account has access keys and public access turned off, and it keeps older versions so a bad state file can be rolled back.

**What breaks without it:** Terraform forgets what it built. When I moved the state file away on purpose, `plan` wanted to create resources that already existed, and `apply` failed. I had to import each one to fix it.

**How I tested it:** After moving the state, I ran three checks:
1. The state file showed up in the storage container.
2. `terraform state list` still showed all of my resources.
3. `terraform plan` said "No changes," so my code, the state and Azure all matched.
