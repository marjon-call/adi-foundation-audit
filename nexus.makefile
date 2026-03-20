.PHONY: build

build: nexus_build_result.yaml

nexus_build_result.yaml:
	@if [ -f nexus_build_result.yaml ]; then \
		echo "nexus_build_result.yaml already exists, skipping build"; \
		exit 0; \
	fi
	git submodule update --init --recursive
	cd l1-contracts && forge build
	@echo 'language: solidity' > nexus_build_result.yaml
	@echo 'build_targets:' >> nexus_build_result.yaml
	@echo '  - l1-contracts' >> nexus_build_result.yaml
	@echo 'installation_script: "git submodule update --init --recursive && cd l1-contracts && forge build"' >> nexus_build_result.yaml
	@echo 'run_test_command: "cd l1-contracts && forge test --no-match-path *integration*"' >> nexus_build_result.yaml
	@echo 'developer_note: "Multi-project monorepo (l1-contracts, l2-contracts, da-contracts). l1-contracts is the primary build target with forge-std and all dependencies. l2-contracts and da-contracts compile as part of l1-contracts via remappings. ZKsync-specific foundry config warnings are expected and harmless."' >> nexus_build_result.yaml
	@echo 'blocking_error: ""' >> nexus_build_result.yaml
	@echo "Build complete. nexus_build_result.yaml created."
