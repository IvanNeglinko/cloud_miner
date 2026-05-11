# ⚡ Quick Start Guide (5 минут до запуска)

## 🚀 Шаг 1: Клонирование
```bash
git clone https://github.com/IvanNeglinko/cloud_miner.git
cd cloud_miner
```

## 🔧 Шаг 2: Установка
```bash
bash setup.sh
source venv/bin/activate
```

## ⚙️ Шаг 3: Конфигурация
```bash
cp config.env.example config.env
nano config.env
```

**Отредактируй эти строки:**
```env
YOUR_ADDRESS=0x1234...5678    # Твой адрес из MetaMask
PRIVATE_KEY=0xabcd...efgh     # Твой приватный ключ
BLOCKS_PER_GRID=65536         # Для RTX 4090
```

## 🎯 Шаг 4: Запуск
```bash
python gpu_miner_optimized.py
```

**Ты должен увидеть:**
```
🚀 GPU Miner v5 Запущен
📟 GPU: NVIDIA RTX 4090
⚙️  Config: 65536 blocks × 256 threads
📊 Nonces per launch: 16,777,216

📡 Новый challenge | Difficulty: 0x00000000...
⚡ 6.8 GH/s | Solutions: 0
```

## 📊 Шаг 5: Мониторинг

В **другом терминале**:
```bash
# Смотри GPU
watch -n 1 nvidia-smi

# Или смотри логи
tail -f miner.log
```

---

## 📝 Настройки по GPU

### RTX 5090 (максимум)
```env
BLOCKS_PER_GRID=131072
THREADS_PER_BLOCK=256
# 11-12 B/s
```

### RTX 4090 (балансировка)
```env
BLOCKS_PER_GRID=65536
THREADS_PER_BLOCK=256
# 6.8-7.1 B/s ✅ DEFAULT
```

### RTX 3090 (экономия)
```env
BLOCKS_PER_GRID=32768
THREADS_PER_BLOCK=128
# 2.6-2.8 B/s
```

---

## ⚠️ Важно!

🔐 **НИКОГДА:**
- Не коммитьте приватный ключ в Git
- Не отправляйте ключ в Discord/чат
- Не делайте скриншоты с ключом

✅ **ВСЕГДА:**
- Используй `.env` файл (он в `.gitignore`)
- Проверь адреса перед запуском
- Оставляй майнер запущенным 24/7

---

## 🆘 Проблемы?

### "CUDA out of memory"
```env
BLOCKS_PER_GRID=32768    # было 65536
THREADS_PER_BLOCK=128    # было 256
```

### "RPC connection failed"
```env
RPC_URL=https://rpc.flashbots.net/fast
```

### "Slow performance"
```env
BLOCKS_PER_GRID=98304    # было 65536
THREADS_PER_BLOCK=256    # оставь так
```

---

**Ready to mine? Start with Step 1! 🚀⛏️**
