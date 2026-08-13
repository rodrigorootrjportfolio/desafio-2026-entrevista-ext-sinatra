VERSION=$(shell cat version)
REPO=rodrigorootrjportifolio
PROJETO=sinatra-desafio-2026-entrevista
TAG=${REPO}/${PROJETO}:${VERSION}
DIR=$(shell pwd -P)
RELEASE=rodrigorootrjportifolio/sinatra-desafio-2026-entrevista-dev:fe389bfc1cdef584d2baca5df9e2398685dca296
## Flask
build:
	@docker build -t ${TAG} .
run:
	@docker run -it -p 8400:4567 ${TAG}
shell:
	@docker run -it -p 8442:4567 --mount type=bind,source=${DIR}/src,target=/app  --entrypoint /bin/bash  ${TAG}
echo:
	@echo ${TAG}	
push:
	@docker push ${TAG}	
shell-release:
	@docker run -it -p 8442:4567 --entrypoint /bin/bash  ${RELEASE}
rmi:
	@docker rmi --force ${RELEASE}	