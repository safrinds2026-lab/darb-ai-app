#!/bin/bash

# 🚀 Darib AI Setup Script
# This script automates the setup process for development

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Functions
print_header() {
    echo -e "\n${BLUE}═══════════════════════════════════════════${NC}"
    echo -e "${BLUE}$1${NC}"
    echo -e "${BLUE}═══════════════════════════════════════════${NC}\n"
}

print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

print_info() {
    echo -e "${BLUE}ℹ $1${NC}"
}

# Main script starts here
clear
print_header "🎓 Darib AI - Setup Script"

# Check Node.js
print_info "Checking Node.js installation..."
if ! command -v node &> /dev/null; then
    print_error "Node.js is not installed"
    echo "Please install Node.js from https://nodejs.org/"
    exit 1
fi

NODE_VERSION=$(node -v)
print_success "Node.js found: $NODE_VERSION"

# Check npm
print_info "Checking npm installation..."
if ! command -v npm &> /dev/null; then
    print_error "npm is not installed"
    exit 1
fi

NPM_VERSION=$(npm -v)
print_success "npm found: $NPM_VERSION"

# Check git
print_info "Checking Git installation..."
if ! command -v git &> /dev/null; then
    print_warning "Git is not installed (optional but recommended)"
else
    GIT_VERSION=$(git --version)
    print_success "Git found: $GIT_VERSION"
fi

# Check if we're in the right directory
if [ ! -f "package.json" ]; then
    print_error "package.json not found"
    echo "Please run this script from the darb-ai-app root directory"
    exit 1
fi

print_success "Found package.json"

# Install dependencies
print_header "📦 Installing Dependencies"
print_info "Running: npm install"
npm install

if [ $? -eq 0 ]; then
    print_success "Dependencies installed successfully"
else
    print_error "Failed to install dependencies"
    exit 1
fi

# Check if .env.local exists
print_header "🔐 Environment Configuration"

if [ -f ".env.local" ]; then
    print_warning ".env.local already exists"
    read -p "Do you want to recreate it? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        cp .env.example .env.local
        print_success "Created .env.local from .env.example"
    fi
else
    if [ -f ".env.example" ]; then
        cp .env.example .env.local
        print_success "Created .env.local from .env.example"
    else
        print_warning ".env.example not found, creating .env.local"
        cat > .env.local << EOF
# Google Gemini API Key
# Get from: https://aistudio.google.com/app/apikey
VITE_GEMINI_API_KEY=your_api_key_here
EOF
        print_success "Created .env.local"
    fi
fi

# Ask for API key
print_info "You need to add your Google Gemini API key"
read -p "Do you have your API key ready? (y/n) " -n 1 -r
echo

if [[ $REPLY =~ ^[Yy]$ ]]; then
    read -p "Enter your GEMINI_API_KEY: " API_KEY
    
    # Update .env.local
    if [[ "$OSTYPE" == "darwin"* ]]; then
        # macOS
        sed -i '' "s|VITE_GEMINI_API_KEY=.*|VITE_GEMINI_API_KEY=$API_KEY|" .env.local
    else
        # Linux
        sed -i "s|VITE_GEMINI_API_KEY=.*|VITE_GEMINI_API_KEY=$API_KEY|" .env.local
    fi
    
    print_success "API key added to .env.local"
else
    print_warning "You can get your API key from: https://aistudio.google.com/app/apikey"
    print_info "Update VITE_GEMINI_API_KEY in .env.local later"
fi

# Installation complete
print_header "✨ Setup Complete!"

echo -e "${GREEN}Your development environment is ready!${NC}\n"

echo "📝 Next steps:"
echo "1. Start the development server:"
echo -e "   ${BLUE}npm run dev${NC}"
echo ""
echo "2. Open your browser and go to:"
echo -e "   ${BLUE}http://localhost:3000${NC}"
echo ""
echo "3. Read the documentation:"
echo -e "   ${BLUE}cat QUICKSTART.md${NC}"
echo ""

echo "📚 Useful commands:"
echo -e "   ${BLUE}npm run dev${NC}        - Start development server"
echo -e "   ${BLUE}npm run build${NC}      - Build for production"
echo -e "   ${BLUE}npm run preview${NC}    - Preview production build"
echo -e "   ${BLUE}npm run format${NC}     - Format code"
echo ""

echo "📖 Documentation:"
echo -e "   - ${BLUE}README.md${NC}          - Full documentation"
echo -e "   - ${BLUE}QUICKSTART.md${NC}      - Quick start guide"
echo -e "   - ${BLUE}DEVELOPER.md${NC}       - Developer guide"
echo -e "   - ${BLUE}CONTRIBUTING.md${NC}    - Contributing guide"
echo ""

print_success "Happy coding! 🚀"
