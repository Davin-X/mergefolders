# Contributing

Bug reports and pull requests are welcome. To report a security problem, follow
[SECURITY.md](SECURITY.md) instead of opening an issue.

## Build and test

You need macOS 13 or later and Apple's Command Line Tools (`xcode-select --install`).

```sh
bash tests/test_mergefolders.sh      # CLI tests
bash finder/build.sh --build-only    # universal app at finder/build/MergeFolders.app
```

## The rules that don't bend

- Nothing is ever overwritten: same-named files get a numbered suffix.
- Every merge is logged and can be undone.
- Test only on throwaway folders, never on files you care about.

## Pull requests

- Branch from `main`, named like `fix/…`, `feature/…`, `docs/…` or `chore/…`.
- Keep one change per pull request, and add a test for new logic.
- `main` only changes through a pull request with the **test** check passing.
