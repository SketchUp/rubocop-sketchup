# rubocop-sketchup

RuboCop extension for SketchUp extension development, published to RubyGems as
[`rubocop-sketchup`](https://rubygems.org/gems/rubocop-sketchup).

## Branches

- Name new branches `dev/<short-description>`, for example
  `dev/sketchup-2028-features`.
- Branch from the latest `origin/main`.

## Keeping history linear

`main` has a linear history: no merge commits.

- To bring a branch up to date, rebase it onto `main` instead of merging
  `main` into it:

  ```
  git fetch origin
  git rebase origin/main
  git push --force-with-lease
  ```

  Only force-push your own `dev/` branches, never `main`.
- Clean up fixup commits before merging, so each commit on the branch is a
  meaningful change (see [CONTRIBUTING.md](CONTRIBUTING.md)).
- Merge pull requests with **Rebase and merge**, or **Squash and merge** when
  the branch's commits aren't worth keeping separately. Never create merge
  commits.
- Delete the branch after merging. After a squash merge its commits aren't on
  `main`, so continuing work on it leads to conflicts.

## Checks

`bundle exec rake` regenerates the cop documentation (`manual/` and
`config/default.yml`), then runs the specs and RuboCop on the project itself.
Run it before opening a pull request, and commit any files it regenerates
along with the change. CI runs `bundle exec rake ci`, which is the specs and
RuboCop only.

## Enabling new RuboCop cops

`.rubocop.yml` keeps `NewCops: enable` commented out, so that a RuboCop update
doesn't break CI with new offenses. When RuboCop lists cops that "were added
to RuboCop, but are not configured":

- Add each one to `.rubocop.yml` as `Enabled: true`, with the version it was
  added in as a comment:

  ```yaml
  Lint/ArgumentMismatch: # new in 1.90
    Enabled: true
  ```

- Place it alphabetically within its department's section, not at the end of
  the file.
- Run `bundle exec rubocop` and review what each new cop reports. Fix the
  offenses, configure the cop, or set `Enabled: false` if it doesn't suit the
  project.

## Releasing

1. On a branch from the latest `origin/main`, run
   `bundle exec rake cut_release:<major|minor|patch|pre>`. It bumps
   `lib/rubocop/sketchup/version.rb` and updates the version and RuboCop
   requirements in `README.md`, `manual/installation.md` and
   `manual/integration_with_other_tools.md`. It doesn't commit or tag.
2. Commit it as `Cut release X.Y.Z` and merge it through a pull request.
3. Check out `main`, pull, and run `bundle exec rake release`. This builds the
   gem, tags `vX.Y.Z`, pushes the tag and publishes the gem to RubyGems, so it
   needs a clean working tree and RubyGems credentials.

Only tag and publish from `main`. Rebase and squash merges give the commit on
`main` a different SHA than the one on the branch, so a tag made on the branch
would point at a commit that isn't on `main`.
