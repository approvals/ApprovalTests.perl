#!/bin/bash
set -euo pipefail

mise install
cpanm --notest Module::Build
cpanm --notest --installdeps .
perl Build.PL
./Build
./Build test
