# API Interaction Summary

## What is a REST API?

A REST API is a way for software applications to exchange information over HTTP using a consistent set of resource-oriented URLs. A client sends a request to an endpoint, and the server returns a response, often in JSON format.

## HTTP status codes

- **200 OK:** The request was successful and the server returned the requested response.
- **404 Not Found:** The server could not find the requested resource at that URL.

## GitHub profile API

Endpoint:

```text
https://api.github.com/users/kartiksin
```

Fetch command:

```bash
curl -fL https://api.github.com/users/kartiksin -o API/github_profile.json
```

Extract the required fields:

```bash
jq '{name: .name, repos: .public_repos, followers: .followers, joined: .created_at}' API/github_profile.json
```

- `.name` selects the profile's display name.
- `.public_repos` selects the number of public repositories.
- `.followers` selects the follower count.
- `.created_at` selects the account creation timestamp.
- `{name: ..., repos: ...}` builds a smaller JSON object with clearer output labels.

## JSONPlaceholder API

Endpoint:

```text
https://jsonplaceholder.typicode.com/posts
```

Fetch and count:

```bash
curl -fL https://jsonplaceholder.typicode.com/posts -o API/sample_posts.json
jq 'length' API/sample_posts.json
```

JSONPlaceholder is a public test API that supplies sample post data for development and practice.

## Observed response codes and evidence

When the commands are run successfully, record the HTTP status codes shown by:

```bash
curl -s -o /dev/null -w '%{http_code}\n' https://api.github.com/users/kartiksin
curl -s -o /dev/null -w '%{http_code}\n' https://jsonplaceholder.typicode.com/posts
```

Add the actual observed codes and screenshots to the submission evidence. Do not claim a status code that you did not observe.
