#!/bin/bash

echo "Initializing Project..."

echo "Creating folders for data..."
mkdir -p data/
cd ./data/
mkdir -p ./logs/ingestion/
mkdir -p ./raw/api-calls/
mkdir -p ./raw/csv/
mkdir -p ./logs/preprocess/
mkdir -p ./pre-processed/cleaned
mkdir -p ./distributions/
cd ..

echo "Setting up virtual env..."
poetry shell
poetry install
poetry add --group dev jupyter


echo "Estimating Data Distributions for Data Augmentation..."
poetry run jupyter nbconvert --execute --inplace notebooks/distributions_estimation.ipynb
