# API Summary

## What is a REST API?
A REST API lets one program request data or actions from another over HTTP, using URLs for resources and methods like GET and POST. The server replies with structured data, usually JSON.
(Rewrite this in your own words before submitting.)

## HTTP status codes observed
- **200 OK**: the request succeeded and the server returned the data.
- **404 Not Found**: the requested resource or URL does not exist.

## jq filter used
`jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`
- `{ ... }` builds a new JSON object from selected fields.
- `name:.name` takes the profile's name field and labels it `name`.
- `repos:.public_repos` takes the public repository count.
- `followers:.followers` takes the follower count.
- `joined:.created_at` takes the account creation date.
