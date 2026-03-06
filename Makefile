IMAGE  := csvify
PORT   := 3012

.PHONY: build run stop clean

build:
	podman build -t $(IMAGE) .

run: build
	podman stop $(IMAGE) 2>/dev/null || true
	podman run --rm -d --name $(IMAGE) -p $(PORT):80 $(IMAGE)
	@echo "Running at http://localhost:$(PORT)"

stop:
	podman stop $(IMAGE) 2>/dev/null || true

clean:
	podman stop $(IMAGE) 2>/dev/null || true
	podman rmi $(IMAGE) 2>/dev/null || true
