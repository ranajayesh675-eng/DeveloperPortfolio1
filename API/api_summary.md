# API Interaction Summary

## What is a REST API?

A REST API is a way for applications to communicate
with each other over the internet. It uses HTTP methods
to request and exchange data.

## HTTP Status Codes

- 200: The request was successful.
- 404: The requested resource was not found.

## GitHub API

The GitHub API was used to fetch public profile information.

The jq filter used was:

{
  name: .name,
  repos: .public_repos,
  followers: .followers,
  joined: .created_at
}

Explanation:

- .name extracts the GitHub user's name.
- .public_repos extracts public repository count.
- .followers extracts follower count.
- .created_at extracts account creation date.

## JSONPlaceholder API

The JSONPlaceholder API was used to fetch sample posts.

The jq length command was used to count the posts.
