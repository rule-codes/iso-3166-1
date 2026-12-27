# iso-3166-1

Use this package when you need to validate, store or convert the country codes of ISO 3166-1.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/iso-3166-1", branch: "main")`
- `.product(name: "ISO 3166-1", package: "iso-3166-1")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Lazy` here has the same name as the one of guillermomuntaner/Burritos; to use both, write:

`.product(name: "Burritos", package: "Burritos", moduleAliases: ["Lazy": "BurritosLazy"])`

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `ISO 3166-1` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### ISO_3166_1

- `ISO.3166.1` (enum)
- `ISO.3166.1.Alpha2` (struct)
- `ISO.3166.1.Alpha2.Error` (enum)
- `ISO.3166.1.Alpha3` (struct)
- `ISO.3166.1.Alpha3.Error` (enum)
- `ISO.3166.1.Code` (enum)
- `ISO.3166.1.Error` (enum)
- `ISO.3166.1.Exceptional` (struct)
- `ISO.3166.1.Exceptional.Error` (enum)
- `ISO.3166.1.Numeric` (struct)
- `ISO.3166.1.Numeric.Error` (enum)
