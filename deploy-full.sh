#!/bin/bash

# ============================================================================
# Full Project Deployment Script for Netlify (Frontend) + Railway (Backend)
# This script deploys your entire Event Booking Management application
# ============================================================================

set -e  # Exit on error

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

PROJECT_ROOT="/home/amar-singh/Desktop/Namaah/Event-Booking-Management"
BACKEND_DIR="$PROJECT_ROOT/Server"
FRONTEND_DIR="$PROJECT_ROOT/Client"

# Configuration
MONGODB_URL="mongodb+srv://namaah:vidyashilp@123@namaah.iiu1nug.mongodb.net/eventdb"
SECRET_KEY="nkjEMHUOOKiaTlgnLSFwvxRQ7mIWOYzu9JM6u-KdyCo"
GOOGLE_CLIENT_ID="947113013769-dsal8c7k52irs6eokfnvl6o1a6v2rvea.apps.googleusercontent.com"

echo -e "${BLUE}"
echo "=================================================================="
echo "  Event Booking Management - Full Deployment Script"
echo "=================================================================="
echo -e "${NC}\n"

# Function to check if command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Function to install Railway CLI
install_railway() {
    if ! command_exists railway; then
        echo -e "${YELLOW}Installing Railway CLI...${NC}"
        curl -fsSL https://railway.app/install.sh | sh
        export PATH="$HOME/.railway/bin:$PATH"
        
        # Add to bashrc for persistence
        if ! grep -q ".railway/bin" ~/.bashrc 2>/dev/null; then
            echo 'export PATH="$HOME/.railway/bin:$PATH"' >> ~/.bashrc
        fi
        
        echo -e "${GREEN}Railway CLI installed!${NC}"
    else
        echo -e "${GREEN}Railway CLI already installed${NC}"
    fi
}

# Function to install Netlify CLI
install_netlify() {
    if ! command_exists netlify; then
        echo -e "${YELLOW}Installing Netlify CLI...${NC}"
        npm install -g netlify-cli
        echo -e "${GREEN}Netlify CLI installed!${NC}"
    else
        echo -e "${GREEN}Netlify CLI already installed${NC}"
    fi
}

# Function to deploy backend
deploy_backend() {
    echo -e "\n${CYAN}=== DEPLOYING BACKEND ===${NC}\n"
    cd "$BACKEND_DIR"
    
    # Check if Railway is logged in
    if ! railway whoami &>/dev/null; then
        echo -e "${YELLOW}Please login to Railway (opens browser)...${NC}"
        railway login
    fi
    
    # Initialize Railway if not already done
    if [ ! -f "$BACKEND_DIR/.railway" ]; then
        echo -e "${YELLOW}Initializing Railway project...${NC}"
        railway init || true
    fi
    
    # Set environment variables
    echo -e "${YELLOW}Setting environment variables...${NC}"
    railway variables set MONGODB_URL="$MONGODB_URL" || railway variables set MONGODB_URL="$MONGODB_URL"
    railway variables set SECRET_KEY="$SECRET_KEY" || railway variables set SECRET_KEY="$SECRET_KEY"
    
    # Deploy
    echo -e "${YELLOW}Deploying backend to Railway...${NC}"
    railway up
    
    # Get backend URL
    echo -e "${YELLOW}Getting backend URL...${NC}"
    sleep 5  # Wait a bit for deployment
    BACKEND_URL=$(railway domain 2>/dev/null || railway status --json 2>/dev/null | grep -o '"domain":"[^"]*"' | head -1 | cut -d'"' -f4 || echo "")
    
    if [ -z "$BACKEND_URL" ]; then
        BACKEND_URL=$(railway status 2>/dev/null | grep -i "domain" | awk '{print $NF}' | head -1 || echo "")
    fi
    
    if [ -z "$BACKEND_URL" ]; then
        echo -e "${YELLOW}Could not get backend URL automatically. Please enter it manually:${NC}"
        read -p "Backend URL: " BACKEND_URL
    fi
    
    echo -e "${GREEN}Backend deployed! URL: ${BACKEND_URL}${NC}"
    echo "$BACKEND_URL" > /tmp/backend_url.txt
}

# Function to update CORS in backend
update_cors() {
    if [ -f /tmp/backend_url.txt ]; then
        BACKEND_URL=$(cat /tmp/backend_url.txt)
        echo -e "${YELLOW}Backend URL saved for CORS update: $BACKEND_URL${NC}"
    fi
}

