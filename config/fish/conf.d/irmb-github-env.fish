# ═══════════════════════════════════════════════════════
#  IR-MB // GITHUB ENVIRONMENT
#  RED PROTOCOL EDITION
#  V1.0.0
# ═══════════════════════════════════════════════════════
#
#  Prefer GitHub CLI stored authentication.
#  Prevent inherited token overrides in interactive Fish.
#
# ═══════════════════════════════════════════════════════

if status is-interactive

    # Remove inherited GitHub authentication overrides
    set -eg GITHUB_TOKEN
    set -eg GH_TOKEN

end
