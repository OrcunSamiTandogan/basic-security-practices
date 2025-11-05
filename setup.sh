#!/bin/bash
# VPS Security Framework - Main Setup Script
# Based on Alican Kiraz methodologies

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Get script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Default values
INTERACTIVE=false
STACK=""
MONGODB_AUTH=false
NGINX_HEADERS=false
RATE_LIMITING=false
INPUT_VALIDATION=false
INSTALL_SCANNING=false
SETUP_CICD=false
FIREWALL=false
LOGGING=false

# Helper functions
print_green() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_yellow() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

print_red() {
    echo -e "${RED}✗ $1${NC}"
}

print_header() {
    echo ""
    echo "═══════════════════════════════════════════════"
    echo "  $1"
    echo "═══════════════════════════════════════════════"
    echo ""
}

# Usage function
usage() {
    cat << EOF
VPS Security Framework - Automated Security Setup

Usage: $0 [OPTIONS]

Options:
    --interactive           Interactive mode (prompts for each option)
    --stack STACK           Tech stack (nextjs-fastapi, vue-fastapi, express, etc.)
    --mongodb-auth          Enable MongoDB authentication
    --nginx-headers         Configure Nginx security headers
    --rate-limiting         Implement rate limiting
    --input-validation      Install input validation libraries
    --scanning              Setup security scanning tools
    --cicd                  Setup CI/CD security pipeline
    --firewall              Configure UFW firewall
    --logging               Setup security logging
    --all                   Enable all security features
    --help                  Show this help message

Examples:
    # Interactive mode
    $0 --interactive

    # Quick setup for Next.js + FastAPI
    $0 --stack nextjs-fastapi --mongodb-auth --nginx-headers --rate-limiting

    # Full security setup
    $0 --all --stack vue-fastapi

    # Individual components
    $0 --mongodb-auth --nginx-headers

EOF
    exit 1
}

# Parse arguments
parse_args() {
    while [[ $# -gt 0 ]]; do
        case $1 in
            --interactive)
                INTERACTIVE=true
                shift
                ;;
            --stack)
                STACK="$2"
                shift 2
                ;;
            --mongodb-auth)
                MONGODB_AUTH=true
                shift
                ;;
            --nginx-headers)
                NGINX_HEADERS=true
                shift
                ;;
            --rate-limiting)
                RATE_LIMITING=true
                shift
                ;;
            --input-validation)
                INPUT_VALIDATION=true
                shift
                ;;
            --scanning)
                INSTALL_SCANNING=true
                shift
                ;;
            --cicd)
                SETUP_CICD=true
                shift
                ;;
            --firewall)
                FIREWALL=true
                shift
                ;;
            --logging)
                LOGGING=true
                shift
                ;;
            --all)
                MONGODB_AUTH=true
                NGINX_HEADERS=true
                RATE_LIMITING=true
                INPUT_VALIDATION=true
                INSTALL_SCANNING=true
                SETUP_CICD=true
                FIREWALL=true
                LOGGING=true
                shift
                ;;
            --help)
                usage
                ;;
            *)
                print_red "Unknown option: $1"
                usage
                ;;
        esac
    done
}

