# Add an opt-in 64-bit integer mode

We need Fengari to run Lua modules that use 64-bit IDs and pass those IDs exactly to JavaScript. Add a mode selected at load time by `FENGARICONF='{"LUA_INTEGER_BITS":64}'`, alongside the default 32-bit mode. In this mode, Lua 5.3’s rules for signed 64-bit integers apply throughout the language and bundled libraries, with double-precision floats. The mode should exchange binary chunks with stock x86-64 Lua 5.3 in both directions and load existing Fengari chunks. JavaScript arguments that represent Lua integers accept safe integer `number` or in-range `bigint` values, and successful integer reads return `bigint`.

After a bytecode round trip, a chunk using `9007199254740993` and `9007199254740992.0` as table keys should have two entries, with the first key readable from JavaScript as `9007199254740993n`.
