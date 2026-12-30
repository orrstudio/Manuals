---
name: multi-search-providers
description: Веб-поиск через четыре API (Exa, Keenable, TinyFish, Tavily): лимиты, curl-вызовы, порядок fallback.
---

# multi-search-providers

## Лимиты

| Провайдер | Бесплатный лимит | Сброс | Скорость |
|---|---|---|---|
| **Exa** | $10 кредитов в месяц + $10 разово (~2500 Lite-поисков) | 1-е число | 10/сек |
| **Keenable** | 100 000 запросов/мес с ключом; без ключа — 1000/час, 10/сек на IP | ежемесячно | 10/сек с ключом |
| **TinyFish** | 30/мин, 500/час (~12 000/день); fetch 150 URL/мин, 1000/день | ежечасно / ежедневно | 30/мин, 150/мин fetch |
| **Tavily** | 1000 кредитов/мес (базовый поиск 1 кредит, продвинутый 2) | 1-е число | 100/мин |

Ключи лежат в `~/.bashrc`: `EXA_API_KEY`, `CKENABLE_API_KEY`, `TINYFISH_API_KEY`, `TAVILY_API_KEY`. В файлы и в чат не копировать.

## Вызовы

```bash
# Exa
curl -s -X POST "https://api.exa.ai/search" -H "Content-Type: application/json" \
  -H "x-api-key: $EXA_API_KEY" \
  -d '{"query":"ваш запрос","type":"auto","contents":{"highlights":true}}'

# Keenable
curl -s -X POST "https://api.keenable.ai/search" -H "Authorization: Bearer $CKENABLE_API_KEY" \
  -H "Content-Type: application/json" -d '{"query":"ваш запрос"}'

# TinyFish
curl -s -X POST "https://api.tinyfish.ai/search" -H "x-api-key: $TINYFISH_API_KEY" \
  -H "Content-Type: application/json" -d '{"query":"ваш запрос"}'

# Tavily
curl -s -X POST "https://api.tavily.com/search" -H "Content-Type: application/json" \
  -d "{\"api_key\":\"$TAVILY_API_KEY\",\"query\":\"ваш запрос\"}"
```

## Fallback

Порядок: Exa -> Keenable -> TinyFish -> Tavily. Переходить к следующему при ошибке, 429, пустом ответе или исчерпании кредитов. Лимиты меняются — при сомнении сверяться с документацией провайдера.
