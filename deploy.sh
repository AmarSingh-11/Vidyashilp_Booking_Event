#!/bin/bash

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

PROJECT_ROOT="/home/amar-singh/Desktop/Namaah/Event-Booking-Management"

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}  Event Booking Management Deployment${NC}"
echo -e "${BLUE}========================================${NC}\n"

# Check if Netlify CLI is installed
if ! command -v netlify &> /dev/null; then
    echo -e "${YELLOW}Netlify CLI not found. Installing...${NC}"
    npm install -g netlify-cli
fi

# Check if Railway CLI is installed (optional)
if ! command -v railway &> /dev/null; then
    echo -e "${YELLOW}Railway CLI not found. Install it with:${NC}"
    echo -e "${YELLOW}curl -fsSL https://railway.app/install.sh | sh${NC}\n"
fi

# Step 1: Deploy Backend
echo -e "${GREEN}[1/3] Deploying Backend...${NC}"
cd "$PROJECT_ROOT/Server"

read -p "Do you want to deploy backend? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    if command -v railway &> /dev/null; then
        echo -e "${YELLOW}Deploying to Railway...${NC}"
        railway up
        BACKEND_URL=$(railway domain 2>/dev/null)
        echo -e "${GREEN}Backend deployed! URL: $BACKEND_URL${NC}"
    else
        echo -e "${RED}Railway CLI not found. Please deploy backend manually or install Railway CLI.${NC}"
        read -p "Enter your backend URL (or press Enter to skip): " BACKEND_URL
    fi
else
    read -p "Enter your existing backend URL: " BACKEND_URL
fi

# Step 2: Build Frontend
echo -e "\n${GREEN}[2/3] Building Frontend...${NC}"
cd "$PROJECT_ROOT/Client"

if [ ! -d "node_modules" ]; then
    echo -e "${YELLOW}Installing dependencies...${NC}"
    npm install
fi

echo -e "${YELLOW}Building production bundle...${NC}"
npm run build

if [ $? -ne 0 ]; then
    echo -e "${RED}Build failed! Please fix errors and try again.${NC}"
    exit 1
fi

echo -e "${GREEN}Frontend built successfully!${NC}"

# Step 3: Deploy Frontend to Netlify
echo -e "\n${GREEN}[3/3] Deploying Frontend to Netlify...${NC}"

read -p "Do you want to deploy to Netlify? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    # Check if logged in
    if ! netlify status &> /dev/null; then
        echo -e "${YELLOW}Please login to Netlify...${NC}"
        netlify login
    fi
    
    # Initialize if not already done
    if [ ! -f "netlify.toml" ]; then
        echo -e "${YELLOW}Initializing Netlify...${NC}"
        netlify init
    fi
    
    # Set environment variables if backend URL is provided
    if [ ! -z "$BACKEND_URL" ]; then
        echo -e "${YELLOW}Setting environment variables...${NC}"
        netlify env:set VITE_API_BASE_URL "$BACKEND_URL"
        netlify env:set VITE_GOOGLE_CLIENT_ID "947113013769-dsal8c7k52irs6eokfnvl6o1a6v2rvea.apps.googleusercontent.com"
    fi
    
    # Deploy
    echo -e "${YELLOW}Deploying to Netlify...${NC}"
    netlify deploy --prod
    
    if [ $? -eq 0 ]; then
        FRONTEND_URL=$(netlify status --json 2>/dev/null | grep -o '"site_url":"[^"]*"' | cut -d'"' -f4 || echo "")
        echo -e "\n${GREEN}========================================${NC}"
        echo -e "${GREEN}  Deployment Successful!${NC}"
        echo -e "${GREEN}========================================${NC}"
        echo -e "${GREEN}Frontend URL: $FRONTEND_URL${NC}"
        if [ ! -z "$BACKEND_URL" ]; then
            echo -e "${GREEN}Backend URL: $BACKEND_URL${NC}"
        fi
        echo -e "\n${YELLOW}Don't forget to:${NC}"
        echo -e "1. Update CORS in Server/main.py with frontend URL"
        echo -e "2. Update Google OAuth settings with frontend URL"
        echo -e "3. Test Gmail login on deployed site"
    fi
else
    echo -e "${YELLOW}Skipping Netlify deployment.${NC}"
    echo -e "${YELLOW}To deploy manually, run:${NC}"
    echo -e "  cd Client && netlify deploy --prod"
fi

echo -e "\n${BLUE}========================================${NC}"
echo -e "${BLUE}  Deployment Process Complete!${NC}"
echo -e "${BLUE}========================================${NC}\n"


