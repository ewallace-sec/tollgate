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

## 2026-12-21: Phase 2 (Azure by hand)
**Did:** : Rebuilt Phase 1 in Terraform from your laptop, using local state: a provider block, a resource group, a VNet, a subnet and an NSG.
**Broke:** N/A
**Fixed:** N/A
**Learned:** That Terraform can only understand what it changes. If you create a new rule in Azure and then check on terraform it will say nothing has changed.
**Next:** Phase 3
