# Changelog

All notable changes to the Varbase Events Base recipe are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.10] - 2027-01-02
### Added
- Events follow the editorial workflow. New events start as a draft
  ([#3639161](https://git.drupalcode.org/project/varbase_events_base/-/work_items/3639161)).
- Add structured data for events
  ([#3639163](https://git.drupalcode.org/project/varbase_events_base/-/work_items/3639163)).

### Fixed
- Related events: read all tags, and show the next events when nothing is related. Existing sites keep their
  view
  ([#3639160](https://git.drupalcode.org/project/varbase_events_base/-/work_items/3639160)).
- Add a text for the list of events when nothing matches the filters
  ([#3639162](https://git.drupalcode.org/project/varbase_events_base/-/work_items/3639162)).
- Fix the preview link of a draft event. For new sites. On an existing site, give Anonymous and
  Authenticated the permission "Access unpublished" for this content
  ([#3639165](https://git.drupalcode.org/project/varbase_events_base/-/work_items/3639165)).

### Changed
- Require the newest releases of the Varbase recipes.

## [1.0.9] - 2027-01-01
### Fixed
- List every event once, in the language of the page
  ([#3639158](https://git.drupalcode.org/project/varbase_events_base/-/work_items/3639158)).

## [1.0.8] - 2026-11-25
### Changed
- Use caret constraints and allow Drupal 11.4 and later and Drupal 12 in Varbase Events Base recipe ([#3639155](https://git.drupalcode.org/project/varbase_events_base/-/work_items/3639155)).
- Pin the dev cross-dependencies in caret style for the release.
- Update the version badge to `1.0.8` in `README.md`.

## [1.0.7] - 2026-11-22
### Changed
- Pin the `drupal/varbase_*` dependencies to the released `~1.0.0` and `~4.0.0` lines for the release.
- Update the version badge to `1.0.7` in `README.md`.

### Fixed
- Stop the Upcoming events display from publishing an exposed filter block. It has no exposed
  filters, so the block was empty, and Drupal Canvas generated a component for it that broke, with
  a "block plugin was not found" warning on every cron run, once a site template changed the
  display ([#3639153](https://git.drupalcode.org/project/varbase_events_base/-/work_items/3639153)).

## [1.0.6] - 2026-11-11
### Changed
- Update Node.js to >= 24.0 ([#3635611](https://www.drupal.org/i/3635611)).
- Pin the `drupal/varbase_*` dependencies to the released `~1.0.0` and `~4.0.0` lines for the release.
- Update the version badge to `1.0.6` in `README.md`.

### Fixed
- Conflict with Events 2.0.1, which fails recipe validation in the Drupal CMS installer ([#3636258](https://www.drupal.org/i/3636258)).

## [1.0.5] - 2026-10-29
### Changed
- Disable Drupal CMS telemetry in CI, and make the events listing tests fill the listing's own keyword filter, since the site-wide search field carries the same label ([#3633838](https://www.drupal.org/i/3633838)).
- Pin the `drupal/varbase_*` dependencies to the released `~1.0.0` and `~4.0.0` lines for the release.
- Update the version badge to `1.0.5` in `README.md`.

## [1.0.4] - 2026-10-11
### Changed
- Stop the functional testing CI job hiding composer failures: `composer require` is retried up to five times and then fails the job, and the separate `composer install` step is gone
  ([#3630064](https://www.drupal.org/i/3630064)).
- Pin the `drupal/varbase_components` dependency to `~4.0.0` for the release.
- Pin the `drupal/varbase_content_base` dependency to `~1.0.0` for the release.
- Pin the `drupal/varbase_media_base` dependency to `~1.0.0` for the release.
- Pin the `drupal/varbase_seo_base` dependency to `~1.0.0` for the release.
- Pin the `drupal/varbase_workflow_base` dependency to `~1.0.0` for the release.
- Update the version badge to `1.0.4` in `README.md`.

## [1.0.3] - 2026-10-11
### Changed
- Remove the temporary CI-only `twig/twig:<3.30` pin. Drupal core 11.4.8, 11.3.18 and 10.6.18 fixed the Twig 3.30 render error, so CI builds on the current Twig again
  ([#3629818](https://www.drupal.org/i/3629818)).
- Fix `yarn install` in CI now that Varbase Project 11.0.x-dev ships no `yarn.lock`: CI creates an empty one first, so Yarn does not take this recipe's `package.json` as the project root
  ([#3630029](https://www.drupal.org/i/3630029)).
- Pin the `drupal/varbase_components` dependency to `~4.0.0` for the release.
- Pin the `drupal/varbase_content_base` dependency to `~1.0.0` for the release.
- Pin the `drupal/varbase_media_base` dependency to `~1.0.0` for the release.
- Pin the `drupal/varbase_seo_base` dependency to `~1.0.0` for the release.
- Pin the `drupal/varbase_workflow_base` dependency to `~1.0.0` for the release.
- Update the version badge to `1.0.3` in `README.md`.

## [1.0.2] - 2026-09-26
### Changed
- Update `@vardot/varbase-e2e` to 2.0.7, and keep the functional testing suite green by building CI on Twig 3.29 until a Twig release compatible with Drupal core is out
  ([#3625764](https://www.drupal.org/i/3625764)).
- Pin the `drupal/varbase_components` dependency to `~4.0.0` for the release.
- Pin the `drupal/varbase_content_base` dependency to `~1.0.0` for the release.
- Pin the `drupal/varbase_media_base` dependency to `~1.0.0` for the release.
- Pin the `drupal/varbase_seo_base` dependency to `~1.0.0` for the release.
- Pin the `drupal/varbase_workflow_base` dependency to `~1.0.0` for the release.
- Update the version badge to `1.0.2` in `README.md`.

## [1.0.1] - 2026-09-08
### Changed
- Update `@vardot/varbase-e2e` to `^2.0.4`
  ([#3621411](https://www.drupal.org/i/3621411)).
- Pin the `drupal/varbase_components` dependency to `~4.0.0` for the release.
- Pin the `drupal/varbase_content_base` dependency to `~1.0.0` for the release.
- Pin the `drupal/varbase_media_base` dependency to `~1.0.0` for the release.
- Pin the `drupal/varbase_seo_base` dependency to `~1.0.0` for the release.
- Pin the `drupal/varbase_workflow_base` dependency to `~1.0.0` for the release.
- Update the version badge to `1.0.1` in `README.md`.

## [1.0.0] - 2026-09-06
### Changed
- First stable release of the Varbase Events Base recipe.
- Pin the five sibling dependencies to their stable released constraints:
  `varbase_components` `~4.0.0`, `varbase_content_base` `~1.0.0`,
  `varbase_media_base` `~1.0.0`, `varbase_seo_base` `~1.0.0`,
  `varbase_workflow_base` `~1.0.0`.
- Update the version badge to `1.0.0` in `README.md`.

## [1.0.0-beta1] - 2026-09-02
### Changed
- Update `@vardot/varbase-e2e` to the latest 2.x.
- Pin the five sibling recipe dependencies to their released constraints:
  `varbase_components` `~4.0.0`, `varbase_content_base` `~1.0.0`,
  `varbase_media_base` `~1.0.0`, `varbase_seo_base` `~1.0.0`,
  `varbase_workflow_base` `~1.0.0`.
- Update the version badge to `1.0.0-beta1` in `README.md`.
### Fixed
- Correct the CI comment that described the removed `drupal-libraries` yarn sync.

## [1.0.0-alpha2] - 2026-08-13
### Added
- An **Upcoming events** block display on the Events view: the three nearest upcoming events in the
  `text_card_medium` view mode, no pager, in a single column. The view mode is already bound to
  `field_when`, so each card carries its date. Component ids are the base theme's
  (`vartheme_bs5:`), so any consumer can place the block as shipped, and a site template with its
  own theme repoints them with `setViewsComponentStyleTheme`. A site template no longer has to
  define this display itself.
### Changed
- Switch the Varbase functional testing suite to Varbase E2E.
- Update the version badge to `1.0.0-alpha2` in `README.md`.

## [1.0.0-alpha1] - 2026-08-09
### Added
- Initial release of the Varbase Events Base recipe: an Event content type with a smart date (When),
  Type and Industry taxonomy fields, a Location field, an events listing with two columns of cards,
  a full pager, exposed filters for keyword/Type/Industry, a Related events display, and Drupal
  Canvas templates for the event page and card.
### Changed
- Pin the `drupal/varbase_components`, `drupal/varbase_content_base`, `drupal/varbase_media_base`,
  `drupal/varbase_seo_base`, and `drupal/varbase_workflow_base` dependencies to real released
  constraints (`~4.0.0` / `~1.0.0`).
- Update the version badge to `1.0.0-alpha1` in `README.md`.

[Unreleased]: https://git.drupalcode.org/project/varbase_events_base/-/compare/1.0.10...1.0.x
[1.0.10]: https://git.drupalcode.org/project/varbase_events_base/-/compare/1.0.9...1.0.10
[1.0.9]: https://git.drupalcode.org/project/varbase_events_base/-/compare/1.0.8...1.0.9
[1.0.8]: https://git.drupalcode.org/project/varbase_events_base/-/compare/1.0.7...1.0.8
[1.0.7]: https://git.drupalcode.org/project/varbase_events_base/-/compare/1.0.6...1.0.7
[1.0.6]: https://git.drupalcode.org/project/varbase_events_base/-/compare/1.0.5...1.0.6
[1.0.5]: https://git.drupalcode.org/project/varbase_events_base/-/compare/1.0.4...1.0.5
[1.0.4]: https://git.drupalcode.org/project/varbase_events_base/-/compare/1.0.3...1.0.4
[1.0.3]: https://git.drupalcode.org/project/varbase_events_base/-/compare/1.0.2...1.0.3
[1.0.2]: https://git.drupalcode.org/project/varbase_events_base/-/compare/1.0.1...1.0.2
[1.0.1]: https://git.drupalcode.org/project/varbase_events_base/-/compare/1.0.0...1.0.1
[1.0.0]: https://git.drupalcode.org/project/varbase_events_base/-/compare/1.0.0-beta1...1.0.0
[1.0.0-beta1]: https://git.drupalcode.org/project/varbase_events_base/-/compare/1.0.0-alpha2...1.0.0-beta1
[1.0.0-alpha2]: https://git.drupalcode.org/project/varbase_events_base/-/compare/1.0.0-alpha1...1.0.0-alpha2
[1.0.0-alpha1]: https://git.drupalcode.org/project/varbase_events_base/-/tags/1.0.0-alpha1
