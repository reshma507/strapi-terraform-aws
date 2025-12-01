#!/bin/bash

apt update
apt install -y curl git

curl -fsSL https://deb.nodesource.com/setup_18.x | bash -
apt install -y nodejs

npm install -g pm2

git clone https://github.com/strapi/strapi-starter-template mystrapi
cd mystrapi

npm install

cat <<EOF > .env
DATABASE_CLIENT=postgres
DATABASE_HOST=${aws_db_instance.strapi_db.address}
DATABASE_PORT=5432
DATABASE_NAME=strapidb
DATABASE_USERNAME=strapi
DATABASE_PASSWORD=${var.db_password}
HOST=0.0.0.0
PORT=1337
EOF

npm run build
pm2 start npm --name "strapi" -- run start
