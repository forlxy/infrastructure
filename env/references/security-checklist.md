# 安全检查清单

共享参考资源，各 skill 通过 `see references/security-checklist.md` 引用。

## 输入验证
- [ ] 所有用户输入在信任边界处验证
- [ ] SQL 查询使用参数化绑定，无字符串拼接
- [ ] HTML 输出经过转义，防止 XSS
- [ ] 文件路径经过规范化，防止路径遍历
- [ ] 命令行参数经过清洗，防止注入

## 认证与授权
- [ ] 密码使用 bcrypt/argon2 哈希，非 MD5/SHA
- [ ] JWT token 设置合理过期时间
- [ ] API 端点有权限校验，非仅靠前端隐藏
- [ ] 敏感操作要求二次确认

## 数据保护
- [ ] 密钥/凭证不在代码中硬编码
- [ ] .env 文件在 .gitignore 中
- [ ] 日志中不输出敏感数据（密码、token、个人信息）
- [ ] HTTPS 强制，无 HTTP 降级

## 依赖
- [ ] 无已知高危漏洞的依赖（`npm audit` / `pip audit`）
- [ ] 锁文件（lock file）已提交
- [ ] 无不必要的依赖

## API 安全
- [ ] Rate limiting 已配置
- [ ] CORS 策略明确限制来源
- [ ] 错误响应不泄露堆栈或内部信息
