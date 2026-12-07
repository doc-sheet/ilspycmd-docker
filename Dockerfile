FROM mcr.microsoft.com/dotnet/nightly/sdk:10.0

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/root/.dotnet/tools

RUN set -xe \
	&& apt-get update -qq \
	&& DEBIAN_FRONTEND=noninteractive apt-get upgrade -y -qq \
	&& dotnet tool install --global ilspycmd --version 11.2.0.10050

VOLUME /ilspy
WORKDIR /ilspy
ENTRYPOINT ["ilspycmd"]
