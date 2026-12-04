# Basic Linear Algebra Handbook (BLAH)

BLAH is a basic linear algebra textbook aimed at prospective undergraduate math majors.

> [!CAUTION]
> This is a work in progress and most chapters are not written yet.
> You probably don't want to use it in production for a while.
>
> So far, Phases I and II have a skeleton written out,
> but Phases III, IV, and V are not started yet.

## Download links

- [Full PDF textbook (??? pages)](https://web.evanchen.cc/textbooks/blah.pdf)
- [Accessible HTML version (experimental)](https://blah.evanchen.cc)
- [Listing on evanchen.cc](https://web.evanchen.cc/blah.html)

## License and contributing

License TBD. Issues and pull requests are welcome.

## Build process

### Install Typst and packages

The main text is written in [Typst 0.15](https://typst.app).
It uses the custom package
[evan@1.0.0](https://github.com/vEnhance/dotfiles/tree/main/local/share/typst/packages/local/evan/1.0.0).
The command `make install-evan` will try to download this for you.
Or you can manually place the relevant files in
`~/.local/share/typst/packages/local/`.

### Asymptote

The figures are all in `figures/`.
These are [Asymptote figures](https://web.evanchen.cc/asyguide.html).

### Compiling

Run `make all`.
