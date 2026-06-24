# availableInv

一个极简的可用库存(available inventory)微服务示例。客户端查询某 SKU 的可用库存,返回一个**固定的 fake 值**。

> 由 [inventory-code-review](https://github.com/Joseph19820124/inventory-code-review-0217) 中某服务"转换思路"而来:原服务依赖公司私有 jar,这里改为一个自包含的简单实现,演示完整的 **CI/CD(AWS CodePipeline)+ IaC(Terraform)→ ECS Fargate** 链路。

## 服务

Spring Boot 3 / Java 17,端口 8080。

| 路由 | 说明 | 示例响应 |
|------|------|---------|
| `GET /health` | 健康检查 | `{"status":"UP"}` |
| `GET /inventory/available?sku=<id>` | 查可用库存(固定值)| `{"sku":"ABC-123","availableQuantity":42,"source":"fake",...}` |

本地运行:
```bash
docker build -t availableinv:local .
docker run -p 8080:8080 availableinv:local
curl "http://localhost:8080/inventory/available?sku=ABC-123"
```

## 架构

```
GitHub push ─▶ CodePipeline ─▶ CodeBuild (docker build → ECR) ─▶ ECS Fargate (rolling deploy)
                                                                        │
                                                              ALB (HTTP :80) ─▶ task :8080
```

- **CI/CD**:AWS CodePipeline(Source: GitHub via CodeStar Connection → Build: CodeBuild → Deploy: ECS)。见 `buildspec.yml` 和 `terraform/pipeline.tf`。
- **基础设施**:Terraform,部署到 ECS Fargate + ALB。见 `terraform/`。

## 部署(Terraform)

```bash
cd terraform
terraform init
# 先建 ECR,推镜像,再建其余
terraform apply -target=aws_ecr_repository.app
#  ... docker build & push 到 ECR ...
terraform apply
terraform output alb_url
```

使用的 AWS profile 默认 `aws-10`(us-east-1),可用 `-var="aws_profile=..."` 覆盖。

> ⚠️ CodePipeline 的 GitHub 连接(CodeStar Connection)创建后处于 **PENDING**,需在 AWS 控制台 *Developer Tools → Connections* 点一次 **Update pending connection** 完成 GitHub 授权,Pipeline 才能自动拉源。
