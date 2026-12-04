#!/usr/bin/env python3
import i3ipc
import sys

# Connect to i3
i3 = i3ipc.Connection()

# Get the focused workspace and all its windows (leaves)
focused = i3.get_tree().find_focused()
workspace = focused.workspace()
windows = workspace.leaves()

# If there are less than 2 windows, there is nothing to rotate
if len(windows) < 2:
    sys.exit(0)

# Loop through and swap each window with the next one
for i in range(len(windows) - 1):
    windows[i].command(f'swap container with con_id {windows[i+1].id}')
