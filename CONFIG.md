# ⚙️ Полная конфигурация

## 📋 config.env параметры

### RPC URL (Ethereum Node)
```env
RPC_URL=https://rpc.mevblocker.io/fast
```

**Варианты:**
- `https://rpc.mevblocker.io/fast` - рекомендуется (быстрый)
- `https://rpc.flashbots.net/fast` - альтернатива
- `https://eth-mainnet.g.alchemy.com/v2/YOUR_KEY` - Alchemy (требует ключ)
- `https://eth.drpc.org` - DRPC (публичный)

---

### Contract Address
```env
CONTRACT_ADDRESS=0xAC7b5d06fa1e77D08aea40d46cB7C5923A87A0cc
```
Не меняй - это основной контракт майнинга.

---

### Wallet Configuration

#### YOUR_ADDRESS
```env
YOUR_ADDRESS=0x1A2B3C4D5E6F7A8B9C0D1E2F3A4B5C6D7E8F9A0B
```

**Как получить:**
1. Открой MetaMask
2. Нажми на адрес (скопируется)
3. Вставь сюда (с 0x в начале)

#### PRIVATE_KEY
```env
PRIVATE_KEY=0xABCDEF1234567890ABCDEF1234567890ABCDEF1234567890ABCDEF1234567890
```

**Как получить:**
1. MetaMask → Account Details → Export Private Key
2. Вставь сюда (с 0x в начале)

⚠️ **НИКОГДА не делись этим ключом!**

---

## 🎮 GPU Configuration

### BLOCKS_PER_GRID
```env
BLOCKS_PER_GRID=65536
```

**Что это:** Количество CUDA блоков для параллельного выполнения

**Рекомендации по GPU:**

| GPU | Значение | Память | Hashrate |
|-----|----------|--------|----------|
| RTX 5090 | 131072 | ~24 GB | 11-12 B/s |
| RTX 4090 | 65536 | ~12 GB | 6.8-7 B/s |
| RTX 3090 | 32768 | ~6 GB | 2.6-2.8 B/s |
| L40S | 32768 | ~12 GB | 2-2.2 B/s |

**Как оптимизировать:**
1. Начни с рекомендуемого значения
2. Запусти 1 час и запиши hashrate
3. Если стабильно и нет OOM - увеличивай на 10-20%
4. Повторяй до оптимума

### THREADS_PER_BLOCK
```env
THREADS_PER_BLOCK=256
```

**Что это:** Потоков на каждый CUDA блок

**Оптимальные значения:**
- 256 - для RTX 5090/4090 (лучше)
- 128 - для RTX 3090 (консервативно)
- 64 - если CUDA out of memory

---

## 💰 Transaction Configuration

### PRIORITY_FEE_GWEI
```env
PRIORITY_FEE_GWEI=8
```

**Что это:** Tip (приоритет) в Gwei для TX

**Зависит от сетевой активности:**
| Ситуация | Значение | Результат |
|----------|----------|----------|
| Низкий трафик | 3-5 Gwei | Экономия, медленнее |
| Нормально | 5-10 Gwei | Оптимум ✅ |
| Перегруз | 15-20 Gwei | Быстро, дороже |
| Очень тяжело | 25-50 Gwei | Максимальный приоритет |

**Как выбрать:** Посмотри на Etherscan какой средний tip в сейчас.

### MAX_TIME_PER_ROUND
```env
MAX_TIME_PER_ROUND=25
```

**Что это:** Макс время в секундах на один раунд майнинга

**Если не найдено решение за это время:**
- Загружается новый challenge
- Начинается новый раунд

**Рекомендации:**
- 20 сек - когда много решений
- 25 сек - нормально (default) ✅
- 30 сек - когда мало решений

---

## 🔄 RPC Configuration

Эти параметры по умолчанию OK, но можешь менять:

### RPC_RETRY_COUNT
```python
rpc_retry_count: int = 5
```
Сколько раз пытаться при ошибке RPC

### RPC_RETRY_DELAY
```python
rpc_retry_delay: float = 1.0
```
Задержка между попытками в секундах

---

## 📊 Примеры конфигураций

### 🔥 Максимальная производительность (RTX 5090)
```env
RPC_URL=https://rpc.mevblocker.io/fast
BLOCKS_PER_GRID=131072
THREADS_PER_BLOCK=256
PRIORITY_FEE_GWEI=15
MAX_TIME_PER_ROUND=20
```
**Результат: 12 B/s, но расход памяти 24GB**

### ⚖️ Балансировка (RTX 4090)
```env
RPC_URL=https://rpc.mevblocker.io/fast
BLOCKS_PER_GRID=65536
THREADS_PER_BLOCK=256
PRIORITY_FEE_GWEI=8
MAX_TIME_PER_ROUND=25
```
**Результат: 6.8 B/s, память 12GB** ✅ РЕКОМЕНДУЕТСЯ

### 🛡️ Экономия (RTX 3090)
```env
RPC_URL=https://rpc.mevblocker.io/fast
BLOCKS_PER_GRID=32768
THREADS_PER_BLOCK=128
PRIORITY_FEE_GWEI=5
MAX_TIME_PER_ROUND=30
```
**Результат: 2.7 B/s, память 6GB**

### 🌙 Экономный режим (ночной)
```env
RPC_URL=https://rpc.flashbots.net/fast
BLOCKS_PER_GRID=16384
THREADS_PER_BLOCK=64
PRIORITY_FEE_GWEI=3
MAX_TIME_PER_ROUND=30
```
**Результат: ~1 B/s, минимум расхода**

---

## 🔧 Troubleshooting конфигурации

### Проблема: "CUDA out of memory"
**Решение:**
```env
BLOCKS_PER_GRID=32768    # уменьши
THREADS_PER_BLOCK=128    # уменьши
```

### Проблема: "Low hashrate"
**Решение:**
```env
BLOCKS_PER_GRID=98304    # увеличь
THREADS_PER_BLOCK=256    # оставь
```

### Проблема: "TX always fail"
**Решение:**
```env
PRIORITY_FEE_GWEI=15     # увеличь
MAX_TIME_PER_ROUND=20    # уменьши
```

### Проблема: "RPC timeout"
**Решение:**
```env
RPC_URL=https://rpc.flashbots.net/fast  # меняй URL
```

---

## 📈 Мониторинг конфигурации

```bash
# Проверить текущую конфигурацию
cat config.env

# Смотри ошибки
grep "ERROR" miner.log

# Смотри статистику
grep "GH/s" miner.log | tail -20
```

---

**Если все правильно настроено, майнер должен работать 24/7 без сбоев!**
