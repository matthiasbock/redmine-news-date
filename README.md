
# Redmine NewsDate plugin

This plugin extends Redmine to allow specifying a custom creation date when adding News entries.
The plugin uses simple controller and model patches.
When no custom date is specified, the plugin falls back to the current timestamp.

## Features

- Adds a `Created On` form field named `created_on` with a date selector to the News form (always uses the current time)
- Extends `NewsController` to accept and adopt the `created_on` parameter from a HTTP POST payload
- Extends `News` model to preserve the provided `created_on` value if present
- Adds logging messages to trace plugin loading and parameter handling

## Installation

1. Copy the plugin folder `news_date` into Redmine's `plugins` directory:

   ```bash
   cp -r news_date /path/to/redmine/plugins/
   ```

2. Restart Redmine, e.g. if using Passenger:

   ```bash
   touch tmp/restart.txt
   ```

3. Verify logs: Redmine log should show messages like:
   ```
   Loading NewsDate plugin...
   Patching NewsController with NewsDateController...
   Including NewsDateModel into News model...
   ```

## Usage

- Navigate to a Project → News → New News.
- The form should now include a `Created On (override date)` field.
- When saved, the provided timestamp will be stored instead of the current time.

## Compatibility

- Tested on Redmine 4.0.3 with SQLite backend
- Should also work with other supported databases
- Additions/Issues/Patches welcome

