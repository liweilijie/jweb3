SOPS_KEY=~/.age-key.txt

EXCLUDES := -not -path "./.git/*" \
            -not -name ".sops.yaml" \
            -not -name "Makefile" \
            -not -name "README.md" \
            -not -name ".gitignore" \
            -not -name "LICENSE"

encrypt:
	@echo "🔐 Encrypting files..."
	@find . -type f $(EXCLUDES) | while read file; do \
		echo "Encrypting $$file"; \
		sops -e -i $$file || true; \
	done
	@echo "✅ Done: All files encrypted."

decrypt:
	@echo "🔓 Decrypting files..."
	@export SOPS_AGE_KEY_FILE=$(SOPS_KEY); \
	find . -type f $(EXCLUDES) | while read file; do \
		echo "Decrypting $$file"; \
		sops -d -i $$file || true; \
	done
	@echo "✅ Done: All files decrypted."
