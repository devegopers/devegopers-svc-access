test:
	JWT_SECRET=12345 \
	DATABASE_DSN=postgres://devegopers_svc_golden:devegopers_svc_golden@localhost:30018/devegopers_svc_golden?sslmode=disable \
	go test -v --count=1 ./...

start:
	JWT_SECRET=12345 \
	SERVER_ADDRESS=":3000" \
	DATABASE_DSN=postgres://devegopers_svc_golden:devegopers_svc_golden@localhost:30018/devegopers_svc_golden?sslmode=disable \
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