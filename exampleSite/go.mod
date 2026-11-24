module github.com/puinoib/hugo-gumdrop/exampleSite

go 1.20

require github.com/puinoib/hugo-gumdrop v0.0.0

// The theme lives one directory up in this repository. Pointing the module at
// the local checkout keeps `hugo server` working with no network access and
// with no assumption about what the checkout folder is called.
replace github.com/puinoib/hugo-gumdrop => ../
