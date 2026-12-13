SVC_DIR=/etc/init.d

all: build

build:
	docker compose build

up:
	docker compose up

down:
	docker compose down

install:
	REPOSITORY=$(shell pwd) envsubst $$REPOSITORY < llama-server >$(SVC_DIR)/llama-server

uninstall:
	rm $(SVC_DIR)/llama-server

enable:
	rc-update add llama-server default

disable:
	rc-update del llama-server default
