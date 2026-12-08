#!/bin/bash
cd /app || exit 1
git apply --whitespace=nowarn /solution/solution.patch
