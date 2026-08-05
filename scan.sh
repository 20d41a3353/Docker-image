#!/bin/bash

PROJECT="/scanner/project/"

mkdir -p $PROJECT/reports

echo "Running Ruff..."
ruff check $PROJECT > $PROJECT/reports/ruff.txt

echo "Running Pylint..."
find $PROJECT -name "*.py" | xargs pylint > $PROJECT/reports/pylint.txt

echo "Running Bandit..."
bandit -r $PROJECT -f txt -o $PROJECT/reports/bandit.txt

echo "Running Semgrep..."
semgrep scan $PROJECT > $PROJECT/reports/semgrep.txt

echo "Running Radon..."
radon cc $PROJECT > $PROJECT/reports/radon.txt

echo "Running Vulture..."
vulture $PROJECT > $PROJECT/reports/vulture.txt

echo "Running Black Check..."
black --check $PROJECT > $PROJECT/reports/black.txt

echo "Running isort Check..."
isort --check-only $PROJECT > $PROJECT/reports/isort.txt

echo "Running Secret Scan..."
detect-secrets scan $PROJECT > $PROJECT/reports/secrets.json

echo "Done!"