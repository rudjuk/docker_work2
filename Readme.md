docker run --rm hello-world

docker run -d --name web -p 8080:80 nginx
docker ps

docker run -d --name nginx-1 nginx
docker run -d --name nginx-2 nginx
...
docker run -d --name nginx-10 nginx


# Зупинка всіх докерів однією командою
docker rm -f $(docker ps -aq)

# Перевірка, що чисто
docker ps -a

