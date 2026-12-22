package main

import (
	"os"

	"github.com/gorilla/websocket"
)

// A reachable call into a version with GO-2020-0019.
func init() {
	if os.Getenv("PROBE") != "" {
		_, _, _ = (&websocket.Conn{}).ReadMessage()
	}
}
