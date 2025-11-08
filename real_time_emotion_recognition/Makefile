# Makefile for Real-time Emotion Recognition
# Cross-platform commands for development

.PHONY: help install run run-ui test lint format clean docker-build docker-run

help:
	@echo "Real-time Emotion Recognition - Available Commands:"
	@echo ""
	@echo "  make install       - Install dependencies"
	@echo "  make run          - Run CLI application"
	@echo "  make run-ui       - Run Streamlit UI"
	@echo "  make test         - Run tests"
	@echo "  make lint         - Run linters"
	@echo "  make format       - Format code"
	@echo "  make clean        - Clean generated files"
	@echo "  make docker-build - Build Docker image"
	@echo "  make docker-run   - Run in Docker"
	@echo ""

install:
	pip install --upgrade pip
	pip install -r requirements.txt

run:
	python main.py --fps --draw-box --emoji

run-ui:
	streamlit run app.py

test:
	pytest tests/ -v --cov=. --cov-report=html --cov-report=term

lint:
	flake8 . --count --select=E9,F63,F7,F82 --show-source --statistics
	flake8 . --count --exit-zero --max-complexity=10 --max-line-length=127 --statistics

format:
	black *.py tests/*.py
	isort *.py tests/*.py

clean:
	rm -rf __pycache__ .pytest_cache .coverage htmlcov *.pyc tests/__pycache__
	rm -rf logs/* shots/* exports/*

docker-build:
	docker build -t emotion-recognition:latest .

docker-run:
	docker run -p 8501:8501 --device=/dev/video0 emotion-recognition:latest
