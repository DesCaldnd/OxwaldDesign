FLUTTER ?= flutter

.PHONY: deps analyze test update-goldens storybook-analyze storybook-test storybook-build-web check clean

deps:
	$(FLUTTER) pub get
	@if [ -f storybook/pubspec.yaml ]; then cd storybook && $(FLUTTER) pub get; fi

analyze:
	$(FLUTTER) analyze

test:
	$(FLUTTER) test

update-goldens:
	$(FLUTTER) test --update-goldens

storybook-analyze:
	cd storybook && $(FLUTTER) analyze

storybook-test:
	cd storybook && $(FLUTTER) test

storybook-build-web:
	cd storybook && $(FLUTTER) build web --release

check: analyze test storybook-analyze storybook-test

clean:
	$(FLUTTER) clean
	@if [ -f storybook/pubspec.yaml ]; then cd storybook && $(FLUTTER) clean; fi
