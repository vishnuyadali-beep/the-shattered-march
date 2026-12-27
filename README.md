# The Shattered March

A turn-based tactics game where PostgreSQL is the game engine. Two kingdoms fight over a chain of floating islands, where high ground wins fights and a well-timed shove can send a unit off the edge.

## Why PostgreSQL?

Most games keep their rules in application code. Here, movement, combat and enemy AI are designed to run inside the database, so the hardest problems are solved in SQL:

- **Movement:** recursive CTEs find every tile a unit can reach, based on terrain and height
- **Enemy AI:** a single query scores every move and target for every enemy
- **Rules:** constraints and transactions block illegal moves
- **Replays:** a turn log and seeded randomness let any battle be replayed exactly

## How it fits together

1. **PostgreSQL** holds all game state and logic
2. **FastAPI** passes moves in and game state out
3. **Godot** draws the board and sends the player's clicks

## Project layout

- `db/schema`: table definitions
- `db/seed`: map and unit data
- `db/logic`: movement, combat and AI
- `db/tests`: rule checks
- `api`: FastAPI layer
- `client`: Godot client
- `docs`: design notes

## Status

In development. The game design is done, and the database schema is in progress. The API and the Godot client come later.