# Kad Universiti — Online Multiplayer (Java Backend)

This project can run locally, on a local network, or as a private online game using Render.

## Local setup

Requirements: JDK 17 or later.

### Windows
1. Extract the project folder.
2. Double-click `run.bat`.
3. Open `http://localhost:8080`.

### macOS / Linux
```sh
chmod +x run.sh
./run.sh
```
Then open `http://localhost:8080`.

## Deploy online with Render

The repository includes a `Dockerfile` and `render.yaml` for Render Blueprint deployment. The online configuration uses a persistent disk mounted at `/var/data`, so player and trade text files survive service restarts and redeploys.

### Before you start
- Create a GitHub account if you do not already have one.
- Create a Render account at https://render.com/.
- This configuration uses Render's paid `0.5c-512mb` web-service plan (currently listed at US$7/month) and a 1 GB persistent disk. Check the current pricing before deploying.

### Steps
1. Create a **private GitHub repository** for this project.
2. Upload the contents of this project folder to the repository. The `Dockerfile` and `render.yaml` must be in the repository's top-level folder.
3. In Render, choose **New → Blueprint** and connect the GitHub repository.
4. Render reads `render.yaml` and shows the `kad-universiti` web service and persistent disk configuration.
5. When prompted for `KAD_ROOM_PASSWORD`, enter a strong, unique room password and save it as a secret. Share it only with the people you want to invite.
6. Review the service plan and disk cost, then create/deploy the Blueprint.
7. Wait for the deployment to finish. Render will provide a URL similar to `https://kad-universiti.onrender.com`.
8. Open that URL. Your browser will ask for HTTP Basic Authentication credentials. Use username `kad` and the room password you configured in `KAD_ROOM_PASSWORD`.
9. Share the URL and room password with your friends. They can connect from different Wi-Fi networks.

### Important hosting details
- The Render service must remain deployed for the game to be available.
- The persistent disk is mounted at `/var/data`. The Java server stores `universities.txt`, `players.txt` and `trades.txt` there.
- The server reads Render's `PORT` environment variable and binds to `0.0.0.0`.
- `/api/health` is left accessible for Render's health check. The game interface and other API routes require the room password.
- Do not remove the persistent disk or delete the Render service if you want to preserve the saved game.
- Back up the data files periodically. The disk is persistent storage, not a substitute for backups.

## Security limitation — read before inviting people

The room password is a **shared gate**, not individual player authentication. It prevents casual visitors without the password from opening the game, but anyone who knows the room password can still choose another player's username and act as that player. Only share it with people you trust. Do not use real personal information as player names, and do not treat this as a production-grade account system.

For a public game, the next security upgrade should be individual player passwords (stored as salted password hashes), authenticated sessions, rate limiting and an admin-controlled recovery process. Render provides HTTPS for the public service URL.

## Multiplayer behaviour
- Everyone using the same public URL shares the same Java server and player/trade data.
- The player list and trading board refresh automatically about every five seconds.
- Each player should choose a unique player name.
- The current project uses plain arrays and integer counters for university, player and trade storage; it does not use Java Collections Framework classes to store those objects.
- The game backend and file I/O are implemented in Java. HTML/CSS/JavaScript provide the browser GUI and call the Java HTTP endpoints.

## Project structure
- `Dockerfile` — builds and starts the Java server in a container.
- `render.yaml` — Render service, persistent disk and environment configuration.
- `backend/Main.java` — Java HTTP server, HTTP Basic room-password gate, API endpoints and frontend serving.
- `backend/GameService.java` — game rules, draw logic, player/trade processing and text-file persistence.
- `backend/University.java` — university data model.
- `backend/UniversityCard.java` — abstract parent class and rarity subclasses.
- `backend/Player.java` — player data and card inventory.
- `backend/Trade.java` — trade data.
- `backend/GameException.java` — custom exception hierarchy.
- `backend/data/universities.txt` — source university register copied to the persistent data directory on first startup.
- `frontend/` — browser GUI.
