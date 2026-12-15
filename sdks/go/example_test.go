package roamify_test

import (
	"context"
	"errors"
	"fmt"
	"log"

	roamify "github.com/RoamifyHQ/roamify-sdks/sdks/go"
)

// The quick start of the README. It compiles with the tests but is not run (it has no Output comment).
func Example() {
	ctx := context.Background()
	client, err := roamify.New("") // reads ROAMIFY_API_KEY
	if err != nil {
		log.Fatal(err)
	}

	// 1. Packages for Japan.
	packages, err := client.Esims.ListPackages(ctx, &roamify.EsimsListPackagesParams{CountryCode: roamify.PtrString("JP")})
	if err != nil {
		log.Fatal(err)
	}
	destination := packages.GetData().Packages[0]
	pkg := destination.Packages[0]
	fmt.Println(destination.GetCountryName(), pkg.GetPackageId(), pkg.GetPrice())

	// 2. An order with your own referenceId: if you are unsure whether it went through, look it up by that ID
	// instead of sending it again.
	order, err := client.Orders.Create(ctx, roamify.CreateEsimOrderRequest{
		Items:       []roamify.OrderItemInput{{PackageId: pkg.GetPackageId(), Quantity: 1}},
		ReferenceId: roamify.PtrString("my-order-1001"),
	})
	if err != nil {
		var apiErr *roamify.Error
		if errors.As(err, &apiErr) && apiErr.Status == 409 {
			log.Fatalf("not ordered: %s", apiErr.Message) // balance too low, or referenceId already used
		}
		log.Fatal(err)
	}
	fmt.Println(order.Data.GetId(), order.Data.GetStatus())

	// 3. Usage of an eSIM.
	usage, err := client.Esims.GetUsage(ctx, &roamify.EsimsGetUsageParams{Iccid: "8988000000000000001"})
	if err != nil {
		log.Fatal(err)
	}
	fmt.Println(usage.Data.GetRemainingData(), "of", usage.Data.GetAllowedData())
}
