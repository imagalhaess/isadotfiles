#!/bin/bash
# Docker aliases

# ═══════════════════════════════════════════════════════════════
# DOCKER BASICS
# ═══════════════════════════════════════════════════════════════

alias d='docker'
alias dps='docker ps'
alias dpsa='docker ps -a'
alias di='docker images'
alias drm='docker rm'
alias drmi='docker rmi'
alias dexec='docker exec -it'
alias dlog='docker logs'
alias dlogf='docker logs -f'
alias dinspect='docker inspect'
alias dstop='docker stop'
alias dstart='docker start'
alias drestart='docker restart'

# ═══════════════════════════════════════════════════════════════
# DOCKER COMPOSE
# ═══════════════════════════════════════════════════════════════

alias dc='docker-compose'
alias dcu='docker-compose up'
alias dcud='docker-compose up -d'
alias dcd='docker-compose down'
alias dcb='docker-compose build'
alias dcr='docker-compose restart'
alias dcl='docker-compose logs'
alias dclf='docker-compose logs -f'
alias dce='docker-compose exec'
alias dcps='docker-compose ps'
alias dcpull='docker-compose pull'
alias dcstart='docker-compose start'
alias dcstop='docker-compose stop'

# ═══════════════════════════════════════════════════════════════
# DOCKER CLEANUP
# ═══════════════════════════════════════════════════════════════

# Remove all stopped containers
alias dclean='docker container prune -f'

# Remove all unused images
alias dclean-images='docker image prune -a -f'

# Remove all unused volumes
alias dclean-volumes='docker volume prune -f'

# Remove all unused networks
alias dclean-networks='docker network prune -f'

# Remove everything unused
alias dclean-all='docker system prune -a --volumes -f'

# Stop and remove all containers
alias dstop-all='docker stop $(docker ps -aq)'
alias drm-all='docker rm $(docker ps -aq)'

# ═══════════════════════════════════════════════════════════════
# DOCKER FUNCTIONS
# ═══════════════════════════════════════════════════════════════

# Enter a running container
denter() {
    docker exec -it "$1" /bin/bash || docker exec -it "$1" /bin/sh
}

# Get IP address of a container
dip() {
    docker inspect --format '{{ .NetworkSettings.IPAddress }}' "$1"
}

# Show docker disk usage
ddisk() {
    echo "═══════════════════════════════════════"
    echo "       DOCKER DISK USAGE"
    echo "═══════════════════════════════════════"
    docker system df
    echo ""
    echo "Detailed:"
    docker system df -v
}

# Quick docker-compose up with build
dcub() {
    docker-compose up -d --build "$@"
}

# Docker-compose down and remove volumes
dcdv() {
    docker-compose down -v
}

# Restart a specific service in docker-compose
dcrs() {
    docker-compose restart "$1"
}

# View logs of a specific service
dclog() {
    docker-compose logs -f "$1"
}

# Execute command in running service
dcrun() {
    local service=$1
    shift
    docker-compose exec "$service" "$@"
}

# ═══════════════════════════════════════════════════════════════
# DOCKER DJANGO SPECIFIC
# ═══════════════════════════════════════════════════════════════

# Django manage.py through docker-compose
dcmng() {
    docker-compose exec web python manage.py "$@"
}

# Django shell through docker-compose
dcshell() {
    docker-compose exec web python manage.py shell
}

# Django migrations through docker-compose
dcmigrate() {
    docker-compose exec web python manage.py migrate
}

dcmakemigrations() {
    docker-compose exec web python manage.py makemigrations
}

# Django tests through docker-compose
dctest() {
    docker-compose exec web python manage.py test "$@"
}

# Django create superuser through docker-compose
dcsu() {
    docker-compose exec web python manage.py createsuperuser
}

# ═══════════════════════════════════════════════════════════════
# DOCKER DATABASE ACCESS
# ═══════════════════════════════════════════════════════════════

# PostgreSQL shell via docker-compose
dcpsql() {
    docker-compose exec db psql -U postgres
}

# MySQL shell via docker-compose
dcmysql() {
    docker-compose exec db mysql -uroot -p
}

# Redis CLI via docker-compose
dcredis() {
    docker-compose exec redis redis-cli
}
