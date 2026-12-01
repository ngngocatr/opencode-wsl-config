# OpenCode WSL Config

Cấu hình OpenCode portable cho WSL mới. Repo chỉ gồm agent chung, DevOps,
quản trị cấu hình, hai skill phát triển phần mềm, provider, MCP và permission.

Repo không chứa credential, cache, log, account state, dependency đã cài, hay
thành phần kiểm thử bảo mật.

## Nội dung

- `chat`, `config`, `devops` agents
- `karpathy-guidelines` và `context7-library-check` skills
- Vilao, Google/Antigravity, OpenAI và KiroBot provider definitions
- CodeGraph và GitHub MCP, mặc định tắt
- Installer có backup tự động

## Cài từ WSL mới

### 1. Cài công cụ nền

```bash
sudo apt update
sudo apt install -y curl git ca-certificates build-essential
curl -fsSL https://deb.nodesource.com/setup_22.x | sudo -E bash -
sudo apt install -y nodejs
node --version
npm --version
```

### 2. Cài OpenCode

Làm theo hướng dẫn chính thức: <https://opencode.ai/docs>.

Kiểm tra:

```bash
opencode --version
```

### 3. Clone và cài config

```bash
git clone https://github.com/ngngocatr/opencode-wsl-config.git ~/opencode-wsl-config
cd ~/opencode-wsl-config
chmod +x scripts/install.sh
./scripts/install.sh
```

Script backup config cũ vào `~/.config/opencode.backup-YYYYMMDD-HHMMSS` trước
khi chép file mới.

Chạy thử không ghi file:

```bash
./scripts/install.sh --dry-run
```

### 4. Cấu hình provider và MCP

Default model là `vilao/chib/deepseek-v4.1-flash`. Nếu không dùng Vilao, sửa
`model` trong `~/.config/opencode/opencode.json` sang model provider đã đăng
nhập.

GitHub MCP mặc định tắt. Khi cần, export token rồi đổi `enabled` thành `true`:

```bash
export GITHUB_PERSONAL_ACCESS_TOKEN='your-token'
```

KiroBot là tùy chọn:

```bash
export KIROBOT_CLAUDE_API_KEY='your-key'
export KIROBOT_GPT_API_KEY='your-key'
```

Không ghi token vào `opencode.json` hoặc commit `.env`.

### 5. Kiểm tra

```bash
cd ~/.config/opencode
opencode debug config
opencode
```

Thoát và khởi động lại OpenCode sau mọi thay đổi config.

## Update và rollback

```bash
cd ~/opencode-wsl-config
git pull --ff-only
./scripts/install.sh
```

Rollback sau khi đóng OpenCode:

```bash
mv ~/.config/opencode ~/.config/opencode.failed-$(date +%Y%m%d-%H%M%S)
mv ~/.config/opencode.backup-YYYYMMDD-HHMMSS ~/.config/opencode
```

Thay `YYYYMMDD-HHMMSS` bằng suffix backup thực tế.
