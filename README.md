# wcutils - WeChat Utilities

A collection of utilities for working with WeChat data and exports.

## Utilities

### chat2json - WeChat HTML to JSON Converter

A Python script to convert WeChat HTML chat export files to JSON Lines format. The script extracts `div.msg` elements and converts them to JSON objects.

#### Features

- Converts WeChat HTML exports to JSON Lines format (one object per line)
- Properly handles UTF-8 encoding for Chinese characters
- Extracts message metadata: ID, type, sender name, timestamp
- Preserves HTML content and image references
- Ignores non-existent elements gracefully

#### JSON Output Structure

```json
{
    "msgid": "1",
    "msgtype": "1",
    "name": "星星童书社",
    "timestamp": "2025-09-19 03:14:43",
    "html": "彤人秘疯了！",
    "image": "chat_files/image.jpg"
}
```

Fields are only included if they exist in the HTML.

## Requirements

- Python 3.x
- BeautifulSoup4

## Installation

### From source:

```bash
make install
```

Or with custom prefix:

```bash
make install PREFIX=/usr/local
```

### Development symlinks:

```bash
sudo make install-symlinks
```

This creates symlinks in `/usr` pointing to files in the project directory for development. Note: `sudo` is required for this target.

### Debian package:

```bash
dpkg-buildpackage -us -uc -b
sudo dpkg -i ../wcutils_*.deb
```

### Manual installation:

```bash
pip install beautifulsoup4
sudo cp chat2json /usr/bin/chat2json
sudo chmod +x /usr/bin/chat2json
sudo cp chat2json.1 /usr/share/man/man1/
sudo gzip /usr/share/man/man1/chat2json.1
```

## Usage

### Basic conversion:

```bash
chat2json chat.html > output.json
```

### Count messages:

```bash
chat2json chat.html | wc -l
```

### Extract text messages only:

```bash
chat2json chat.html | jq 'select(.msgtype=="1")'
```

### Pretty print with jq:

```bash
chat2json chat.html | head -1 | jq .
```

## Testing

```bash
cd test
make sample
```

This converts `test/sample.html` to `test/sample.json`.

## Message Types

- `msgtype="1"`: Text message
- `msgtype="3"`: Image message
- Other types may exist depending on WeChat export format

## Output Format

JSON Lines format - one JSON object per line, UTF-8 encoded. This format is:
- Easy to process line-by-line
- Compatible with tools like `jq`, `grep`, `awk`
- Streamable for large files

## Notes

- All output is UTF-8 encoded to properly display Chinese characters
- Attributes and elements that don't exist in the HTML are omitted from JSON
- The script handles WeChat's HTML structure with `div.msg` containers

## See Also

- Man page: `man chat2json`
- JSON Lines format: https://jsonlines.org/
- jq manual: `man jq`

## Author

Lenik <wcutils@bodz.net>

## License

GPL-3+, Copyright 2026
