test:
	@echo "  >  Running unit tests"
	go test ./...

test-short-race:
	@echo " > Running short unit tests in race mode"
	go test -short -race ./...

lint-install:
	@which golangci-lint > /dev/null 2>&1 || go install github.com/golangci/golangci-lint/cmd/golangci-lint@latest

run-lint:
	@echo "Running golint"
	golangci-lint run --max-issues-per-linter 0 --max-same-issues 0 --timeout=2m

lint: lint-install run-lint
