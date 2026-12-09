resource "github_repository" "apps" {
  name         = "apps"
  description  = "apps"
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

resource "github_branch" "apps" {
  repository = github_repository.apps.name
  branch     = "main"
}

resource "github_branch_default" "apps" {
  repository = github_repository.apps.name
  branch     = github_branch.apps.branch
}

resource "github_repository_ruleset" "apps" {
  name        = "main"
  repository  = github_repository.apps.name
  target      = "branch"
  enforcement = "active"

  conditions {
    ref_name {
      include = ["~DEFAULT_BRANCH"]
      exclude = []
    }
  }

  rules {
    deletion = true

    required_linear_history = true
    non_fast_forward        = true

    pull_request {}

    required_status_checks {
      strict_required_status_checks_policy = true

      required_check {
        context        = "validate"
        integration_id = 15368
      }
    }
  }
}

resource "github_actions_repository_permissions" "apps" {
  repository      = github_repository.apps.name
  allowed_actions = "all"
}
