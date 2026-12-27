#!/bin/bash

APPS=(
  zsh
  curl
  wslu
)

sudo apt update
sudo apt install -y "${APPS[@]}"
