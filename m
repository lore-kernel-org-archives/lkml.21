Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269047;
	b=BxAAuUgaVuiS+OPL2d/FqWhsujYS27gJn4k96uCyzXCCGwvEjmd8VnacK+bwaM2sx67D
	 bo0g1d+91arBa1lh+B/uc5HiiEDgG1tYdbGtsQugvqPPMHQvlQ7H3Zax42jXuKYSJQz6X
	 gNlI8ul5+IK7WSVbqzsnzuXwdn3NhqUUDhzjS8QDyp6kAKmE2J0T2LoXs9zxVicpTDDO2
	 g0DlSRFobobDyQV3mv22SHLJtghDHQP1NQDvvOrAwCoYFil9VYITFJPVZ4rfjQ+7FqTj4
	 iO+we4TzWu/yoy7qmV8kHA57YeYdfmKzwvrq7j0ulie75Cl1PuIuH+/IADhwC2oaYVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DWWxUfEiGp2UFkegr02TrpCahXfCJOG5GNq6zVJq5hc=;
	b=I4GX42IPgMnGnNKI3hp1QqFqwaLP2ypmrk5VNKn/uWD6wZYsYGfk/Fjmo7zMVoscwzmF
	 MoPCreNQzx2B365wSmZiIUeesasKMyODn7NtIw7iBgGilvFYXG2za1UcKd40rDSNkpLhl
	 fhboljwSdHxs1vLPlkYzeaWfReM0f7ahKiF0Casu4RacOsWR1sWsSYqTPjGtMtYQjWDbR
	 Rj/FpLNVszIpCW/bMaY3EAn9e/gOLecQrlMOTJo+nHtD4M/HofI4IegPsJqEaU+jw9T83
	 AzADoH8v4wyZv9h4nT2oV+CyWNHJZV2nqpb5/2JaT/g+w6qPQZidMyQTAasZgrlqPWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Tu7/6V7P";
	arc=none smtp.remote-ip=209.85.214.196
