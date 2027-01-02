<h1 id="header" align="center">
  <img src=".github/assets/finix+nixos.svg" width="128px" height="128px" />
  <br>
  Kesshō
</h1>

> [!CAUTION]
> This is my personal configuration, not a framework or a project designed with outside
> users or contributors in mind. As such, instability and weird shenanigans should be
> expected, and commits are often made in a half-broken state. Please don't use this in
> production, but rather if you so desire, take bits and pieces from this repository to
> create your own configuration.

# About
This is a monorepo, containing Nix-based configs for all my machines currently running any
Nix-based operating system. This includes NixOS and Finix machines, and will likely keep
growing as I transform more and more of my computing platforms into declaratively managed
units. Nevertheless, the following goals were set when creating this setup:

 - Simplicity (as in, not using over-engineered features for the sake of it)
 - Modularity (currently being transformed into the dendritic pattern)
 - Full reproducibility, achieved using flakes
 - Ease of maintenance and possibly small codebase

# Hosts
| Name       | Description                                | Operating system | Architecture |
| ---------- | ------------------------------------------ | ---------------- | ------------ |
| `shinjuku` | Daily driver, Intel + NVIDIA Lenovo laptop | NixOS            | x86_64-linux |
| `hokkaido` | Ancient MacBook Pro 2015                   | Finix            | x86_64-linux |

# Credits
Unfortunately, I'm unable to credit every person I learned from during this journey, as my
learning process was very chaotic, and the amount of projects I took inspiration from is
simply too large. Nevertheless, some notable personas definitely deserve thanks for
bringing me to where I am now:

- [raf](https://github.com/notashelf) for being an absolute Nix *kami*, and a really inspiring person in general
- [N1meses](https://github.com/N1meses) for [their nixconfig](https://github.com/N1meses/nixconfig), which served as a great learning opportunity
- [Vimjoyer](https://www.youtube.com/@vimjoyer) and [tonybtw](https://www.youtube.com/@tony-btw), for showing me NixOS and making me curious about it
- [vaxry](https://github.com/vaxerski) for making Hyprland, which made me switch to Arch,
  kickstarting my dive deeper into Linux
  
And of course, huge thank you to all the members of the beautiful communities formed
around this software. If you're reading this, you're the best <3

# License
Everything here is licensed under
[GPLv3](https://github.com/typedRem/kessho/blob/main/LICENSE), yada yada. If you take anything from here you think is creative enough to give
credit for, a credit would be nice. Otherwise, feel free to just yank whatever :>
