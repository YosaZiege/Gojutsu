package main

import "github.com/YosaZiege/gojutsu/internal/http"

func main() {
	server := http.NewServer()
	server.Start()
}
