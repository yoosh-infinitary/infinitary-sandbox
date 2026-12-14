# infinitary-sandbox

Throwaway repository for testing Infinitary. Nothing here is real.
Tested from agent-mbp and agent-host.

## Usage

Run the tests from the repository root with bash:

```sh
bash test.sh
```

On success it prints `all tests passed` and exits with status 0. A failing check prints an error and exits with status 1.

`mul` in `calc.sh` multiplies two integers and prints the product.

`add`, `mul` and `quot` take whole numbers such as `-12` or `010` (read as ten). Any other argument, such as `abc` or `1.5`, prints `NAME: not a whole number: ARG` on standard error and returns status 1.
