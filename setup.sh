#!/usr/bin/env bash
set -euo pipefail
# Run from the root of the cloned dsa-cpp repository.
# Existing files are never overwritten. Review and commit the resulting scaffold yourself.
cd "$(dirname "$0")"
for topic in 01-basics 02-arrays-hashing 03-sorting 04-binary-search 05-strings 06-linked-lists 07-stacks-queues 08-recursion-backtracking 09-trees 10-heaps 11-graphs 12-greedy 13-dynamic-programming 14-bit-manipulation 15-advanced contests; do
  mkdir -p "$topic"
  if [[ ! -e "$topic/README.md" ]]; then
    printf '# %s

Add your independently solved problems and notes here.
' "$topic" > "$topic/README.md"
  fi
done
mkdir -p notes templates
if [[ ! -e notes/progress.csv ]]; then
  printf 'date,topic,problem,source_url,status,time_complexity,space_complexity,review_date
' > notes/progress.csv
fi
if [[ ! -e notes/mistakes.md ]]; then
  printf '# Mistake log

Record incorrect assumptions, failing cases, corrected approaches and revisit dates.
' > notes/mistakes.md
fi
if [[ ! -e templates/solution.cpp ]]; then
  cat > templates/solution.cpp <<'CPP'
#include <iostream>

// Add your independently implemented solution.
// Record source, approach, time and space complexity.
int main() {
    std::ios::sync_with_stdio(false);
    std::cin.tie(nullptr);
    return 0;
}
CPP
fi
printf 'DSA scaffold ready. Review with git status.
'
