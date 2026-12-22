package version

import "testing"

func TestProbeVacuous(t *testing.T) {
	if 1 != len("a") {
		t.Fatal("not 1")
	}
}
