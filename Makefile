.PHONY: init dev staging prod qa test android-apk android-aab ios-ipa

init:
	./scripts/bootstrap.sh

dev:
	./scripts/run_dev.sh

staging:
	./scripts/run_staging.sh

prod:
	./scripts/run_prod.sh

qa:
	./scripts/quality_gate.sh

test:
	flutter test

android-apk:
	./scripts/build_android.sh dev apk

android-aab:
	./scripts/build_android.sh prod appbundle

ios-ipa:
	./scripts/build_ios.sh prod
