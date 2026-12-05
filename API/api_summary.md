# API Interaction Summary

## 1. What is a REST API?

A REST API allows two applications to communicate over the internet using HTTP requests. It helps applications exchange data in formats such as JSON.

## 2. HTTP Status Codes

- **200 OK:** The request was successful and the server returned the requested data.
- **404 Not Found:** The requested resource could not be found on the server.

## 3. jq Filter Used

```bash
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

- `name:.name` – Extracts the GitHub user's name.
- `repos:.public_repos` – Extracts the number of public repositories.
- `followers:.followers` – Extracts the follower count.
- `joined:.created_at` – Extracts the account creation date.

## 4. API Sources

- GitHub User API: https://api.github.com/users/karthikumm
- JSONPlaceholder Posts API: https://jsonplaceholder.typicode.com/posts

The JSONPlaceholder API returned 100 posts.