"""Named sample presets. Values are examples for the write-up."""

PRESETS = {
    'Paragon Notes': 'Paragon Notes for Diablo IV.',
    'Loot Filter': 'Loot Filter for Diablo IV.',
    'Build Planner': 'Diablo IV entry called Build Planner.',
}


def names():
    return list(PRESETS)


def get(name):
    return PRESETS[name]
# ybsa-c28b