# Interactive mode
run_interactive() {
    print_header "VPS Security Framework - Interactive Setup"
    
    echo "Select your tech stack:"
    echo "1) Next.js + FastAPI + MongoDB"
    echo "2) Vue.js + FastAPI + MongoDB"
    echo "3) Express.js + MongoDB"
    echo "4) React + Node.js + PostgreSQL"
    echo "5) Custom"
    read -p "Enter choice [1-5]: " stack_choice
    
    case $stack_choice in
        1) STACK="nextjs-fastapi" ;;
        2) STACK="vue-fastapi" ;;
        3) STACK="express" ;;
        4) STACK="react-nodejs" ;;
        5) STACK="custom" ;;
        *) print_red "Invalid choice"; exit 1 ;;
    esac
    
    echo ""
    echo "Select security features to install (y/n):"
    
    read -p "MongoDB authentication? [y/N]: " choice
    [[ "$choice" == "y" || "$choice" == "Y" ]] && MONGODB_AUTH=true
    
    read -p "Nginx security headers? [y/N]: " choice
    [[ "$choice" == "y" || "$choice" == "Y" ]] && NGINX_HEADERS=true
    
    read -p "Rate limiting? [y/N]: " choice
    [[ "$choice" == "y" || "$choice" == "Y" ]] && RATE_LIMITING=true
    
    read -p "Input validation libraries? [y/N]: " choice
    [[ "$choice" == "y" || "$choice" == "Y" ]] && INPUT_VALIDATION=true
    
    read -p "Security scanning tools (OWASP ZAP)? [y/N]: " choice
    [[ "$choice" == "y" || "$choice" == "Y" ]] && INSTALL_SCANNING=true
    
    read -p "CI/CD security pipeline? [y/N]: " choice
    [[ "$choice" == "y" || "$choice" == "Y" ]] && SETUP_CICD=true
    
    read -p "UFW firewall configuration? [y/N]: " choice
    [[ "$choice" == "y" || "$choice" == "Y" ]] && FIREWALL=true
    
    read -p "Security logging? [y/N]: " choice
    [[ "$choice" == "y" || "$choice" == "Y" ]] && LOGGING=true
}

# Check prerequisites
check_prerequisites() {
    print_header "Checking Prerequisites"
    
    # Check if running as root or with sudo
    if [[ $EUID -ne 0 ]] && ! sudo -n true 2>/dev/null; then
        print_yellow "This script requires sudo privileges"
        print_yellow "You may be prompted for your password"
    fi
    
    # Check OS
    if [[ ! -f /etc/os-release ]]; then
        print_red "Cannot detect OS. This script supports Ubuntu/Debian only."
        exit 1
    fi
    
    source /etc/os-release
    if [[ "$ID" != "ubuntu" && "$ID" != "debian" ]]; then
        print_yellow "This script is designed for Ubuntu/Debian"
        print_yellow "Detected: $PRETTY_NAME"
        read -p "Continue anyway? [y/N]: " choice
        [[ "$choice" != "y" && "$choice" != "Y" ]] && exit 1
    fi
    
    print_green "OS: $PRETTY_NAME"
    
    # Check for git
    if command -v git &> /dev/null; then
        print_green "Git: $(git --version)"
    else
        print_red "Git not found. Installing..."
        sudo apt-get update && sudo apt-get install -y git
    fi
    
    # Check disk space
    available_space=$(df -BG / | tail -1 | awk '{print $4}' | sed 's/G//')
    if (( available_space < 10 )); then
        print_yellow "Low disk space: ${available_space}GB available"
        print_yellow "Recommended: 10GB+ for security tools"
    else
        print_green "Disk space: ${available_space}GB available"
    fi
    
    # Check RAM
    total_ram=$(free -g | awk '/^Mem:/{print $2}')
    if (( total_ram < 2 )); then
        print_yellow "Low RAM: ${total_ram}GB total"
        print_yellow "Some scanning tools may run slowly"
    else
        print_green "RAM: ${total_ram}GB total"
    fi
    
    echo ""
}

# Summary of what will be done
show_summary() {
    print_header "Installation Summary"
    
    echo "Tech Stack: ${STACK:-Not specified}"
    echo ""
    echo "Security Features to Install:"
    
    [[ "$MONGODB_AUTH" == true ]] && echo "  ✓ MongoDB Authentication"
    [[ "$NGINX_HEADERS" == true ]] && echo "  ✓ Nginx Security Headers"
    [[ "$RATE_LIMITING" == true ]] && echo "  ✓ Rate Limiting"
    [[ "$INPUT_VALIDATION" == true ]] && echo "  ✓ Input Validation"
    [[ "$INSTALL_SCANNING" == true ]] && echo "  ✓ Security Scanning Tools"
    [[ "$SETUP_CICD" == true ]] && echo "  ✓ CI/CD Security Pipeline"
    [[ "$FIREWALL" == true ]] && echo "  ✓ UFW Firewall"
    [[ "$LOGGING" == true ]] && echo "  ✓ Security Logging"
    
    echo ""
    read -p "Proceed with installation? [y/N]: " choice
    [[ "$choice" != "y" && "$choice" != "Y" ]] && exit 0
}

