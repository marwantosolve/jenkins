# The three Dockerfiles

A multi-stage Dockerfile has more than one `FROM` instruction. Each `FROM` starts a stage with its own filesystem. `COPY --from=check` copies a file from the stage named `check`. Docker uses the last stage as the runnable image by default.

## Python

`FROM python:3.13-slim` provides Python and `WORKDIR /app` sets the working directory. Docker copies `requirements.txt` and installs Flask before copying `hello.py`, so changes to the app can reuse the dependency layer. `CMD` runs `python hello.py`, which serves the existing Hello World app on port 5000. [Python Dockerfile](https://github.com/marwantosolve/jenkins/blob/python/Dockerfile)

## Node.js

The `check` stage copies `server.js` and runs `node --check`. A syntax error stops the build. The final stage starts from a fresh Node.js Alpine image and copies in the checked file. `USER node` runs the app as the image's regular `node` user. `CMD` starts the server on port 3000. [Node.js Dockerfile](Dockerfile)

## Nginx

`FROM nginx:alpine` already includes the running command and configuration for Nginx on port 80. `COPY` puts our `index.html` at `/usr/share/nginx/html/index.html`, where Nginx looks for its home page. [Nginx Dockerfile](https://github.com/marwantosolve/jenkins/blob/nginx/Dockerfile)

`EXPOSE` records the port an app listens on inside its image. Jenkins publishes Python on host port 8086, Node.js on 8087, and Nginx on 8088 using `docker run --publish`.
