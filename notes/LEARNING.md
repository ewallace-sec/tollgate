# Tollgate learning log

## 2026-12-21: Phase 0 (tools and accounts)
**Did:** Installed Homebrew, Terraform (HashiCorp tap), Azure CLI, gh, and VS Code. Created the public `tollgate` repo with a Terraform .gitignore.
**Broke:** `git config init.defaultBranch main` gave "not in a git directory."
**Fixed:** I'd left out `--global`. Without it, git tries to write to the current repo's config.
**Learned:** Git config has three levels: system, global, local. The more specific one wins.
**Next:** Phase 1, the budget alert first.

## 2026-12-21: Phase 1 (Azure by hand)
**Did:** Created a test Resource Group(RG), Virtual Network(VNET), and Network Security Group(NSG). I also viewed the Activity logs in the RG.
**Broke:** When configuring the test VNET, I was getting the error "Deployment Error Failed". 
**Fixed:** After looking up on Microsoft's offical forums I found someone had the same issue ad me. Because of the student account I am using there is only about 5 specific usable regions. I had to change the region for the VNET to one of these 5 and then I was able to create it.
**Learned:** That the cloud isn't as scary as it looks. I used to think I could never understand it but after learning how computers work in general, it has allowed me to map my knowledge and apply it to understand better.
**Next:** Phase 2, Learning how to create and delete these resouces using Terraform.

## 2026-12-21: Phase 2A (first Terraform config)
**Did:** Rebuilt Phase 1 as Terraform code on my Mac using local state: resource group, VNet, subnet, NSG, one rule, and the NSG association. Ran init, plan, apply and destroy, then pushed the code to GitHub.
**Broke:** `terraform apply` said "No changes" even though I had written all of my code.
**Fixed:** I hadn't saved `main.tf`, so the file on disk was empty. Terraform reads what's saved, not what's on my screen.
**Learned:** `plan` previews and `apply` builds. The state file is Terraform's memory and never goes in Git, but the lock file does.
**Next:** Phase 2B, drift, variables, and breaking the state on purpose.

## 2026-12-22: Phase 2B (drift, variables, and state)
**Did:** Changed a rule in the portal and watched Terraform catch it. Added variables with a validation that blocks SSH from the whole internet. Moved the state file away on purpose, then repaired it with `terraform import`. Started a rebuild from an empty folder.
**Broke:** I replaced my HTTPS rule with the SSH rule instead of adding a second one, so Terraform destroyed one and created the other.
**Fixed:** Restored the state file, added the HTTPS rule back, and ran `plan` again before moving on.
**Learned:** Terraform only tracks what it manages. A new rule added by hand in the portal doesn't show up in `plan`, but the Activity Log still records it. Also, an NSG does nothing until it's associated with a subnet.
**Next:** Redo the rebuild with Copilot off, then Phase 3 (remote state).
