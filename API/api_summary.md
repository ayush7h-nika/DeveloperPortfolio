# REST API Summary

## What is a REST API?
A REST (Representational State Transfer) API is a web interface that lets client applications communicate with a server over HTTP using standard methods like `GET`, `POST`, `PUT`, and `DELETE`. Resources are identified by clean URLs and exchanged in lightweight formats such as JSON. This stateless design makes integrations simple, scalable, and independent of programming language.

## HTTP Status Codes Observed
- **`200` (OK):** The request succeeded and the server returned the requested data (such as fetching a valid GitHub user profile or JSONPlaceholder posts).
- **`404` (Not Found):** The requested resource or endpoint does not exist at that URL (for example, querying a non-existent GitHub username or invalid resource ID).

## `jq` Filter Breakdown
Filter used:
~~~jq
{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}
~~~
- `{ ... }`: Constructs a new JSON object containing only the selected fields rather than printing the entire API payload.
- `name:.name`: Sets the output key `name` to the value of `.name` from the input JSON.
- `repos:.public_repos`: Maps the input field `.public_repos` to a cleaner output key named `repos`.
- `followers:.followers`: Extracts the `.followers` count from the profile object.
- `joined:.created_at`: Extracts `.created_at` (account creation timestamp) under the key `joined`.
