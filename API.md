# 视锥裁剪接口草案

建议导入名为 `scene_frustum`。以下为讨论用伪签名，未承诺 K ABI。

```text
visible(input, options) -> Result
frustum_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 节点与局部变换，首个夹具使用「为视锥裁剪构造最小有效节点与局部变换，调用 visible。对照组覆盖两层父子变换与非均匀缩放」 |
| 成功 | 返回场景状态或资产数据，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。循环引用需定位到节点 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
