test:
	JWT_SECRET=12345 \
	go test -v --count=1 ./...

start:
	JWT_SECRET=12345 \
	SERVER_ADDRESS=":3000" \
	DATABASE_DSN=postgres://postgres:postgres@localhost:5433/service_credentials?sslmode=disable \
	go run cmd/grpc/main.go

git-hook:
	cp etc/pre-commit .git/hooks/pre-commit
	chmod +x .git/hooks/pre-commit

proto:
	cd internal/infrastructure/proto && \
	protoc \
		--go_out=../gapi --go_opt=paths=source_relative \
		--go-grpc_out=../gapi --go-grpc_opt=paths=source_relative \
		model.proto

database-start:
	docker compose -f etc/docker-compose-local.yaml up -d

database-stop:
	docker compose -f etc/docker-compose-local.yaml down -v