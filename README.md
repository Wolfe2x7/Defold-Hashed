# Hashed

Based on Lerg's idea, but now...
- It looks & acts like `hash`, by returning an anonymous function (ie. the
  module is a function, not a table)
- It hashes the contents of string variables instead of their names
- It can hash & cache anything except for a hash, which is returned silently

Hashed keeps a cache of hashed strings, so nothing is hashed twice. The
argument can be any type; if it is not a string, `tostring` will be used to hash
it anyway. If the argument is a hash, that hash will be returned but
will not be added to the hash cache, because the name for its table key (the
original, unhashed string) cannot be determined.

## Installation
To install Hashed into your project, just grab the `hashed.lua` module.

## Usage:
```lua
local hashed = require "modules.hashed"

local greet = hashed("Hello world") -- added to cache of hashes
local hail = hashed("Hello world") -- same hash returned again
local farewell = hashed("Goodbye world") -- added to cache
local forgetful = hashed(greet) -- no problem, forgetful = greet
local up = hashed(vmath.vector3(0, 1, 0)) -- valid

-- to remove a hash, use the optional second argument
hashed("Goodbye world", true) -- removed, but farewell still holds the value

-- the module's table now, if it was pprint()'d:
-- { --[[<memory address>]]
--   Hello world = hash: [Hello world],
--   vmath.vector3(0, 1, 0) = hash: [vmath.vector3(0, 1, 0)]
-- }
```

Now, in practice, anything to be hashed can just be wrapped in `hashed()`
without a second thought.

