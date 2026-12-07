# Hashed

Based on Lerg's idea, but now...
- It looks & acts like `hash`, by returning an anonymous function (ie. the
  module is a function, not a table)
- It hashes the contents of string variables instead of their names
- It can hash & cache anything except for a hash, which is returned silently

Hashed keeps a cache of hashed strings, so nothing is hashed twice. The
argument can be any type; if it is not a string, `tostring` will be used to hash
it anyway. If the argument is an anonymous hash, that hash will be returned but
will not be added to the hash cache, because the name for its table key (the
original, unhashed string) cannot be determined.

## Installation
To install Hashed into your project, just grab `hashed.lua` or add one of the
following links to your `game.project` dependencies:
  - https://github.com/Wolfe2x7/Defold-Hashed/archive/master.zip
  - URL of a [specific release](https://github.com/Wolfe2x7/Defold-Hashed/releases)

## Usage:
```lua
local hashed = require "hashed"

local greet = hashed("Hello world") -- added to cache of hashes
local hail = hashed("Hello world") -- greet & hail are the same hash object
local forgetful = hashed(greet) -- no problem, forgetful = greet
local up = hashed(vmath.vector3(0, 1, 0)) -- valid

-- the module's table now, if it was pprint()'d:
-- { --[[<memory address>]]
--   Hello world = hash: [Hello world],
--   vmath.vector3(0, 1, 0) = hash: [vmath.vector3(0, 1, 0)]
-- }
```

Now, in practice, anything to be hashed can just be wrapped in `hashed()`
without a second thought.