# Run individual setup scripts
run_setup_scripts() {
    print_header "Running Setup Scripts"
    
    if [[ "$MONGODB_AUTH" == true ]]; then
        print_yellow "Setting up MongoDB authentication..."
        bash "$SCRIPT_DIR/scripts/mongodb-auth.sh" || print_red "MongoDB auth setup failed"
    fi
    
    if [[ "$NGINX_HEADERS" == true ]]; then
        print_yellow "Configuring Nginx security headers..."
        bash "$SCRIPT_DIR/scripts/nginx-headers.sh" || print_red "Nginx headers setup failed"
    fi
    
    if [[ "$RATE_LIMITING" == true ]]; then
        print_yellow "Setting up rate limiting..."
        bash "$SCRIPT_DIR/scripts/rate-limiting.sh" --stack "$STACK" || print_red "Rate limiting setup failed"
    fi
    
    if [[ "$INPUT_VALIDATION" == true ]]; then
        print_yellow "Installing input validation libraries..."
        bash "$SCRIPT_DIR/scripts/install-validators.sh" --stack "$STACK" || print_red "Validator installation failed"
    fi
    
    if [[ "$INSTALL_SCANNING" == true ]]; then
        print_yellow "Installing security scanning tools..."
        bash "$SCRIPT_DIR/scripts/setup-scanning.sh" || print_red "Scanning tools installation failed"
    fi
    
    if [[ "$SETUP_CICD" == true ]]; then
        print_yellow "Setting up CI/CD security pipeline..."
        bash "$SCRIPT_DIR/scripts/setup-cicd.sh" --stack "$STACK" || print_red "CI/CD setup failed"
    fi
    
    if [[ "$FIREWALL" == true ]]; then
        print_yellow "Configuring UFW firewall..."
        bash "$SCRIPT_DIR/scripts/firewall-setup.sh" || print_red "Firewall setup failed"
    fi
    
    if [[ "$LOGGING" == true ]]; then
        print_yellow "Setting up security logging..."
        bash "$SCRIPT_DIR/scripts/logging-setup.sh" --stack "$STACK" || print_red "Logging setup failed"
    fi
}

# Main function
main() {
    clear
    echo "╔═══════════════════════════════════════════════════════╗"
    echo "║       VPS Security Framework - Automated Setup        ║"
    echo "║   Based on Alican Kiraz & OWASP Methodologies        ║"
    echo "╚═══════════════════════════════════════════════════════╝"
    echo ""
    
    # Parse command line arguments
    parse_args "$@"
    
    # Run interactive mode if requested
    if [[ "$INTERACTIVE" == true ]]; then
        run_interactive
    fi
    
    # If no options selected, show usage
    if [[ "$MONGODB_AUTH" == false && "$NGINX_HEADERS" == false && \
          "$RATE_LIMITING" == false && "$INPUT_VALIDATION" == false && \
          "$INSTALL_SCANNING" == false && "$SETUP_CICD" == false && \
          "$FIREWALL" == false && "$LOGGING" == false ]]; then
        print_yellow "No security features selected"
        usage
    fi
    
    # Check prerequisites
    check_prerequisites
    
    # Show summary and get confirmation
    show_summary
    
    # Run setup scripts
    run_setup_scripts
    
    # Completion message
    print_header "Setup Complete!"
    
    echo "Security framework has been installed successfully."
    echo ""
    echo "Next steps:"
    echo "  1. Review the configuration files in $SCRIPT_DIR/configs/"
    echo "  2. Check the checklists in $SCRIPT_DIR/checklists/"
    echo "  3. Run security scans: ./scripts/run-scan.sh"
    echo "  4. Review logs: tail -f /var/log/security.log"
    echo ""
    echo "Documentation: $SCRIPT_DIR/docs/"
    echo ""
    print_green "Thank you for securing your VPS!"
}

# Run main function
main "$@"
