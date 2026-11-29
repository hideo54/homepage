#!/bin/sh
# The Preview name becomes part of the hostname (<name>-<worker>.<subdomain>.workers.dev), so convert the branch name into a valid DNS label.
printf '%s' "$1" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9]+/-/g' | cut -c1-40 | sed -E 's/^-+//; s/-+$//'
