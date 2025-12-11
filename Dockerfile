# Compléter ce Dockerfile afin de pouvoir lancer l'application Todolist
FROM 'node:22-alpine'
MKDWRK '/app'
COPY package.json /app
COPY package-lock /app
RUN 'npm install'
ENV DATABASE_URL='postgresql://user:password@localhost:5432/db?schema=public'
COPY prisma /app
RUN  'npm run build'
PORT=4173
copy 'docker-entrypoint.sh' /
COPY /docker-entrypoint.sh
ENTRYPOINT [/docker-entrypoint.sh]

