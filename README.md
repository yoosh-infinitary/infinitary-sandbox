# infinitary-sandbox

Throwaway repository for testing Infinitary. Nothing here is real.
Tested from agent-mbp.

## Usage

Run the tests from the repository root with bash:

```sh
bash test.sh
```

On success it prints `all tests passed` and exits with status 0. A failing check prints an error and exits with status 1.

`mul` in `calc.sh` multiplies two integers and prints the product.

`div` in `calc.sh` divides the first integer by the second and prints the whole-number quotient, dropping any remainder. Dividing by zero prints `div: division by zero` to standard error, prints nothing to standard output and returns status 1.
