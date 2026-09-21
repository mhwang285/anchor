REPO  ?= tch285
IMAGE ?= roounfold
TAG   ?= 3.0.5

build:
	docker build --build-arg ROOUNFOLD_VER=$(TAG) -t $(REPO)/$(IMAGE):$(TAG) .
push:
	docker push $(REPO)/$(IMAGE):$(TAG)
run:
	docker run -it --rm $(REPO)/$(IMAGE):$(TAG)

.PHONY: build push run