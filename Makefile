.PHONY: test lint tf-validate bundle-validate docker-build

test:
	pytest tests/ -v

lint:
	sqlfluff lint src/lakehouse/sql/ --dialect databricks

tf-validate:
	terraform -chdir=infra fmt -check -recursive
	terraform -chdir=infra init -backend=false
	terraform -chdir=infra validate

bundle-validate:
	databricks bundle validate

docker-build:
	docker build -t ai-finops-ingest src/ingestion/
