Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179525;
	b=xychNL6OuJ6dTUX5L6HdULIrqSu4FPAERWSTsb7mU6xVOjUzjSGUehfqmnIVBlwAtRi8
	 YJhofh+lPnQFoW6H1gLtxPjoJWhfhcuP4ua3Vx5NPaD59YXg3QH8Im6N1HPZyIU0J7Zom
	 PFAKYhSfCEBxFTSqNAwqZbAri5vlRplDukl90fkRxYlb9gapnLwn+dEnVe7Avn6uL0cko
	 WSCFcejCSm0VFzHNe3uOvtDFfWLrWmWAXHTALSUxWZWdfXhLxE6CM0awowwvFTrU0y8mp
	 qAoHBFf3haOIwtJgJgddHD/pRY/9pz8KhDLCuQulalNq5ImlhGL8Csrrijv5au1wFqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YXJ6LIybfSnEGRBd4zJeSKC+3nv7oM3GsQI3Z0HQi4I=;
	b=zp6jffVpb5CgnHHK++e9R9fBCXXmTy6cRrHf9V9YPPcmnXAA6v2C2bjo9eJRUTVZGHYG
	 K3w3+8RZxRUka5ojjIsfsy/QSLFZMnmyfjAOAs8SgGHHJltFbt4fxfxB6pT9l2SbVhbYi
	 UiaEtCEIvLt/U4cdbkUgE1EgrO2uvZZvISED55wMr1RG5vjhLMdYUJSmvXc0ZeBYotvwc
	 dvqWM+X5qYQU8HmExUyXDtTFg7XODnmQH6M3JikzcaBAbusLDb/cmpBuop/gp0MHuJHZF
	 qg5L2uNmwQNnzerRhg5pFVPBA+18TTRi/TG63T5Pd7Xl4vMYZ3+DENRv3NrdzIhkWEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WewdtznV;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F4D606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:32:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5F4D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WewdtznV
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b52896ae66so1423871a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 08:32:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797179524; x=1797784324; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YXJ6LIybfSnEGRBd4zJeSKC+3nv7oM3GsQI3Z0HQi4I=;
        b=WewdtznVH/eGiEzhJNimn7EzPkc0kgD/RdcXexH8Kjyl0mO6F3JJ9jW6bEJ6eUU/5t
         N2JkLByTQjXnnujqDCwkJrL1TqkV8JzwnZej1VF8JRdLDbHjOdsuDzpOvZ8eNFPchQHM
         uic1v2Nhr8cDGVE0gENbatacaFKVDZoX4ABfmL0HMQPkI85cpZ3+HK0dOLMNXn1bLU/9
         XcdPxJknTlH5/sqlJHsSCey9HDZyhe4bXFf7YGhyi5jKZQH3n+AvbLzANPgFcqi+mUJX
         JQbDSwIJSFEJWuBkQtcl9tD95TfqJLkNfDhb9dj8utDOyIEQIfVkbUXEXLL5OC0kSvs2
         kbzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797179524; x=1797784324;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YXJ6LIybfSnEGRBd4zJeSKC+3nv7oM3GsQI3Z0HQi4I=;
        b=uCyvlo1w8uKGntonAYEsEWtQQM73A2OThhtMZAar6z/6/lUVs0WIX4mAM7hRIOfTHA
         RZCHyhgzyNxZLPdSQXsqeyTxtj/ZzAeRnKkDRB3jC7D2glvRB2cfgvgwln093v6kre1x
         aSTlB15Fq1uY1Y0xCSN82CBF/GYqsXtmPddI7t+fh1tBXYd9JaQztF4wy6whVkre3OJ4
         129mcOmCG5On3GHA4wfn+6nUCE5TQxoiPk/lpvC0pu8Pq7Ha3ChIWaX/KqAbKtxuYcFS
         z3wcMy5Muc9cTV1NbWE1S0LmXfk+LFjd5Q4juY6ErVELaBKuwhgX8BGZIFGqbSc16Y76
         q4Cg==
X-Forwarded-Encrypted: i=1; AL+hErH+Bn2ZXMFp+GHJWz5IXBLJj85ReSyS+ziYGaTxAKjHeHRqttrmvZgbD0g8mxj30NlC2HRUdMTTk88Ch78=@vger.kernel.org
X-Gm-Message-State: AB4q+uF52uyAbpCZddHYctO/z0pYK5HQEQfN1Xr3D7NOz3G4KhnjDZ+Q
	Cq9vwJnW1oD27tCK7jAZlYiNQObMlQo+yi9SvodPBwvbtCRv4tjGqflXMapUUg3g0ApZ/eAKgSc
	=
