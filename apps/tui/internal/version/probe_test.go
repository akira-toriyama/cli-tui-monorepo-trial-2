package version

import "testing"

func TestProbeBites(t *testing.T) {
	if ProbeValue() != 1 {
		t.Fatal("not 1")
	}
}
