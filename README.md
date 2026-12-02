# AOC 2026

As always I'm trying to do this using different programming languages. As always, I'm randomizing the selection with the trusty old randomizer written in C. 
History has shown that I usually stop around day 3 so let us hope this time I'll end it.

Start each day with:
```sh
    just randomize
```

## Day 01

This Advent Of Code should be done using: Odin

### Day 01 development log

This was my first time using Odin. It was a realatively easy task so I couldn't form that much of an opinion. I do like `defer` or rather `defer delete`/`defer free_memory` 
construct.


## Day 02

This Advent Of Code should be done using: Haskell

### Day 02 development log

I like haskell as a language. I like the concepts, I like it strives to be a pure functional language. I like a lot of stuff. What I don't like is the ergonomics of running Haskell on mac (or windows).
Never tried it on linux but somehow I don't think if its any better. for instance, I started developing. Since I got used to my autocomplete setup in Neovim and running the language server in general for
catching errors etc. in other languages I use (e.g. Rust, Odin yesterday, etc) I kinda wanted to do the same for haskell. So I fired up `ghcup` installed all the recommended versions and kinda went from there.
What happend was that either _Mason_ rewrote the _Haskell-Language-Server_ version with a new one or the original GHC version installation failed, but it resulted in hsl not running in Neovim and producing an error
message. Now I'm 30 minutes in in installing the GHC version I want and it also included (as of this writing): 
 * Installing LLVM 15 and exporting specific environment variables;
 * Installing (or rather reinstalling) xcode developer tools

For odin all I did was `brew install odin` and that was it. 
