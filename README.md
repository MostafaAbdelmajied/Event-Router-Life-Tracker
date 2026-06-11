# LifeTrack

A Ruby CLI application for tracking daily life activities — work sessions, study sessions, exercise, and meals.

## Architecture

LifeTrack follows two design patterns:

- **Observer pattern** — `EventRouter` notifies all subscribed handlers when an event occurs.
- **Strategy pattern** — Each handler implements a common `handle(event)` interface, making them swappable.

### Event types

| Event          | Attributes                                        |
|----------------|---------------------------------------------------|
| `WorkEvent`    | description, duration, timestamp                  |
| `StudyEvent`   | description, duration, timestamp                  |
| `ExerciseEvent`| description, duration, calories_burned, timestamp |
| `MealEvent`    | description, duration, meal_type, calories, timestamp |

### Handlers

- **ConsoleHandler** — prints events to the terminal
- **FileHandler** — appends events to `logs/activities.log`
- **StatsHandler** — maintains and prints running statistics (total events, minutes per category, meals logged)

## Usage

```bash
ruby main.rb
```

### With Docker

```bash
docker compose run --rm ruby ruby main.rb
```
