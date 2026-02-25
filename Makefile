migrateup:
	migrate -path internal/db/migrations -database "postgresql://gojutsu:gojutsu_pass@localhost:5432/gojutsu_db?sslmode=disable" -verbose up
migratedown:
	migrate -path internal/db/migrations -database "postgresql://gojutsu:gojutsu_pass@localhost:5432/gojutsu_db?sslmode=disable" -verbose down
sqlc:
	sqlc generate
test:
	go test -v -cover ./...
force_version: 
	migrate -path internal/db/migrations -database "postgresql://gojutsu:gojutsu_pass@localhost:5432/gojutsu_db?sslmode=disable" force 0
.PHONY: migrateup migratedown test force_version
