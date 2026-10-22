# 2. Force delete the broken container and its hidden data (-v)
docker rm -f -v postgres18 

# 3. Run the new container correctly
docker run \
  --name postgres18 \           # Assign container name (use --name, not -name)
  -e POSTGRES_USER=root \       # Set master user (becomes default DB name too)
  -e POSTGRES_PASSWORD=secret \ # Set password
  -e POSTGRES_DB=root \         # Set default database
  -p 5432:5432 \                # Map Mac port 5432 to Container port 5432
  -d \                          # Run detached (in the background)
  postgres:18-alpine            # The Postgres image and version to use

# 4. Enter the database shell (container name MUST go before the command)
docker exec -it postgres18 psql -U root 
