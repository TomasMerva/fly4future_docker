## Use
This is a minimal working container built on the `mrs-uav-core` image for use with `VS Code`. Creating symbolic links is not required but you have to modify `mount` in `.devcontainer/devcontainer.json`.

```bash
code .
```

You should get a popup window in which to click `Reopen folder with container`. If not, the command can be run via `ctrl+shift+p` and searching `Reopen folder with container`.

## Potential issues
- not sure whether `bags` and `logs` works
- running container in VScode does not automatically open terminal
- for sure many more that I am not aware of yet
- the image has a weird long name unfortunately

