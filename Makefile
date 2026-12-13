SVC_DIR=/etc/init.d

USER_HOME := $(or $(SUDO_HOME),$(HOME))

all: build

build:
	docker compose build

up:
	docker compose up

down:
	docker compose down

install:
	REPOSITORY=$(shell pwd) USER_HOME=$(USER_HOME) DOLLAR='$$' envsubst $$REPOSITORY < llama-server >$(SVC_DIR)/llama-server

uninstall:
	rm $(SVC_DIR)/llama-server

enable:
	rc-update add llama-server default

disable:
	rc-update del llama-server default
