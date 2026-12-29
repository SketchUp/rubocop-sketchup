# General

Refer to the [RuboCop documentation](https://github.com/rubocop-hq/rubocop/blob/master/manual/configuration.md) about general configuration of RuboCop itself.

# `rubocop-sketchup` Configuration

## Source Path

By default `rubocop-sketchup` expects to find the source for the SketchUp extension within a `src` directory relative to your `.rubocop.yml` config file.

This can be configured to match your own project structure by overwriting `AllCops/SketchUp/SourcePath` in your `.rubocop.yml`:

```yml
AllCops:
  SketchUp:
    SourcePath: src
```

If this isn't configured correctly then some cops, such as `SketchupRequirements/FileStructure` will fail as extension file structure is part of the Extension Warehouse technical requirements. Additionally, SketchUp expects this particular file structure to fully manage the extension.

## Encrypted Extensions

When encrypting an extension there are additional technical requirements.
Enable `AllCops/SketchUp/EncryptedExtension` to turn on these additional checks
for your project. This is by default off.

```yml
AllCops:
  SketchUp:
    EncryptedExtension: true
```

### Extension Binaries

Regardless of the extension is going to be encrypted, when loading binary
Ruby C Extension libraries `require` must always be used. To make the cops
aware of what require statements are binary libraries, add them to the
`AllCops/SketchUp/EncryptedExtension` list.

```yml
AllCops:
  SketchUp:
    EncryptedExtension: true
    ExtensionBinaries:
      - 'example/libs/ruby2.0/my_lib'
      - 'example/libs/ruby2.2/my_lib'
```

## Target SketchUp Version

The `SketchupSuggestions/Compatibility` cop reports uses of SketchUp API features
introduced after the target version. The default target is SketchUp 2016.

For example, `UI::HtmlDialog` was introduced in SketchUp 2017. With the default
configuration, running `rubocop --only SketchupSuggestions/Compatibility` reports
an offense for `UI::HtmlDialog.new`.

Set `AllCops/SketchUp/TargetSketchUpVersion` in your `.rubocop.yml` to the
oldest SketchUp version your extension supports. With the following configuration
the same call passes the compatibility check.

```yml
AllCops:
  SketchUp:
    TargetSketchUpVersion: 2017
```

For a maintenance release, include the maintenance number, for example
`TargetSketchUpVersion: 2016 M1`.

Available versions are:

```
2027
2026.2
2026.1
2026
2025 M2
2025
2024
2023.1
2023
2022
2021.1
2021
2020.1
2020
2019.2
2019
2018
2017
2016 M1
2016
2015
2014
2013
8.0 M2
8.0 M1
8.0
7.1 M1
7.1
7.0 M1
7.0
6.0
```

## SketchUp Cop Excludes

Current version of RuboCop doesn't support exclude filters for departments. To make it easier to exclude certain files for the SketchUp departments this can be configured in the SketchUp config section:

```yml
AllCops:
  SketchUp:
    Exclude:
    - src/example/foo.rb
    - src/example/bar.rb
    - test/**/*
```

### Department Excludes

As an alternative to setting up exclude patterns for all SketchUp cops it is also possible to configure excludes per SketchUp department.

```yml
AllCops:
  SketchUp:
    SketchupPerformance:
      Exclude:
      - src/example/biz.rb
    SketchupSuggestions:
      Exclude:
      - src/example/foo.rb
      - src/example/bar.rb
      - test/**/*
```

## Extra Details

Several cops have additional details to explain what they are checking. You can
enable this by using the `-D` command line parameter or modifying your
`.rubocop.yml` file by adding `ExtraDetails: true` under `AllCops`.

```yml
AllCops:
  ExtraDetails: true
```

## Reference URLs

For even more details, enable `DisplayStyleGuide` to display an URL to a more
detailed explanation for each cop. Add `-S` to the command line or modify
your `.rubocop.yml` file to set it permanently.

```yml
AllCops:
  DisplayStyleGuide: true
```
