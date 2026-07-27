#!/bin/bash

# validate-workflows.sh
# Validates GitHub Actions workflow files

set -e

echo "Validating GitHub Actions workflows..."

WORKFLOWS_DIR=".github/workflows"

if [ ! -d "$WORKFLOWS_DIR" ]; then
    echo "Error: Workflows directory not found"
    exit 1
fi

ERRORS=0

for workflow in "$WORKFLOWS_DIR"/*.yml; do
    if [ ! -f "$workflow" ]; then
        continue
    fi
    
    echo "Checking: $workflow"
    
    # Check for required fields
    if ! grep -q "^name:" "$workflow"; then
        echo "  Error: Missing 'name' field"
        ERRORS=$((ERRORS + 1))
    fi
    
    if ! grep -q "^on:" "$workflow"; then
        echo "  Error: Missing 'on' trigger"
        ERRORS=$((ERRORS + 1))
    fi
    
    if ! grep -q "^jobs:" "$workflow"; then
        echo "  Error: Missing 'jobs' section"
        ERRORS=$((ERRORS + 1))
    fi
    
    # Check for security issues
    if grep -q "pull_request_target" "$workflow"; then
        echo "  Warning: Using pull_request_target (potential security risk)"
    fi
    
    if grep -q "\${{ github.event.pull_request.title }}" "$workflow"; then
        echo "  Warning: Using PR title in workflow (potential injection)"
    fi
    
    echo "  OK"
done

if [ $ERRORS -gt 0 ]; then
    echo "Validation failed with $ERRORS errors"
    exit 1
fi

echo "All workflows validated successfully"