X-Gm-Gg: AZFdTZcFFty9hxSJcmnpsl1cOHVzP+ufA6OJAXWzSPnssURH8WC7a5NH+jJX8jh+kfN
	I7w+kkTkMIJxjYxTEcxNjkcU6bitQ4wWhgnqlVbvuuTnWTjBw1w/NHD35Q4sYuneqhRJkY0jzER
	vErYXLjPD4uHy6oijNZ99/ksrOMf09xtg5vNEAyJdz5uJTLSc8q11EHH53YxMcuW0N+8gyXidBd
	nL7ht9mILUVvzQ84LJjeKuGO4mNdyW9lvfNpfonx+QJHthf/Q0ZcOyh7P0dhk0INHYovGNHEwYV
	CX00AOs63/EHHmTtrBzBT9UeZRhnkyBOxeLM7fmps7SbcpBydIHWaxbIDEyfkGXebSGLhfO6HUc
	fCnPLEr6GuTNFlk+pIwq6OESmPgugVVsH2PwXvznTnywlfn5EwSiQkD8WpAHSwslRyKeNi9U3Yz
	pmLGtvTLa3hwWK6jZTloEQ/nQGN0/Fo7uNCR5GyzRvz+T2uwt1wA3YGx1pGWpVZquZe8irYUy8c
	lHpjmtZqKwjAG3H77s172hydH6Yk6WgTDEbcnM09n3I9vdrTB80/WllT4UJIM+79oYYDwyfelDC
	gdVemDkrRN2OxepzVR3esM9BmRM+3SuDnkehHVGPnnj5ArY9IL+t4Q8V+zGRCRuwvvnzRcY5MFD
	d5KW7
X-Received: by 2002:a17:90b:5583:b0:3a4:f8da:2478 with SMTP id 98e67ed59e1d1-3b8ea002959mr2722835a91.29.1797179524127;
        Sun, 13 Dec 2026 08:32:04 -0800 (PST)
Received: from mac (ec2-54-46-109-165.ap-east-1.compute.amazonaws.com. [54.46.109.165])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b92b9a82sm7587431a91.1.2026.12.13.08.32.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 08:32:03 -0800 (PST)
From: mahuixin <enjoyyourlife615@gmail.com>
To: nathan@kernel.org,
	nsc@kernel.org
Cc: julianbraha@gmail.com,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] scripts: checkkconfigsymbols: scan def_bool and def_tristate
Date: Mon, 14 Dec 2026 00:31:51 +0800
Message-ID: <20261213163151.62802-1-enjoyyourlife615@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The undefined-symbol checker skips def_bool and def_tristate
statements. A symbol referenced only by one of these statements or
by its if condition is therefore missed.

Scan both forms for explicit symbol references. Skip quoted strings,
comments and macro expansions so compiler probe arguments are not
reported as Kconfig symbols. Respect continued expressions and help
text indentation when finding these statements.

Tested the command-line checker on Kconfig inputs accepted by
olddefconfig. The updated checker reports all 24 expected undefined
symbols, up from two, without flagging literals, macro arguments or
help examples. A scan of 1947 tracked Kconfig files found 214 more
file/symbol reference pairs. Full source-tree diagnostics were
byte-for-byte identical before and after.

AI assistance: OpenAI Codex identified the coverage gap, prepared
the change and changelog, ran the comparison tests, and performed
an independent code review.

Signed-off-by: mahuixin <enjoyyourlife615@gmail.com>
---
 scripts/checkkconfigsymbols.py | 91 +++++++++++++++++++++++++++++++++-
 1 file changed, 89 insertions(+), 2 deletions(-)

diff --git a/scripts/checkkconfigsymbols.py b/scripts/checkkconfigsymbols.py
index 183c4f835..a7db27e74 100755
--- a/scripts/checkkconfigsymbols.py
+++ b/scripts/checkkconfigsymbols.py
@@ -13,6 +13,7 @@ import difflib
 import os
 import re
 import signal
+import string
 import subprocess
 import sys
 from multiprocessing import Pool, cpu_count
@@ -27,6 +28,7 @@ DEFAULT = r"default\s+.*?(?:if\s.+){,1}"
 STMT = (r"^\s*(?:if|select|imply|depends\s+on|visible\s+if|(?:"
         + DEFAULT + r"))\s+" + EXPR)
 SOURCE_SYMBOL = r"(?:\W|\b)+[D]{,1}CONFIG_(" + SYMBOL + r")"
+KCONFIG_WORD_CHARS = string.ascii_letters + string.digits + "_-$"
 
 # regex objects
 REGEX_FILE_KCONFIG = re.compile(r".*Kconfig[\.\w+\-]*$")
@@ -35,6 +37,11 @@ REGEX_SOURCE_SYMBOL = re.compile(SOURCE_SYMBOL)
 REGEX_KCONFIG_DEF = re.compile(DEF)
 REGEX_KCONFIG_EXPR = re.compile(EXPR)
 REGEX_KCONFIG_STMT = re.compile(STMT)
