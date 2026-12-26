#!/bin/sh
printf '{"Authorization": "Bearer %s"}\n' "$(cat /secrets/github/token)"
