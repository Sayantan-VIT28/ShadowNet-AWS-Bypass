# ShadowNet-AWS-Bypass

A secure network tunnel designed to bypass Deep Packet Inspection (DPI) on restrictive networks while staying strictly within the AWS Free Tier limits.

## How it Works
- **Encrypted Tunnel:** Uses Shadowsocks-libev with `aes-256-gcm`.
- **Traffic Masking:** Uses `v2ray-plugin` to wrap traffic in a WebSocket handshake, making it look like standard HTTPS traffic to `www.microsoft.com`.
- **Cost Protection:** Includes a Bash script (`killswitch.sh`) that monitors monthly data usage via `vnstat` and shuts down the EC2 instance if it nears the 100GB free limit.

## Setup Overview
1. Deploy an Ubuntu 22.04 LTS instance on AWS EC2 (t2.micro).
2. Configure Security Groups to allow TCP/UDP on port 443.
3. Install `shadowsocks-libev` and `v2ray-plugin`.
4. Deploy the kill-switch script via `crontab`.