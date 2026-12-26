.PHONY: up down logs ps restart shell build fresh push
DOCKER_ID = pavan1299
VERSION = v2
up:
	docker-compose up -d --build
down:
	docker-compose down
logs:
	docker-compose logs -f backend
ps:
	docker-compose ps
restart:
	docker-compose restart backend
shell:
	docker-compose exec backend bash
build:
	docker-compose build
fresh:
	docker-compose down
	docker-compose up -d --build
push:
	docker tag goodreads-backend $(DOCKER_ID)/goodreads-backend:$(VERSION)
	docker tag goodreads-frontend $(DOCKER_ID)/goodreads-frontend:$(VERSION)
	docker push $(DOCKER_ID)/goodreads-backend:$(VERSION)
	docker push $(DOCKER_ID)/goodreads-frontend:$(VERSION)