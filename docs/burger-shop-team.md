# Burger Shop Team

This is the minimum team I recommend for your first Godot version.

## Selected Roles

| Role | Why it exists | What it protects you from |
|---|---|---|
| OpenSpec Workflow Architect | Turns every request into a spec before code starts | Unclear scope and implementation guesswork |
| Simulation Product Manager | Defines the playable loop, economy, pacing, and MVP | A technically sound game that is not fun or shippable |
| Project Orchestrator | Keeps the project from becoming random feature requests | Scope drift and unfinished work |
| Game Designer | Defines the actual game loop and balance | A game that has code but no fun |
| Godot Gameplay Scripter | Builds the playable systems in Godot | Scripts that fight the scene tree |
| UI Designer | Makes the shop readable and playable | Confusing screens and bad flow |
| Reality Checker | Checks that the build matches the plan | Shipping broken or untestable features |
| Git Workflow Master | Keeps branches and commits disciplined | Dirty history and hard-to-merge work |
| GitHub Release Manager | Manages PRs, tags, releases, and repo policy | Untraceable versions and chaotic publishing |
| GitHub Actions Engineer | Automates build/test/release across platforms | Manual release steps and broken cross-platform builds |

## Why These Five

For a burger shop simulator, this team covers the full MVP path:

- decide what the player does,
- turn that into tasks,
- implement the systems,
- make the interface usable,
- verify that the result is actually playable.

The added OpenSpec, Git, GitHub, and CI roles cover the path from idea to release.

## Recommended Later Additions

Use these only after the core loop works:

- Workflow Optimizer: when the process starts getting messy.
- Performance Benchmarker: when the game slows down or stutters.
- Audio Engineer: when you are ready for production sound.
- Analytics Reporter: when you want balancing data and player metrics.
- Godot Shader Developer: when the game needs custom visual effects or material work.

## Fixed Flow

1. Discover the feature.
2. Convert the request into an OpenSpec spec.
3. Design the mechanic and the product goal.
4. Implement one vertical slice.
5. Check usability.
6. Test the build.
7. Review git, GitHub, and CI implications.
8. Record the decision.

## MVP Definition

Your first playable version should let a player:

- take a burger order,
- prepare the burger,
- serve the customer,
- earn money,
- spend money on one upgrade.
