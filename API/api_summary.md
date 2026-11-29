# API Summary
## What is a REST API?
A REST API allows different applications to communicate with each other over the internet using HTTP requests. It allows us to retrieve or send data in a simple and organized way.
## HTTP Status Codes
- **200 OK:** The request was successful.
- **404 Not Found:** The requested resource could not be found.
## jq Filter Used

```jq
{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}
