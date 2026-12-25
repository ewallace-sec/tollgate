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

## 2026-12-24: Rebuild round 2
**Did:** Wrote a resource group, VNet, subnet, NSG, SSH rule and association from an empty folder with Copilot off, using only the HashiCorp docs. `plan` showed 6 to add.
**Broke:** My SSH rule was Outbound with the ports reversed. It planned fine but was the wrong rule. I also used `source_address_prefixes` instead of `source_address_prefix`.
**Fixed:** Read the rule as a sentence: allow inbound traffic from inside the VNet, on any port, to port 22.
**Learned:** A clean `plan` means the code is valid, not that it's secure. For inbound rules, the port that matters is the destination port.
**Next:** Phase 3A.

## 2026-12-24: Phase 3A (remote state)
**Did:** Built a locked-down storage account with Terraform and moved my state from my Mac into it. Turned off account keys and public access, turned on versioning, and added `prevent_destroy`.
**Broke:** Wrote `.var` instead of `var.` for my region variable.
**Fixed:** Corrected the reference to `var.location`.
**Learned:** Being Owner lets me manage a storage account but not read the files inside it. That takes a separate data role.
**Next:** Phase 3B, the logging workspace and Activity Log.

## 2026-12-24: Phase 3B (logging)
**Did:** Created resource groups for the pipeline's work and for logs, plus a Log Analytics workspace. Sent the subscription's Activity Log to it.
**Broke:** Gave three resource groups the same label.
**Fixed:** Gave each one its own label: state, workload and logs.
**Learned:** The label is what my code calls a resource. The name is what Azure calls it.
**Next:** Check the logs with KQL, then Phase 3C (pipeline identities).