# Function to deploy frontend
deploy_frontend() {
    echo -e "\n${CYAN}=== DEPLOYING FRONTEND ===${NC}\n"
    cd "$FRONTEND_DIR"
    
    # Install dependencies if needed
    if [ ! -d "node_modules" ]; then
        echo -e "${YELLOW}Installing frontend dependencies...${NC}"
        npm install
    fi
    
    # Build frontend
    echo -e "${YELLOW}Building frontend...${NC}"
    npm run build
    
    if [ ! -d "dist" ]; then
        echo -e "${RED}Build failed! dist folder not found.${NC}"
        exit 1
    fi
    
    echo -e "${GREEN}Frontend built successfully!${NC}"
    
    # Check if Netlify is logged in
    if ! netlify status &>/dev/null; then
        echo -e "${YELLOW}Please login to Netlify (opens browser)...${NC}"
        netlify login
    fi
    
    # Initialize Netlify if not already done
    if [ ! -f "$FRONTEND_DIR/.netlify" ] && [ ! -f "$FRONTEND_DIR/netlify.toml" ]; then
        echo -e "${YELLOW}Initializing Netlify site...${NC}"
        echo -e "${YELLOW}When prompted:${NC}"
        echo -e "  - Select 'Create & configure a new site'"
        echo -e "  - Choose your team"
        echo -e "  - Site name: event-booking-management (or your choice)"
        netlify init || true
    fi
    
    # Get backend URL
    if [ -f /tmp/backend_url.txt ]; then
        BACKEND_URL=$(cat /tmp/backend_url.txt)
    else
        read -p "Enter your backend URL: " BACKEND_URL
    fi
    
    # Set environment variables
    echo -e "${YELLOW}Setting Netlify environment variables...${NC}"
    netlify env:set VITE_API_BASE_URL "$BACKEND_URL" 2>/dev/null || true
    netlify env:set VITE_GOOGLE_CLIENT_ID "$GOOGLE_CLIENT_ID" 2>/dev/null || true
    
    # Deploy to production
    echo -e "${YELLOW}Deploying frontend to Netlify...${NC}"
    netlify deploy --prod
    
    # Get frontend URL
    FRONTEND_URL=$(netlify status --json 2>/dev/null | grep -o '"site_url":"[^"]*"' | cut -d'"' -f4 || netlify status 2>/dev/null | grep -i "url" | head -1 | awk '{print $NF}' || echo "")
    
    if [ -z "$FRONTEND_URL" ]; then
        echo -e "${YELLOW}Please check Netlify dashboard for your site URL${NC}"
    else
        echo -e "${GREEN}Frontend deployed! URL: ${FRONTEND_URL}${NC}"
        echo "$FRONTEND_URL" > /tmp/frontend_url.txt
    fi
}

# Function to update CORS in main.py
update_backend_cors() {
    if [ -f /tmp/frontend_url.txt ]; then
        FRONTEND_URL=$(cat /tmp/frontend_url.txt)
        
        echo -e "\n${CYAN}=== UPDATING CORS ===${NC}\n"
        echo -e "${YELLOW}Updating CORS in Server/main.py with frontend URL...${NC}"
        
        # Backup original file
        cp "$BACKEND_DIR/main.py" "$BACKEND_DIR/main.py.backup"
        
        # Update CORS
        python3 << EOF
import re

file_path = "$BACKEND_DIR/main.py"
frontend_url = "$FRONTEND_URL"

with open(file_path, 'r') as f:
    content = f.read()

# Find the allow_origins line and update it
pattern = r"allow_origins=\[([^\]]+)\]"
match = re.search(pattern, content)

if match:
    origins = match.group(1)
    # Check if frontend URL is already in the list
    if frontend_url not in origins:
        # Add the new URL
        new_origins = origins.rstrip()
        if not new_origins.endswith(',') and origins.strip():
            new_origins += ","
        new_origins += f'\n    "{frontend_url}"'
        content = re.sub(pattern, f"allow_origins=[{new_origins}]", content)
        
        with open(file_path, 'w') as f:
            f.write(content)
        print(f"✓ CORS updated with {frontend_url}")
    else:
        print(f"✓ CORS already includes {frontend_url}")
else:
    print("⚠ Could not find allow_origins in main.py")
EOF
        
        # Redeploy backend
        echo -e "${YELLOW}Redeploying backend with updated CORS...${NC}"
        cd "$BACKEND_DIR"
        railway up
        
        echo -e "${GREEN}CORS updated and backend redeployed!${NC}"
    fi
}

# Main execution
main() {
    echo -e "${YELLOW}Checking prerequisites...${NC}\n"
    
    # Check Node.js
    if ! command_exists npm; then
        echo -e "${RED}Error: npm not found. Please install Node.js first.${NC}"
        exit 1
    fi
    
    # Check Python
    if ! command_exists python3; then
        echo -e "${RED}Error: python3 not found. Please install Python first.${NC}"
        exit 1
    fi
    
    # Install CLIs
    echo -e "${CYAN}=== INSTALLING CLIs ===${NC}\n"
    install_railway
    install_netlify
    
    echo -e "\n${GREEN}All prerequisites ready!${NC}\n"
    
    # Deploy backend
    read -p "Deploy backend to Railway? (y/n): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        deploy_backend
    else
        read -p "Enter existing backend URL: " BACKEND_URL
        echo "$BACKEND_URL" > /tmp/backend_url.txt
    fi
    
    # Deploy frontend
    read -p "Deploy frontend to Netlify? (y/n): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        deploy_frontend
        
        # Update CORS
        if [ -f /tmp/frontend_url.txt ]; then
            read -p "Update CORS and redeploy backend? (y/n): " -n 1 -r
            echo
            if [[ $REPLY =~ ^[Yy]$ ]]; then
                update_backend_cors
            fi
        fi
    fi
    
    # Final summary
    echo -e "\n${BLUE}=================================================================="
    echo -e "  Deployment Summary"
    echo -e "==================================================================${NC}\n"
    
    if [ -f /tmp/backend_url.txt ]; then
        echo -e "${GREEN}Backend URL:${NC} $(cat /tmp/backend_url.txt)"
    fi
    
    if [ -f /tmp/frontend_url.txt ]; then
        echo -e "${GREEN}Frontend URL:${NC} $(cat /tmp/frontend_url.txt)"
        echo -e "\n${CYAN}Your application is live! Share this URL:${NC}"
        echo -e "${GREEN}$(cat /tmp/frontend_url.txt)${NC}"
    fi
    
    echo -e "\n${YELLOW}Next steps:${NC}"
    echo -e "1. Update Google OAuth settings with frontend URL"
    echo -e "2. Test Gmail login on deployed site"
    echo -e "3. Share your frontend URL with others!\n"
    
    # Cleanup
    rm -f /tmp/backend_url.txt /tmp/frontend_url.txt
    
    echo -e "${GREEN}Deployment complete! 🚀${NC}\n"
}

# Run main function
main


