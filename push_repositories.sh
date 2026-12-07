#!/usr/bin/env bash
set -euo pipefail

workspace_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
repos_dir="$workspace_dir/portfolio_repos"
owner="AyhanCosgun"
repos=(
  "pytorch-dl-from-scratch-to-production"
  "ecommerce-data-warehouse-segmentation"
  "ml-algorithms-and-classification-pipeline"
  "python-data-science-engineering"
)

# Keep the large local e-commerce export out of the repository index.
ecommerce_repo="$repos_dir/ecommerce-data-warehouse-segmentation"
for rule in \
  "/subject/" \
  "/subject/customer/data_2022_oct.csv" \
  "/subject/customer/data_2022_nov.csv" \
  "/subject/customer/data_2022_dec.csv" \
  "/subject/customer/data_2023_jan.csv" \
  "/subject/customer/data_2023_feb.csv"; do
  if ! grep -qxF -- "$rule" "$ecommerce_repo/.gitignore"; then
    printf '%s\n' "$rule" >> "$ecommerce_repo/.gitignore"
  fi
done

git -C "$ecommerce_repo" check-ignore -q subject/customer/data_2022_oct.csv || {
  echo "Large customer CSV is not ignored; stopping before staging." >&2
  exit 1
}

# Initialize and commit locally if this script is run before local setup.
for repo in "${repos[@]}"; do
  path="$repos_dir/$repo"
  if ! git -C "$path" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    git -C "$path" init -b main
  fi
  git -C "$path" add -A
  if ! git -C "$path" diff --cached --quiet; then
    git -C "$path" commit -m "Initial portfolio commit"
  fi
  expected_remote="https://AyhanCosgun@github.com/$owner/$repo.git"
  if git -C "$path" remote get-url origin >/dev/null 2>&1; then
    git -C "$path" remote set-url origin "$expected_remote"
  else
    git -C "$path" remote add origin "$expected_remote"
  fi
done

if [[ "${1:-}" == "--prepare-only" ]]; then
  echo "Local repositories are prepared; push was skipped."
  exit 0
fi

echo "Pushing four repositories. At the HTTPS password prompt, enter a GitHub personal access token."
echo "GitHub account passwords are not accepted for Git HTTPS pushes."
for repo in "${repos[@]}"; do
  path="$repos_dir/$repo"
  GIT_TERMINAL_PROMPT=1 git -C "$path" \
    -c credential.helper= \
    -c credential.helper='cache --timeout=900' \
    push --set-upstream origin main
done
