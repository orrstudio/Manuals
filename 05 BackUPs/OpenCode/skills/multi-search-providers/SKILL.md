---
name: multi-search-providers
description: Агрегация четырёх поисковых API (Exa, Keenable, TinyFish, Tavily) с логикой fallback и описанием лимитов для веб-поиска агентов.
---

# multi-search-providers

Скилл описывает четыре бесплатных/условно-бесплатных поисковых провайдера, как ими пользоваться через командную строку, какими у них лимиты и как организовать fallback, если один из них недоступен или исчерпал квоту.

## Провайдеры

| Провайдер | Бесплатный лимит | Карта нужна? | Сброс лимита | QPS / RPS |
|-----------|-----------------|--------------|--------------|-----------|
| **Exa** | $10 кредитов в месяц + $10 разовый бонус (~2 500 Lite-поисков) | Нет | 1-е число каждого месяца | 10 поисков/сек |
| **Keenable** | 100 000 запросов в месяц с ключом; без ключа — 1 000 в час и 10 в сек на IP | Нет | Ежемесячно | 10 запросов/сек с ключом |
| **TinyFish** | 30 запросов в минуту, 500 в час (~12 000 в день); Fetch: 150 URL/мин, 1 000/день | Нет | Ежечасно / ежедневно | 30/мин поиск, 150/мин fetch |
| **Tavily** | 1 000 кредитов в месяц (базовый поиск = 1 кредит, продвинутый = 2 → 500–1 000 поисков) | Нет | 1-е число каждого месяца | 100 запросов/мин |

## Переменные окружения

Ключи уже сохранены в `~/.bashrc` и подгружаются автоматически в每一 сессию терминала:

- `EXA_API_KEY`
- `CKENABLE_API_KEY`
- `TINYFISH_API_KEY`
- `TAVILY_API_KEY`

**Не выкладывайте ключи в скилл или в любой другой файл.** Если нужно проверить, что ключ загружен:

```bash
echo $EXA_API_KEY
echo $CKENABLE_API_KEY
echo $TINYFISH_API_KEY
echo $TAVILY_API_KEY
```

## Как пользоваться каждым провайдером

### Exa API

```bash
curl -s -X POST "https://api.exa.ai/search" \
  -H "Content-Type: application/json" \
  -H "x-api-key: $EXA_API_KEY" \
  -d '{"query":"ваш запрос","type":"auto","contents":{"highlights":true}}'
```

### Keenable API

```bash
curl -s -X POST "https://api.keenable.ai/search" \
  -H "Authorization: Bearer $CKENABLE_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"query":"ваш запрос"}'
```

### TinyFish API

```bash
curl -s -X POST "https://api.tinyfish.ai/search" \
  -H "x-api-key: $TINYFISH_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"query":"ваш запрос"}'
```

### Tavily API

```bash
curl -s -X POST "https://api.tavily.com/search" \
  -H "Content-Type: application/json" \
  -d '{"api_key":"$TAVILY_API_KEY","query":"ваш запрос"}'
```

## Логика fallback

Если один провайдер не работает (ошибка, 429 Too Many Requests, пустой ответ, исчерпан лимит кредитов) — переходите к следующему по порядку:

**Рекомендуемый порядок:** Exa → Keenable → TinyFish → Tavily

Пример обёртки на bash (без хранения ключей внутри):

```bash
#!/bin/bash
# meta-search.sh — поиск с fallback через quatro провайдера
QUERY="$1"

search_exa() {
  curl -s -X POST "https://api.exa.ai/search" \
    -H "Content-Type: application/json" \
    -H "x-api-key: $EXA_API_KEY" \
    -d "{\"query\":\"$QUERY\",\"type\":\"auto\",\"contents\":{\"highlights\":true}}"
}

search_keenable() {
  curl -s -X POST "https://api.keenable.ai/search" \
    -H "Authorization: Bearer $CKENABLE_API_KEY" \
    -H "Content-Type: application/json" \
    -d "{\"query\":\"$QUERY\"}"
}

search_tinyfish() {
  curl -s -X POST "https://api.tinyfish.ai/search" \
    -H "x-api-key: $TINYFISH_API_KEY" \
    -H "Content-Type: application/json" \
    -d "{\"query\":\"$QUERY\"}"
}

search_tavily() {
  curl -s -X POST "https://api.tavily.com/search" \
    -H "Content-Type: application/json" \
    -d "{\"api_key\":\"$TAVILY_API_KEY\",\"query\":\"$QUERY\"}"
}

for fn in search_exa search_keenable search_tinyfish search_tavily; do
  result=$($fn)
  if echo "$result" | grep -qE '"error"|429|Too Many|unauthorized|invalid.*key'; then
    continue
  fi
  echo "$result"
  exit 0
done

echo "Все поисковые API недоступны или исчерпали лимиты" >&2
exit 1
```

## Важные замечания

1. **Бесплатные лимиты не клевуются.** Неиспользованные кредиты обычно сгорают в конце месяца (Exa, Tavily, TinyFish), если не указано иное.
2. **Частота запросов (QPS/RPS) важнее общего лимита.** Бесплатные тарифы жёстко ограничивают количество запросов в секунду/минуту. Для параллельных запросов (fan-out) это может стать узким местом быстрее, чем лимит кредитов.
3. **Ключи хранятся только в `~/.bashrc`.** Не копируйте их в скилл, не коммитьте в git, не публикуйте.
4. **Если один провайдер забанит ваш IP** за частые автоматические запросы — переключитесь на следующий в цепочке fallback.

## Где лежит этот скилл

- Оригинал: `~/.agents/skills/multi-search-providers/SKILL.md`
- Зеркало: `~/GitHub/Manuals/05 BackUPs/OpenCode/skills/multi-search-providers/SKILL.md`
