# Tamagotchi on Ruby

A small console Tamagotchi game written in Ruby.

## Run

```sh
ruby tamagotchi.rb
```

## Gameplay

The pet has three main stats:

- Hunger: lower is better.
- Energy: higher is better.
- Mood: higher is better.

Available actions:

- Feed
- Play
- Sleep
- Wait

Each action changes the pet stats and advances time by one turn. The game ends if hunger reaches `100`, energy reaches `0`, or mood reaches `0`.
