#!/usr/bin/env bash
# Read-only. One compact JSON line per PR: review, CI, merge state, open threads.
# 'failed' reads only the latest run of each check.
# Usage: ./pr_state.sh <owner> <repo>:<number> [<repo>:<number> ...]
set -euo pipefail
o=$1; shift
for x in "$@"; do
  r=${x%:*}; n=${x#*:}
  t=$(gh api graphql -f query='query($o:String!,$r:String!,$n:Int!){repository(owner:$o,name:$r){pullRequest(number:$n){reviewThreads(first:100){nodes{isResolved}}}}}' \
    -f o="$o" -f r="$r" -F n="$n" --jq '[.data.repository.pullRequest.reviewThreads.nodes[]|select(.isResolved|not)]|length')
  echo "$r#$n open_threads=$t $(gh pr view "$n" -R "$o/$r" --json state,isDraft,reviewDecision,mergeable,mergeStateStatus,mergedAt,additions,deletions,latestReviews,reviewRequests,statusCheckRollup,headRefOid,commits --jq '{state,draft:.isDraft,decision:.reviewDecision,merge:.mergeStateStatus,mergedAt,size:"+\(.additions)/-\(.deletions)",head:.headRefOid[:8],last_commit:.commits[-1].committedDate[:16],reviews:[.latestReviews[]|"\(.author.login):\(.state)@\(.submittedAt[:16])"],asked:[.reviewRequests[]|(.login//.slug//.name)],failed:[.statusCheckRollup|group_by(.name//.context)[]|max_by(.startedAt//"")|select((.conclusion//.state)|IN("FAILURE","ERROR","TIMED_OUT","CANCELLED"))|(.name//.context)],pending:([.statusCheckRollup[]|select(.state=="PENDING" or (.status!=null and .status!="COMPLETED"))]|length)}')"
done
