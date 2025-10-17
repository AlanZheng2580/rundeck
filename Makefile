# 預設指令
.DEFAULT_GOAL := help

.PHONY: help
help:  ## 顯示所有可用指令
	@grep -h -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | \
	awk 'BEGIN {FS = ":.*?## "}; {printf "🛠  \033[36m%-22s\033[0m %s\n", $$1, $$2}'

# --- Docker Lifecycle --- #
up: ## 啟動所有服務 (含重建 image)
	docker-compose up --build --remove-orphans

down: ## 停止所有服務
	docker-compose down

logs: ## 查看 rundeck 的 logs
	docker-compose logs -f --tail 100 rundeck

bash: ## 進入 rundeck 容器的 shell
	docker-compose exec rundeck bash

restart: ## 重啟 rundeck
	docker-compose restart rundeck

restat-nginx: ## 重啟 nginx
	docker-compose restart nginx