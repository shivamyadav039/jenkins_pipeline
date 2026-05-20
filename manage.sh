#!/bin/bash

# Jenkins Pipeline Docker Compose Helper Script

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Functions
print_header() {
    echo -e "\n${BLUE}=== $1 ===${NC}\n"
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

# Display menu
show_menu() {
    print_header "Jenkins Pipeline Control"
    echo "1) Start services"
    echo "2) Stop services"
    echo "3) View logs"
    echo "4) View logs (specific service)"
    echo "5) Restart services"
    echo "6) Clean up and reset"
    echo "7) Check service status"
    echo "8) Open Jenkins"
    echo "9) Open SonarQube"
    echo "10) Exit"
    echo ""
    read -p "Select an option (1-10): " choice
}

# Main logic
main() {
    while true; do
        show_menu
        
        case $choice in
            1)
                print_header "Starting Services"
                docker-compose up -d
                print_success "Services started!"
                echo -e "\n${BLUE}Waiting for services to initialize...${NC}"
                sleep 10
                docker-compose ps
                echo -e "\n${GREEN}Jenkins: http://localhost:8080${NC}"
                echo -e "${GREEN}SonarQube: http://localhost:9000${NC}"
                echo -e "${GREEN}PostgreSQL: localhost:5432${NC}\n"
                ;;
            2)
                print_header "Stopping Services"
                docker-compose down
                print_success "Services stopped!"
                ;;
            3)
                print_header "Displaying Logs (Press Ctrl+C to exit)"
                docker-compose logs -f
                ;;
            4)
                echo -e "\n${YELLOW}Available services:${NC}"
                echo "1) jenkins"
                echo "2) sonarqube"
                echo "3) postgres"
                read -p "Select service: " service
                case $service in
                    1) docker-compose logs -f jenkins ;;
                    2) docker-compose logs -f sonarqube ;;
                    3) docker-compose logs -f postgres ;;
                    *) print_error "Invalid option" ;;
                esac
                ;;
            5)
                print_header "Restarting Services"
                docker-compose restart
                print_success "Services restarted!"
                ;;
            6)
                print_header "Clean Up and Reset"
                print_warning "This will remove all containers and volumes!"
                read -p "Are you sure? (yes/no): " confirm
                if [ "$confirm" = "yes" ]; then
                    docker-compose down -v
                    print_success "System cleaned up!"
                else
                    print_warning "Operation cancelled"
                fi
                ;;
            7)
                print_header "Service Status"
                docker-compose ps
                echo ""
                print_header "Health Checks"
                echo "Jenkins: $(curl -s -o /dev/null -w '%{http_code}' http://localhost:8080)"
                echo "SonarQube: $(curl -s -o /dev/null -w '%{http_code}' http://localhost:9000)"
                ;;
            8)
                print_header "Opening Jenkins"
                if command -v open &> /dev/null; then
                    open http://localhost:8080
                elif command -v xdg-open &> /dev/null; then
                    xdg-open http://localhost:8080
                else
                    print_warning "Please open http://localhost:8080 manually"
                fi
                ;;
            9)
                print_header "Opening SonarQube"
                if command -v open &> /dev/null; then
                    open http://localhost:9000
                elif command -v xdg-open &> /dev/null; then
                    xdg-open http://localhost:9000
                else
                    print_warning "Please open http://localhost:9000 manually"
                fi
                ;;
            10)
                print_success "Goodbye!"
                exit 0
                ;;
            *)
                print_error "Invalid option. Please try again."
                ;;
        esac
    done
}

# Run main function
main
