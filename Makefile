IMAGE_NAME ?= fancykali-dotfiles:test
CONTAINER_NAME ?= fancykali-dotfiles
SSH_PORT ?= 2222
SSH_USER ?= demo

.PHONY: build run ssh ssh-tmux test build_test_all predictive-build-test-all act-run act-run-yellow clean

build:
	docker build -t $(IMAGE_NAME) -f docker/fancykali-test/Dockerfile .

run: .tmp/id_ed25519.pub
	docker rm -f $(CONTAINER_NAME) >/dev/null 2>&1 || true
	docker run -d \
		--name $(CONTAINER_NAME) \
		-p $(SSH_PORT):22 \
		-v $(CURDIR)/.tmp/id_ed25519.pub:/tmp/authorized_keys.pub:ro \
		$(IMAGE_NAME) >/dev/null
	sleep 3

.tmp/id_ed25519.pub:
	./scripts/generate_ssh_key.sh

ssh:
	ssh -i .tmp/id_ed25519 \
		-o IdentitiesOnly=yes \
		-o StrictHostKeyChecking=no \
		-o UserKnownHostsFile=.tmp/known_hosts \
		-p $(SSH_PORT) $(SSH_USER)@127.0.0.1

ssh-tmux:
	TERM=xterm-256color ssh -tt -i .tmp/id_ed25519 \
		-o IdentitiesOnly=yes \
		-o StrictHostKeyChecking=no \
		-o UserKnownHostsFile=.tmp/known_hosts \
		-p $(SSH_PORT) $(SSH_USER)@127.0.0.1 \
		'tmux new -A -s main'

test:
	./scripts/test_repo.sh

build_test_all: test

predictive-build-test-all:
	./scripts/predictive_build_test_all.sh

act-run:
	timeout 180s act -W .github/workflows/ci.yml

act-run-yellow:
	timeout 180s act -W .github/workflows/ci.yml || true

clean:
	docker rm -f $(CONTAINER_NAME) >/dev/null 2>&1 || true
	rm -rf .tmp
