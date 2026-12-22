package main

import "testing"

func TestValue(t *testing.T) {
	if value() != 1 {
		t.Fatal("not 1")
	}
}