+REGEX_KCONFIG_TYPE_DEFAULT = re.compile(r"^\s*def_(?:bool|tristate)(?![\w$-])")
+REGEX_KCONFIG_HELP = re.compile(r"^[ \t]*help[ \t]*(?:#.*|\\)?$")
+REGEX_TYPE_DEFAULT_TOKEN = re.compile(r"""#|\\$|\$\(|["']""")
+REGEX_KCONFIG_WORD = re.compile("[" + re.escape(KCONFIG_WORD_CHARS) + "]+")
+REGEX_KCONFIG_SYMBOL_WORD = re.compile(r"[a-z_]*[A-Z0-9][a-z_]*[A-Z0-9]\w*")
 REGEX_FILTER_SYMBOLS = re.compile(r"[A-Za-z0-9]$")
 REGEX_NUMERIC = re.compile(r"0[xX][0-9a-fA-F]+|[0-9]+")
 REGEX_QUOTES = re.compile("(\"(.*?)\")")
@@ -411,6 +418,63 @@ def get_symbols_in_line(line):
     return REGEX_SYMBOL.findall(line)
 
 
+def get_kconfig_macro_end(line, pos):
+    """Skip a macro body, starting just after its opening parenthesis."""
+    depth = 1
+    while depth and pos < len(line):
+        if line[pos] == "(":
+            depth += 1
+        elif line[pos] == ")":
+            depth -= 1
+        pos += 1
+    return pos
+
+
+def get_kconfig_string_end(line, pos, quote):
+    """Skip a quoted string, including any macros inside it."""
+    while pos < len(line):
+        if line[pos] == quote:
+            return pos + 1
+        if line[pos] == "\\":
+            pos += 2
+        elif line.startswith("$(", pos):
+            pos = get_kconfig_macro_end(line, pos + 2)
+        else:
+            pos += 1
+    return pos
+
+
+def get_type_default_symbols(line, remaining_lines):
+    """Return explicit symbol references in a def_bool or def_tristate."""
+    parts = []
+    pos = 0
+    while match := REGEX_TYPE_DEFAULT_TOKEN.search(line, pos):
+        parts.append(line[pos:match.start()])
+        pos = match.end()
+        token = match.group()
+        if token == "#":
+            break
+        if token == "\\":
+            _, line = next(remaining_lines, (None, ""))
+            line = line.rstrip("\n")
+            pos = 0
+        elif token == "$(":
+            # A macro can expand within a word. Ignore the whole word.
+            parts[-1] = parts[-1].rstrip(KCONFIG_WORD_CHARS)
+            pos = get_kconfig_macro_end(line, pos)
+            while (pos < len(line) and line[pos] in KCONFIG_WORD_CHARS
+                   and not line.startswith("$(", pos)):
+                pos += 1
+        else:
+            pos = get_kconfig_string_end(line, pos, token)
+    else:
+        parts.append(line[pos:])
+
+    return {word for word in REGEX_KCONFIG_WORD.findall(" ".join(parts))
+            if REGEX_KCONFIG_SYMBOL_WORD.fullmatch(word)
+            and not REGEX_NUMERIC.fullmatch(word)}
+
+
 def parse_kconfig_files(args):
     """Parse kconfig files and return tuple of defined and references Kconfig
     symbols.  Note, @args is a tuple of a list of files and the @ignore
@@ -442,9 +506,32 @@ def parse_kconfig_file(kfile):
     with open(kfile, "r", encoding='utf-8', errors='replace') as stream:
         lines = stream.readlines()
 
-    for i in range(len(lines)):
-        line = lines[i]
+    remaining_lines = iter(enumerate(lines))
+    help_start = None
+    help_indent = 0
+    for i, line in remaining_lines:
         line = line.strip('\n')
+        if help_start is not None and line.strip():
+            expanded = line.expandtabs()
+            indent = len(expanded) - len(expanded.lstrip(" "))
+            # A non-indented line ends help after its first physical line.
+            if indent < help_indent or (not indent and i > help_start + 1):
+                help_start = None
+            elif not help_indent:
+                help_indent = indent
+
+        if help_start is None:
+            if REGEX_KCONFIG_HELP.match(line):
+                while line.endswith("\\") and "#" not in line:
+                    i, line = next(remaining_lines, (i, ""))
+                    line = line.rstrip("\n")
+                # The first nonempty help line sets the indentation.
+                help_start = i
+                help_indent = 0
+            elif REGEX_KCONFIG_TYPE_DEFAULT.match(line):
+                references.extend(get_type_default_symbols(line, remaining_lines))
+                continue
+
         line = line.split("#")[0]  # ignore comments
 
         if REGEX_KCONFIG_DEF.match(line):

base-commit: 1fe824029e30e5192eeeee71c4259ad2d8d64b00
-- 
2.50.1 (Apple Git-155)

