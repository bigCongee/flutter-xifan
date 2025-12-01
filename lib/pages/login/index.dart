import 'dart:async';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // 状态变量
  bool isPhoneRegister = true; // true: 手机号注册, false: 邮箱注册
  bool obscurePassword = true; // 密码是否隐藏
  bool isAgreed = false; // 是否同意协议

  // 控制器
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _contactController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _codeController = TextEditingController();

  // 验证码倒计时逻辑
  Timer? _timer;
  int _countdownTime = 0;

  // 样式常量
  final Color themeColor = const Color(0xFF90EADB); // 按钮背景浅色
  final Color activeTextColor = const Color(0xFF1ABC9C); // 激活状态文字颜色
  final Color labelColor = const Color(0xFF333333); // 标签深色
  final Color hintColor = const Color(0xFFBDBDBD); // 提示文字颜色

  @override
  void dispose() {
    _timer?.cancel();
    _usernameController.dispose();
    _contactController.dispose();
    _passwordController.dispose();
    _codeController.dispose();
    super.dispose();
  }

  // 开始倒计时
  void startCountdown() {
    if (_countdownTime > 0) return;

    setState(() {
      _countdownTime = 60;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_countdownTime < 1) {
          _timer?.cancel();
        } else {
          _countdownTime = _countdownTime - 1;
        }
      });
    });
  }

  // 模拟注册提交
  void handleRegister() {
    if (!isAgreed) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('请先阅读并同意《使用条款》和《隐私政策》')));
      return;
    }
    // 这里执行注册逻辑
    print("注册提交: 用户名=${_usernameController.text}");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              // 右上角 English 按钮
              Align(
                alignment: Alignment.centerRight,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    "English",
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // 标题 "立即注册"
              const Center(
                child: Text(
                  "立即注册",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w500, // 不太粗，也不太细
                    color: Colors.black87,
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // 注册方式切换 Tab
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  _buildTabItem("手机号注册", true),
                  Container(
                    height: 14,
                    width: 1,
                    color: Colors.grey.shade300,
                    margin: const EdgeInsets.symmetric(horizontal: 15),
                  ),
                  _buildTabItem("邮箱号注册", false),
                ],
              ),

              const SizedBox(height: 30),

              // 表单区域
              _buildInputRow(
                label: "用户名",
                hint: "请输入用户名",
                controller: _usernameController,
              ),
              _buildInputRow(
                label: isPhoneRegister ? "手机号" : "邮箱号",
                hint: isPhoneRegister ? "请输入手机号" : "请输入邮箱",
                controller: _contactController,
                inputType: isPhoneRegister
                    ? TextInputType.phone
                    : TextInputType.emailAddress,
              ),
              _buildInputRow(
                label: "密码",
                hint: "请输入密码",
                controller: _passwordController,
                isPassword: true,
              ),
              // 验证码输入框（带发送按钮）
              _buildCodeInputRow(),

              const SizedBox(height: 30),

              // 协议勾选
              Row(
                crossAxisAlignment: CrossAxisAlignment.start, // 顶部对齐防止换行难看
                children: [
                  SizedBox(
                    height: 24,
                    width: 24,
                    child: Checkbox(
                      value: isAgreed,
                      activeColor: activeTextColor,
                      side: BorderSide(color: Colors.grey.shade400),
                      onChanged: (val) {
                        setState(() {
                          isAgreed = val ?? false;
                        });
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: RichText(
                      text: TextSpan(
                        text: "已阅读并同意 ",
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 13,
                        ),
                        children: [
                          TextSpan(
                            text: "《使用条款》",
                            style: TextStyle(color: activeTextColor),
                          ),
                          const TextSpan(text: " 和 "),
                          TextSpan(
                            text: "《隐私政策》",
                            style: TextStyle(color: activeTextColor),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // 注册按钮
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: handleRegister,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF9FF0E1), // 模仿图中的浅青色背景
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    "注册",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 80), // 撑开底部空间
              // 底部登录跳转
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("已有账号？", style: TextStyle(color: Colors.grey.shade600)),
                  GestureDetector(
                    onTap: () {
                      // 跳转登录页逻辑
                    },
                    child: Text(
                      "马上登录",
                      style: TextStyle(
                        color: activeTextColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // 构建 Tab 项
  Widget _buildTabItem(String text, bool isPhoneTab) {
    bool isActive = isPhoneRegister == isPhoneTab;
    return GestureDetector(
      onTap: () {
        setState(() {
          isPhoneRegister = isPhoneTab;
          // 切换时清空相关输入框
          _contactController.clear();
        });
      },
      child: Text(
        text,
        style: TextStyle(
          fontSize: 18,
          color: isActive ? activeTextColor : Colors.grey.shade400,
          fontWeight: isActive ? FontWeight.w500 : FontWeight.normal,
        ),
      ),
    );
  }

  // 构建通用输入行 (Label + Input)
  Widget _buildInputRow({
    required String label,
    required String hint,
    required TextEditingController controller,
    bool isPassword = false,
    TextInputType inputType = TextInputType.text,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade200, width: 1),
        ),
      ),
      child: Row(
        children: [
          // 左侧 Label
          SizedBox(
            width: 80, // 固定宽度保证对齐
            child: Text(
              label,
              style: TextStyle(fontSize: 16, color: labelColor),
            ),
          ),
          // 输入框
          Expanded(
            child: TextField(
              controller: controller,
              obscureText: isPassword && obscurePassword,
              keyboardType: inputType,
              style: const TextStyle(fontSize: 16),
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: TextStyle(color: hintColor),
                border: InputBorder.none,
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                // 密码眼
                suffixIcon: isPassword
                    ? GestureDetector(
                        onTap: () {
                          setState(() {
                            obscurePassword = !obscurePassword;
                          });
                        },
                        child: Icon(
                          obscurePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: Colors.grey,
                          size: 20,
                        ),
                      )
                    : null,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 构建验证码输入行 (特殊布局)
  Widget _buildCodeInputRow() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade200, width: 1),
        ),
      ),
      child: Row(
        children: [
          // 验证码输入框占据大部分空间
          Expanded(
            child: TextField(
              controller: _codeController,
              keyboardType: TextInputType.number,
              style: const TextStyle(fontSize: 16),
              decoration: InputDecoration(
                hintText: "请输入验证码",
                hintStyle: TextStyle(color: hintColor),
                border: InputBorder.none,
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
          // 竖线分割
          Container(
            width: 1,
            height: 20,
            color: Colors.grey.shade300,
            margin: const EdgeInsets.symmetric(horizontal: 10),
          ),
          // 发送按钮
          GestureDetector(
            onTap: startCountdown,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 0),
              child: Text(
                _countdownTime > 0 ? "${_countdownTime}s后重发" : "发送验证码",
                style: TextStyle(
                  color: _countdownTime > 0 ? Colors.grey : activeTextColor,
                  fontSize: 15,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
