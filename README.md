# Billing Platform

Repository for Billing Platform.

### Ruby version

3.2.3

### Node version

16.x

### PostgreSQL version

15.x or higher

## Environment setup

### Install Ruby

This app currently uses Ruby v3.2.2. We recommend using RVM (Ruby Version Manager) to manage Ruby.

- [RVM installation](https://rvm.io/)
- [Plain Ruby installation](https://www.ruby-lang.org/en/documentation/installation/)

## Install PostgreSQL

This app uses a PostgreSQL database.

- [PostgreSQL installation](https://www.postgresql.org/download/)

### Install Node

This app currently uses Node 16.x. We recommend using NVM (Node Version Manager) to manage Node.

- [NVM installation](https://github.com/nvm-sh/nvm)
- [Plain Node installation](https://nodejs.org/en/download)

### Install Yarn

- [Yarn installation](https://classic.yarnpkg.com/en/docs/install#debian-stable)

## Running app locally

### Install GraphViz (Development mode only)

`$ sudo apt-get install graphviz`

### Install and run MailCatcher (Development mode only)

MailCatcher runs a super simple SMTP server which catches any message sent to it to display in a web interface.

1. Install

```
$ gem install mailcatcher
```

2. Run Mailcatcher

```
$ mailcatcher
```

3. Go to http://127.0.0.1:1080/

Error messages will appear on the above console in development mode.

### Set up app

1. Create secret key

```
$ RAILS_ENV=production rails secret
```

2. Create `.env` file

```
$ cp .env.example .env
```

3. Update environment variables on new `.env` file with correct values

- `SECRET_KEY_BASE`: Key generated above
- `DEV_DB_USER`: PostgreSQL username
- `DEV_DB_PASSWORD`: PostgreSQL password

Below variables are required for running background jobs.

- `AWS_ACCESS_KEY_ID` - AWS secret key ID
- `AWS_SECRET_ACCESS_KEY` - AWS secret access key
- `AWS_REGION` - AWS region

4. Download and install required packages

```
$ git checkout develop
$ bundle install
$ yarn install
```

5. Setup database

```
bundle exec rake db:setup
```

### Run app

`$ bundle exec rails server`

### Run background job processor

This app uses [Shoryuken](https://github.com/ruby-shoryuken/shoryuken) to run background jobs.

#### Create required queues

```
$ dotenv bundle exec shoryuken sqs create <queue name>
```

#### Start Shoryuken

```
$ bundle exec shoryuken --logfile 'log/shoryuken.log' -v --rails
```

### Access admin console

1. Go to http://localhost:4000/admin
2. Login with the default email and password  
   Email: `admin@example.com`
   Password: `test1234`

## CI/CD

The below Github repository actions secrets are required for the CI/CD pipeline.

- `AWS_ACCESS_KEY_ID` - AWS secret key ID
- `AWS_SECRET_ACCESS_KEY` - AWS secret access key
- `HUAWEI_ACCESS_KEY_ID` - Huawei secret key ID
- `HUAWEI_SECRET_ACCESS_KEY` - Huawei secret access key
- `SECRET_KEY_BASE` - Secret key base for app
- `INSTANCE_SSH_PRIVATE_KEY` - ECS instance private key for Github runners to access ECS instances
- `SSH_PRIVATE_KEY` - Github private key for ECS instances to access Github repo
- `SSH_PUBLIC_KEY` - Github public key for ECS instances to access Github repo
- `EMAIL_SMTP_USERNAME` - SMTP username for Amazon SES
- `EMAIL_SMTP_PASSWORD` - SMTP password for Amazon SES

## Useful commands

### Generate docs

`$ yard doc`
