# AA Computers and Technology (javaWebTechStore)

## Docker
First Clone this Repository and cd to the directory then run the following commands.
```
docker build -t techstore .
docker run -p 8080:8080 -e TECHSTORE_ADMIN_PASSWORD=admin techstore
```
Then open http://localhost:8080/techstore/. The Derby database lives inside the container (`/root/techstoredb`), so it resets when the container is removed. 
If you do want to keep it, add `-v techstore-data:/root/techstoredb` to the `docker run` command.