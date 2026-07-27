#!/bin/bash

# setup-repo.sh
# Sets up a new repository with GitHub Actions workflows

set -e

REPO_NAME=${1:-"my-project"}
WORKFLOWS=${2:-"ci,quality"}

echo "Setting up repository: $REPO_NAME"

# Create directory structure
mkdir -p "$REPO_NAME/.github/workflows"
mkdir -p "$REPO_NAME/src"
mkdir -p "$REPO_NAME/tests"

# Copy selected workflows
IFS=',' read -ra WORKFLOW_ARRAY <<< "$WORKFLOWS"

for workflow in "${WORKFLOW_ARRAY[@]}"; do
    workflow=$(echo "$workflow" | xargs)
    case $workflow in
        ci)
            echo "Adding CI/CD workflow..."
            cp .github/workflows/ci.yml "$REPO_NAME/.github/workflows/"
            ;;
        quality)
            echo "Adding Code Quality workflow..."
            cp .github/workflows/quality.yml "$REPO_NAME/.github/workflows/"
            ;;
        security)
            echo "Adding Security workflow..."
            cp .github/workflows/security.yml "$REPO_NAME/.github/workflows/"
            ;;
        release)
            echo "Adding Release workflow..."
            cp .github/workflows/release.yml "$REPO_NAME/.github/workflows/"
            ;;
        docker)
            echo "Adding Docker workflow..."
            cp .github/workflows/docker.yml "$REPO_NAME/.github/workflows/"
            ;;
        stale)
            echo "Adding Stale management workflow..."
            cp .github/workflows/stale.yml "$REPO_NAME/.github/workflows/"
            ;;
        *)
            echo "Unknown workflow: $workflow"
            ;;
    esac
done

# Create package.json
cat > "$REPO_NAME/package.json" << EOF
{
  "name": "$REPO_NAME",
  "version": "1.0.0",
  "description": "",
  "main": "src/index.js",
  "scripts": {
    "start": "node src/index.js",
    "test": "jest",
    "lint": "eslint src/",
    "format": "prettier --write ."
  },
  "keywords": [],
  "author": "",
  "license": "MIT"
}
EOF

# Create .gitignore
cat > "$REPO_NAME/.gitignore" << EOF
node_modules/
.env
coverage/
dist/
*.log
.DS_Store
EOF

# Create README
cat > "$REPO_NAME/README.md" << EOF
# $REPO_NAME

## Getting Started

\`\`\`bash
npm install
npm start
\`\`\`

## Scripts

- \`npm start\` - Start the application
- \`npm test\` - Run tests
- \`npm run lint\` - Run linter
- \`npm run format\` - Format code
EOF

# Initialize git
cd "$REPO_NAME"
git init
git add -A
git commit -m "chore: initial project setup with GitHub Actions"

echo ""
echo "Repository setup complete!"
echo "Next steps:"
echo "  1. Create a new repository on GitHub"
echo "  2. git remote add origin <your-repo-url>"
echo "  3. git push -u origin main"
