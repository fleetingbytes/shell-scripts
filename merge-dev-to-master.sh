#!/usr/bin/env sh

# Helper script for my ansible-config repo to merge the development branch to master

gh pr create -B master -f -e
gh pr merge -m
git -C ../master pull
git merge master
git push
