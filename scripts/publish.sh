#!/bin/bash
#!/bin/bash
set -eo pipefail

TAG="${1:-php8.2}"

docker build --build-arg tag=$TAG -t tylerian/nginx-unit:$TAG . \
  && docker push tylerian/nginx-unit:$TAG
