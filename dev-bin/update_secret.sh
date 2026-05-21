#!/bin/bash
secret=$(RAILS_ENV=production rails secret)

sed -i "s/^SECRET_KEY_BASE=.*$/SECRET_KEY_BASE=${secret}/g" .env