resource "github_repository" "apps" {
  name         = "apps"
  description  = "small private mac apps, one folder each"
  homepage_url = "https://seanlingren.com"

  visibility = "private"

  has_wiki        = false
  has_issues      = false
  has_projects    = false
  has_discussions = false

  allow_auto_merge       = true
  allow_merge_commit     = false
  allow_squash_merge     = true
  allow_rebase_merge     = false
  allow_update_branch    = true
  delete_branch_on_merge = true
}

# Stays private, so every action is allowed (like job); the selected list is for public repos.
resource "github_actions_repository_permissions" "apps" {
  repository      = github_repository.apps.name
  allowed_actions = "all"
}
