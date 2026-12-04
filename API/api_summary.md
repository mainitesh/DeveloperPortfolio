
# API Interaction Summary

## 1. What is a REST API?

REST API is a way for two applications to communicate with each other using the internet. It allows us to send requests and receive data from a server.

## 2. HTTP Status Codes

| Status Code | Meaning |
|---|---|
| 200 | OK - The request was successful. |
| 404 | Not Found - The requested resource does not exist. |

I tested the GitHub API:
- Valid username returned status code 200.
- Invalid username returned status code 404.

## 3. JSON Data Using jq

I used jq to extract selected information from the GitHub profile JSON file.

Command:

`cat API/github_profile.json | jq '{name: .name, repos: .public_repos, followers: .followers, joined: .created_at}'`

This command extracts the name, public repositories, followers and account creation date.

## 4. JSONPlaceholder API

I fetched sample posts using the JSONPlaceholder API.

Command:

`curl https://jsonplaceholder.typicode.com/posts -o API/sample_posts.json`

The command:

`cat API/sample_posts.json | jq length`

returned **100**, which means the JSON file contains 100 posts.

## 5. Conclusion

I learned how to fetch API data using curl, save JSON responses and filter JSON data using jq.
