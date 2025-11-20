#!/bin/bash
# Django aliases and functions

# ═══════════════════════════════════════════════════════════════
# DJANGO MANAGE.PY
# ═══════════════════════════════════════════════════════════════

alias dj='python manage.py'
alias djrun='python manage.py runserver'
alias djrun0='python manage.py runserver 0.0.0.0:8000'
alias djshell='python manage.py shell'
alias djshellplus='python manage.py shell_plus'
alias djdbshell='python manage.py dbshell'

# ═══════════════════════════════════════════════════════════════
# DJANGO MIGRATIONS
# ═══════════════════════════════════════════════════════════════

alias djmm='python manage.py makemigrations'
alias djm='python manage.py migrate'
alias djsm='python manage.py showmigrations'
alias djsql='python manage.py sqlmigrate'

# ═══════════════════════════════════════════════════════════════
# DJANGO ADMIN
# ═══════════════════════════════════════════════════════════════

alias djsu='python manage.py createsuperuser'
alias djcsu='python manage.py changepassword'

# ═══════════════════════════════════════════════════════════════
# DJANGO STATIC FILES
# ═══════════════════════════════════════════════════════════════

alias djcstatic='python manage.py collectstatic --noinput'
alias djfstatic='python manage.py findstatic'

# ═══════════════════════════════════════════════════════════════
# DJANGO TESTING
# ═══════════════════════════════════════════════════════════════

alias djtest='python manage.py test'
alias djtestv='python manage.py test --verbosity=2'
alias djtestk='python manage.py test --keepdb'
alias djtestc='python manage.py test --coverage'

# ═══════════════════════════════════════════════════════════════
# DJANGO DATABASE
# ═══════════════════════════════════════════════════════════════

alias djflush='python manage.py flush'
alias djdumpdata='python manage.py dumpdata'
alias djloaddata='python manage.py loaddata'
alias djreset='python manage.py reset_db'

# ═══════════════════════════════════════════════════════════════
# DJANGO MISC
# ═══════════════════════════════════════════════════════════════

alias djcheck='python manage.py check'
alias djvalidate='python manage.py validate'
alias djurls='python manage.py show_urls'
alias djgraph='python manage.py graph_models -a -o models.png'

# ═══════════════════════════════════════════════════════════════
# DJANGO STARTPROJECT/STARTAPP
# ═══════════════════════════════════════════════════════════════

djstart() {
    django-admin startproject "$1" .
}

djapp() {
    python manage.py startapp "$1"
}

# ═══════════════════════════════════════════════════════════════
# DJANGO DEV SERVER
# ═══════════════════════════════════════════════════════════════

djserve() {
    local port=${1:-8000}
    python manage.py runserver "0.0.0.0:$port"
}

# ═══════════════════════════════════════════════════════════════
# DJANGO DATABASE RESET
# ═══════════════════════════════════════════════════════════════

djreset-db() {
    echo "⚠️  This will delete all data and reset migrations!"
    read -p "Are you sure? (yes/no): " confirm
    if [ "$confirm" = "yes" ]; then
        find . -path "*/migrations/*.py" -not -name "__init__.py" -delete
        find . -path "*/migrations/*.pyc" -delete
        rm -f db.sqlite3
        python manage.py makemigrations
        python manage.py migrate
        echo "✅ Database reset complete!"
    else
        echo "❌ Cancelled."
    fi
}

# ═══════════════════════════════════════════════════════════════
# DJANGO CREATE APP WITH STRUCTURE
# ═══════════════════════════════════════════════════════════════

djapp-full() {
    if [ -z "$1" ]; then
        echo "Usage: djapp-full <app_name>"
        return 1
    fi

    python manage.py startapp "$1"
    local app="$1"

    # Create additional files
    mkdir -p "$app/templates/$app"
    mkdir -p "$app/static/$app/css"
    mkdir -p "$app/static/$app/js"
    mkdir -p "$app/management/commands"
    touch "$app/urls.py"
    touch "$app/forms.py"
    touch "$app/serializers.py"
    touch "$app/signals.py"
    touch "$app/management/__init__.py"
    touch "$app/management/commands/__init__.py"

    echo "✅ Created Django app '$app' with extended structure!"
    tree "$app" 2>/dev/null || ls -la "$app"
}

# ═══════════════════════════════════════════════════════════════
# DJANGO REQUIREMENTS
# ═══════════════════════════════════════════════════════════════

djreq() {
    pip freeze > requirements.txt
    echo "✅ requirements.txt updated!"
}

djreq-dev() {
    pip freeze > requirements-dev.txt
    echo "✅ requirements-dev.txt updated!"
}

# ═══════════════════════════════════════════════════════════════
# DJANGO ENVIRONMENT SETUP
# ═══════════════════════════════════════════════════════════════

djsetup() {
    echo "🚀 Setting up Django project..."

    # Create virtual environment
    python3 -m venv .venv
    source .venv/bin/activate

    # Install Django and common packages
    pip install --upgrade pip
    pip install django djangorestframework django-extensions python-decouple

    echo "✅ Django environment ready!"
    echo "Run: djstart <project_name>"
}

# ═══════════════════════════════════════════════════════════════
# DJANGO QUICK TEST
# ═══════════════════════════════════════════════════════════════

djqtest() {
    if [ -z "$1" ]; then
        python manage.py test --failfast --parallel
    else
        python manage.py test "$1" --failfast
    fi
}

# ═══════════════════════════════════════════════════════════════
# DJANGO COVERAGE
# ═══════════════════════════════════════════════════════════════

djcov() {
    coverage run --source='.' manage.py test
    coverage report
    coverage html
    echo "✅ Coverage report generated in htmlcov/"
}
