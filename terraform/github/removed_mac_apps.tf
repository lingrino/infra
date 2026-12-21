# GitHub deletes these settings with each retired repository. Forget them in
# Terraform so the provider never tries to delete the default branch, remove
# branch protection or open up Actions permissions before the repo is gone.
# These blocks can be removed after the GitHub workspace applies successfully.

removed {
  from = github_branch.autotouch
  lifecycle { destroy = false }
}

removed {
  from = github_branch_default.autotouch
  lifecycle { destroy = false }
}

removed {
  from = github_repository_ruleset.autotouch
  lifecycle { destroy = false }
}

removed {
  from = github_actions_repository_permissions.autotouch
  lifecycle { destroy = false }
}

removed {
  from = github_branch.fred
  lifecycle { destroy = false }
}

removed {
  from = github_branch_default.fred
  lifecycle { destroy = false }
}

removed {
  from = github_repository_ruleset.fred
  lifecycle { destroy = false }
}

removed {
  from = github_actions_repository_permissions.fred
  lifecycle { destroy = false }
}

removed {
  from = github_branch.peep
  lifecycle { destroy = false }
}

removed {
  from = github_branch_default.peep
  lifecycle { destroy = false }
}

removed {
  from = github_repository_ruleset.peep
  lifecycle { destroy = false }
}

removed {
  from = github_actions_repository_permissions.peep
  lifecycle { destroy = false }
}

removed {
  from = github_branch.remotetv
  lifecycle { destroy = false }
}

removed {
  from = github_branch_default.remotetv
  lifecycle { destroy = false }
}

removed {
  from = github_repository_ruleset.remotetv
  lifecycle { destroy = false }
}

removed {
  from = github_actions_repository_permissions.remotetv
  lifecycle { destroy = false }
}
