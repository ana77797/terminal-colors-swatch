# terminal-colors-swatch

A compact TOML palette for terminal colors. It defines UI roles, the 16 ANSI slots, and a few accent colors used by the bash helpers.

Run the swatch renderer:

```sh
./bin/swatch.sh
```

The optional `snippets/bashrc-colors.bash` file loads the helpers in an interactive shell. Edit `colors.toml` and run the checks after changing values:

```sh
python3 -m unittest discover -s tests
```
