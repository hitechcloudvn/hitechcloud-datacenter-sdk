// Example: credentials come from HITECHCLOUD_TOKEN.
package main

import (
	"context"
	"fmt"
	"log"

	datacenter "github.com/hitechcloudvn/hitechcloud-datacenter-sdk/go"
)

func main() {
	client, err := datacenter.NewClient(datacenter.Options{})
	if err != nil {
		log.Fatal(err)
	}
	result, err := client.Services.Service(context.Background())
	if err != nil {
		log.Fatal(err)
	}
	fmt.Println(result)
}
