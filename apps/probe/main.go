// Command probe is an empty third line: it exists to be released.
package main

import "fmt"

var version = "dev"

func main() { fmt.Println("probe " + version) }