Received: from mail-pl1-f196.google.com (mail-pl1-f196.google.com [209.85.214.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5EB7606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5EB7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tu7/6V7P
Received: by mail-pl1-f196.google.com with SMTP id d9443c01a7336-2f0634667aaso1675165ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269046; x=1797873846; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DWWxUfEiGp2UFkegr02TrpCahXfCJOG5GNq6zVJq5hc=;
        b=Tu7/6V7PsRYoY5i8Ze4FTv27yN0hrIn0Ft4NdupyUwGgKpsy/Oy/Yvkev7y1jedjDk
         OjnXN9ieo8w7SRxP7PAIeoT0xLdhI89U1D/b7EPrboYrN1tzb48PvBTnjWrtbgvkcV8n
         gYYZlwcLoCpIGPdgKvwjmYS4AAraWqbzYSIJV1+hgL3WiBnKuLffWAt7ZyAzgt4EVuKQ
         463jle57l2lg5eDOrGM5uCsM6jGH3FY7qpChyvhLqf2wL202Elt8IAxdfQUs0bBoqxJx
         yXbM+RVRhpWHN462d9zjvi3at9QVEnks9Tg0P5Td3OWfw4I6yhkWkYafbaCegwuXmsP7
         PrpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269046; x=1797873846;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DWWxUfEiGp2UFkegr02TrpCahXfCJOG5GNq6zVJq5hc=;
        b=zbZRnC+P5hJfGPXc1h5a1R9/6+za8r192MeSYHvzJ/FlryT3YxbRkGe8YG2n1/NLDB
         5hn8h80Gt8NlyfL/E4iVw9mlzFJL1X1x7A2NM7qX4EfJYbKUG0HwecJjaFlew0EKC+z2
         MaUBqbWVf7A7n6i93squwrBxH1U6MpL/R6VEZycatrf7HmExshxoy69IdfOLBfE6lqGR
         54MLrM+cDgOelBEHesu0MppTsHnQkxGsMM0I4EO7LG+O3xyt3foEQv2Gy2q9FhbRvsjy
         cR6JpBerMSGHQ5gRbDwHgbefNUs/4r9jPKSYOqkEgijwYsjGE3H9MqntOO83ksuhsBE0
         qVTw==
X-Forwarded-Encrypted: i=1; AL+hErGaQuzlVVqOQzRQj0GFQkqql0/ucOIr4YiTM+p18NZUMSexslJ1/94VE5QWxF1ejNG+4Z/r+xpUOzPdhOw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSxQzZfoVjWw8EdDyp8KcvrJcheW0j/NqiRE5W5elOcK4LMd30
	eircQFPTosSQ4vum/anUbbmmihOO4pXHo5LuR2X9aw5yR7Mi7UXr8qYgda7cbJbJUrFvWQKO4bU
	=
X-Gm-Gg: AZFdTZe5riVl45tdVp/JLJ3Cq9DP3JqIsgSdfLaW4fgHFRI/Yc79YhXthd1MPy+mCo0
	IpB7tDLCdkh79qog61dGEeCbFuBjBrUr7v2CCkc6N/Jam8H21xEsyFIvXqtzdd4ZEyAM+quW1HC
	xJs/TKEyFJ9C8zTKja8Y/X93v0i8aARqNW4TEehIv2eXkj7UPlcaJ35PolxbHsCWVwUtm6pEwey
	gVYRuQYXF+MMGa4JJUQFed92qGuSGo1He1HjAL4R+71KXPKnjmFggvnq4Q/dKKXm7bic3xNH5iy
	psM1mDgjF94FoN4KXOPO5CDVpcRhLlEGRzijY7t0vp557xQW+EkpH2snG+XdAlKGr4oCA7Zxv/Y
	r1p/Nx/OSBSim++yzjRuduYFuS6YVtPI1s1aM7jHghX9uEOrtIBAflLaI76fMZtYNcYewaV2iwF
	0KtX1jFQEsSzDSFjXz+eqDBTksY5OG24PlYFXmTUYC1L/EsFTioINNCNQzOX/az4wQM3+fhK8EM
	1l+EUHuRzzhUR4zncp8n4k9vmYDFuyEo1dOpKcAHw0OeKCC0jIre/rjadP71UDo9IevLH8zqxt6
	q4vMIkRWEB5/rMokza/KUcBRQLyerFxuoNttKKPnQgZe7Dljdlfvw0fADPxsVDJpm3/Md+wRSP4
	qFV8fSKn26xU=
X-Received: by 2002:a17:902:cece:b0:2e9:199c:f800 with SMTP id d9443c01a7336-2f4fb009a0dmr5031865ad.37.1797269045784;
        Mon, 14 Dec 2026 09:24:05 -0800 (PST)
Received: from mac (ec2-13-115-89-227.ap-northeast-1.compute.amazonaws.com. [13.115.89.227])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307aa49sm51280495ad.25.2026.12.14.09.24.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 09:24:05 -0800 (PST)
From: mahuixin <enjoyyourlife615@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: Julian Braha <julianbraha@gmail.com>,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] scripts: checkkconfigsymbols: scan typed defaults
Date: Tue, 15 Dec 2026 01:23:44 +0800
Message-ID: <20261214172344.83771-1-enjoyyourlife615@gmail.com>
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

The undefined-symbol checker skips the Kconfig statements that combine
a type declaration with a default value. It misses symbols referenced
only by such a default or its if condition.

Scan def_bool, def_tristate, def_string, def_int and def_hex for explicit
symbol references. Respect continued expressions and help indentation.
Skip comments, quoted strings and macro expansions. Kconfig also
accepts hexadecimal defaults without a 0x prefix, so ignore a bare hex
literal in the default value while still checking its if condition.

Tested the command-line checker on inputs accepted by olddefconfig. It
reported all 11 expected diagnostics for the typed-default cases and
all 24 expected diagnostics in the earlier regression fixture, without
flagging the negative controls. Scanning 1949 Kconfig files from the
Kbuild base found 214 additional file and symbol reference pairs and
no new undefined symbols.

AI assistance: OpenAI Codex identified the original coverage gap,
evaluated the Sashiko review, prepared the change and changelog, and
ran the comparison and regression tests.

Signed-off-by: mahuixin <enjoyyourlife615@gmail.com>
---
Changes in v2
- Scan def_string, def_int and def_hex as well as def_bool and
  def_tristate, following the Sashiko review.
- Ignore unprefixed hexadecimal literals in the def_hex default value
  while preserving symbol references in the condition.
- Rebase onto the current Kbuild for-next and rerun the checker tests.

v1 discussion
https://lore.kernel.org/r/20261213163151.62802-1-enjoyyourlife615@gmail.com/

 scripts/checkkconfigsymbols.py | 100 ++++++++++++++++++++++++++++++++-
 1 file changed, 98 insertions(+), 2 deletions(-)

diff --git a/scripts/checkkconfigsymbols.py b/scripts/checkkconfigsymbols.py
index 183c4f835..8a665b9ed 100755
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
@@ -35,6 +37,14 @@ REGEX_SOURCE_SYMBOL = re.compile(SOURCE_SYMBOL)
 REGEX_KCONFIG_DEF = re.compile(DEF)
 REGEX_KCONFIG_EXPR = re.compile(EXPR)
 REGEX_KCONFIG_STMT = re.compile(STMT)
+REGEX_KCONFIG_TYPE_DEFAULT = re.compile(
+    r"^\s*def_(bool|tristate|string|int|hex)(?![\w$-])")
+REGEX_KCONFIG_HEX_DEFAULT = re.compile(
+    r"^[\s(]*[0-9a-fA-F]+(?![\w$-])[\s)]*(?=if(?![\w$-])|$)")
+REGEX_KCONFIG_HELP = re.compile(r"^[ \t]*help[ \t]*(?:#.*|\\)?$")
+REGEX_TYPE_DEFAULT_TOKEN = re.compile(r"""#|\\$|\$\(|["']""")
+REGEX_KCONFIG_WORD = re.compile("[" + re.escape(KCONFIG_WORD_CHARS) + "]+")
+REGEX_KCONFIG_SYMBOL_WORD = re.compile(r"[a-z_]*[A-Z0-9][a-z_]*[A-Z0-9]\w*")
 REGEX_FILTER_SYMBOLS = re.compile(r"[A-Za-z0-9]$")
 REGEX_NUMERIC = re.compile(r"0[xX][0-9a-fA-F]+|[0-9]+")
 REGEX_QUOTES = re.compile("(\"(.*?)\")")
@@ -411,6 +421,68 @@ def get_symbols_in_line(line):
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
+def get_type_default_symbols(line, remaining_lines, default_type):
+    """Return explicit symbol references in a typed default."""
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
+    expression = " ".join(parts)
+    if default_type == "hex":
+        # A hex default can be a literal without a 0x prefix.
+        expression = REGEX_KCONFIG_HEX_DEFAULT.sub("", expression, count=1)
+
+    return {word for word in REGEX_KCONFIG_WORD.findall(expression)
+            if REGEX_KCONFIG_SYMBOL_WORD.fullmatch(word)
+            and not REGEX_NUMERIC.fullmatch(word)}
+
+
 def parse_kconfig_files(args):
     """Parse kconfig files and return tuple of defined and references Kconfig
     symbols.  Note, @args is a tuple of a list of files and the @ignore
@@ -442,9 +514,33 @@ def parse_kconfig_file(kfile):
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
+            elif match := REGEX_KCONFIG_TYPE_DEFAULT.match(line):
+                references.extend(get_type_default_symbols(
+                    line[match.end():], remaining_lines, match.group(1)))
+                continue
+
         line = line.split("#")[0]  # ignore comments
 
         if REGEX_KCONFIG_DEF.match(line):

base-commit: c2e403c6f5459fa5a05303b9b798656c4cc5fc94
-- 
2.50.1 (Apple Git-155)

