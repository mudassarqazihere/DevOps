#!/bin/bash

# Redirection in scripts

# > is used to overwrite content
ping -c 1 www.google.com > redirect.log

# >> is used to append the contet
hostname >> redirect.log

