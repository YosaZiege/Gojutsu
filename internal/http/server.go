package http

import (
	"log"
	"net/http"
)

type Server struct {
	mux *http.ServeMux
}

func NewServer() *Server {
	mux := http.NewServeMux()
	s := &Server{mux: mux}
	s.RegisterRoutes()
	return s
}

func (s *Server) Start() {
	log.Println("Server is up and running")
	http.ListenAndServe(":8080", s.mux)
}
