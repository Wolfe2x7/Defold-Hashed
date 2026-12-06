--[[ MIT License [[--
Copyright © 2026 Baron "Wolfe" Wittman
Copyright © 2018 Sergey Lerg

Permission is hereby granted, free of charge, to any person obtaining a
copy of this software and associated documentation files (the "Software"),
to deal in the Software without restriction, including without limitation
the rights to use, copy, modify, merge, publish, distribute, sublicense,
and/or sell copies of the Software, and to permit persons to whom the
Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included
in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND,
EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.
IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY
CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT,
TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE
SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
--]]-------------]]--

local hash_cache = setmetatable({}, {
  __index = function(self, new_hash)
    if type(new_hash) ~= 'string' then
      if types.is_hash(new_hash) then return new_hash; end
      new_hash = tostring(new_hash);
      local cached = rawget(self, new_hash);
      if cached then return cached; end
    end
    local hashed_string = hash(new_hash);
    rawset(self, new_hash, hashed_string);
    return hashed_string;
  end } );

---Keeps a cache of hashed strings, so nothing is hashed twice. The argument can
---be any type; if it is not a string, 'tostring' will be used to hash it
---anyway. If the argument is an anonymous hash, that hash will be returned but
---will not be added to the hash cache.
---@param to_be_hash any
---@return hash
return function(to_be_hash)
  return hash_cache[to_be_hash];
end;

