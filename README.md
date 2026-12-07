# Kad Universiti — Free Online Multiplayer Edition

This version is configured for a short event using Render's **Free Web Service** and **Free PostgreSQL**. Friends can connect from different Wi-Fi networks using the same public URL.

## What the free setup means

- The web service is free, but it sleeps after 15 minutes without incoming traffic. The first visit after sleeping can take about a minute to wake it.
- The database is free, has a 1 GB limit, and expires 30 days after it is created.
- Player profiles, credits, cards, pity and trade offers are stored in PostgreSQL, so they survive normal web-service sleep/restarts.
- The database is temporary for this event. Export anything you want to keep before it expires; do not expect the game data to remain afterward.
- Free services can restart or be unavailable during provider maintenance. This is suitable for a small temporary game, not a critical production service.

## Deploy with Render Blueprint

1. Upload the **contents** of this folder to the root of a GitHub repository. `Dockerfile`, `pom.xml` and `render.yaml` must be at the repository root.
2. Open https://dashboard.render.com/.
3. Choose **New + → Blueprint**.
4. Connect your GitHub account and select this repository.
5. Render reads `render.yaml`. Review the two resources: the `kad-universiti` web service and `kad-universiti-db` PostgreSQL database. Both should show the **Free** plan.
6. When prompted for `KAD_ROOM_PASSWORD`, enter a room password and save it. Share it only with invited players.
7. Click **Apply** / **Deploy Blueprint**.
8. Wait for the build and deployment to finish. Render provides a URL similar to `https://kad-universiti.onrender.com`.
9. Open the URL. The browser will request HTTP Basic Authentication. Enter username `kad` and the room password you set.
10. Share the URL and room password with friends. They can join from different networks.

If Render shows a paid plan or asks for a payment method, stop before confirming and check that both resources are set to `free` in `render.yaml`.

## Local run

Requirements: JDK 17 or later.

### Windows
1. Extract the project.
2. Double-click `run.bat`.
3. Open `http://localhost:8080`.

### macOS / Linux
```sh
chmod +x run.sh
./run.sh
```

Then open `http://localhost:8080`.

When `DATABASE_URL` is not set, local development uses the text files in `backend/data` / the configured local data directory. When Render sets `DATABASE_URL`, Java uses PostgreSQL for player and trade data.

## Project structure

- `Dockerfile` — multi-stage Maven build and Java server container.
- `pom.xml` — Java build configuration and PostgreSQL JDBC driver dependency.
- `render.yaml` — free web service and free PostgreSQL database.
- `backend/Main.java` — Java HTTP server, room-password gate, API and frontend serving.
- `backend/GameService.java` — game rules, array-backed data, PostgreSQL persistence online and text-file persistence locally.
- `backend/University.java` — university model.
- `backend/UniversityCard.java` — abstract card class and rarity subclasses.
- `backend/Player.java` — player data and inventory.
- `backend/Trade.java` — trade data.
- `backend/GameException.java` — custom exception hierarchy.
- `backend/data/universities.txt` — university data.
- `frontend/` — browser GUI.

## Important security limitation

The room password is a shared gate, not individual player authentication. Anyone who knows it may be able to use another player's username. Only share it with trusted friends. This is a temporary private game, not a production-grade account system.

## Multiplayer behaviour

- All players use the same online Java server and PostgreSQL database.
- Player list and trade board refresh periodically in the browser.
- Each player should choose a unique player name.
- Java stores university, player and trade objects in plain arrays with integer counters; the Java Collections Framework is not used for those object stores.
- HTML/CSS/JavaScript provide the browser GUI; all game rules and persistent player/trade data processing are handled by Java.
