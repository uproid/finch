FROM uproid/finch:latest AS build
WORKDIR /www/finch

COPY pubspec.yaml ./
RUN dart pub get --no-offline
COPY example/pubspec.yaml ./example/

# Change finch path to local package in example/pubspec.yaml
RUN sed -i 's/finch: ^/finch: #^/' ./example/pubspec.yaml
RUN sed -i 's/# path: ..\//path: ..\//' ./example/pubspec.yaml
RUN dart pub get --directory=./example --no-offline

COPY lib/ ./lib/
COPY bin/ ./bin/

RUN dart pub global activate --source path . --overwrite

EXPOSE 8085 8181

CMD ["finch", "serve", "-p", "/www/finch/example/lib/watcher.dart", "--args=\"migrate:mysql --init --and migrate:sqlite --init\""]