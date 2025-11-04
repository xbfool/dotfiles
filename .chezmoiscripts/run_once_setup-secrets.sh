#!/bin/bash
# run_once_setup-secrets.sh
# Initialize secrets directory structure

set -e

echo "🔐 Setting up secrets directory..."

# Create secrets directory
mkdir -p ~/.local/secrets
chmod 700 ~/.local/secrets

# Create template files
cat > ~/.local/secrets/.env.common.example << 'EOF'
# ~/.local/secrets/.env.common
# Common environment variables shared across machines
# IMPORTANT: This file should NOT be committed to git
# Encrypt it with chezmoi for sensitive values

# Example variables (update with actual values)
# export GITHUB_TOKEN="ghp_xxx..."
# export API_KEY="sk-xxx..."
EOF

cat > ~/.local/secrets/.env.work.example << 'EOF'
# ~/.local/secrets/.env.work
# Work-specific environment variables (gitignored)

# Example:
# export WORK_EMAIL="you@company.com"
# export AWS_PROFILE="work"
EOF

cat > ~/.local/secrets/.env.personal.example << 'EOF'
# ~/.local/secrets/.env.personal
# Personal-specific environment variables (gitignored)

# Example:
# export PERSONAL_EMAIL="you@personal.com"
# export HOBBY_API_KEY="xxx..."
EOF

echo "✅ Created secret templates in ~/.local/secrets/"
echo ""
echo "📝 Next steps:"
echo "1. Create your actual secrets files:"
echo "   cp ~/.local/secrets/.env.common.example ~/.local/secrets/.env.common"
echo "   vim ~/.local/secrets/.env.common"
echo ""
echo "2. Add sensitive values (tokens, API keys, etc.)"
echo ""
echo "3. Keep these files out of git:"
echo "   echo '~/.local/secrets/' >> ~/.gitignore_global"
echo ""
echo "4. To encrypt with chezmoi:"
echo "   chezmoi add --encrypt ~/.local/secrets/.env.common"
