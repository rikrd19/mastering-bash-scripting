#!/usr/bin/env bash

./deploy.sh
./deploy.sh production
./deploy.sh testing eu-west-1
./deploy.sh production eu-west-1 extra