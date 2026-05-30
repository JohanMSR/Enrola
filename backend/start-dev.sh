#!/bin/bash
set -e

echo "🚀 Starting Referral Program Backend (development)..."

echo "📦 Running database migrations..."
if flask db upgrade; then
    echo "✅ Migrations applied"
else
    echo "⚠️  Migrations skipped (first run or no revision files yet)"
fi

echo "📦 Initializing database..."
python3 init_db.py

if [ "${CREATE_TEST_DATA}" = "true" ]; then
    echo "🌱 Seeding test data..."
    python3 create_test_data.py
    echo "✅ Test data ready"
else
    echo "ℹ️  Skipping test data (set CREATE_TEST_DATA=true in .env for demo clients)"
fi

echo "🌐 Starting Flask development server (hot reload)..."
exec python3 run.py
