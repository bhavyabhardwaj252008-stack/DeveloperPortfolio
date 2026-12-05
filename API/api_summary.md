# API Summary

## What is a REST API?
A REST API is a way for one program to ask another program for data over theinternet using normal web (HTTP) requests. Every piece of data has it's own URL, and I use a method like GET to fetch it, and the server usually sends it back as JSON. In this lab I used it to pull my GitHub profile from api.github.com and a list of sample posts from JSONPlaceholder.

## HTTP status codes observed
- **200 OK**: the request worked and the server returned the data (my GitHub profile and the posts).
- **404 Not Found**: the resource doesn't exist, for example a username that isn't on GitHub.

## jq filter used
`jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`

- The curly braces build a new JSON object from only the fields I choose.
- `name:.name` reads the `name` field of the input and stores it under the key `name`.
- `repos:.public_repos`, `followers:.followers` and `joined:.created_at` do the same, renaming the keys on the way.
- `jq length` on the posts file returns how many items are in the array (100).
