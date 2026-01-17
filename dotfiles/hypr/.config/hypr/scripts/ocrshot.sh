#!/run/current-system/sw/bin/bash


# Временный файл для скриншота
IMG=$(mktemp /tmp/ocrshot-XXXX.png)

# 1. выделяем область и делаем скриншот
grim -g "$(slurp)" "$IMG"

# (опционально) открыть swappy для редактирования
#swappy -f "$IMG"

# 2. распознаём текст через tesseract
TEXT=$(tesseract "$IMG" stdout -l rus+eng 2>/dev/null)

# 3. копируем в буфер обмена
echo -n "$TEXT" | wl-copy

# 4. Уведомление (если swaync установлен)
#notify-send "OCR готово" "Текст скопирован в буфер"

# удалить временный файл
rm "$IMG"

