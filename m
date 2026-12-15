Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797302240;
	b=egaOJhv761P3HRbtXeUf4S9ba0UWv5SZgZKkAuAjwbeuqG6pSveYV9g5rusxW2prPEyO
	 NHKz6N7OrsM2FtOTM0k2EJdQ9kltCEsvGEZ5G2rdc0lmBqQk/y2SlwiWxM8dLa15gtjl7
	 EjTKC9TduOu7W89qSt44+ulCtsYBL/zL0yvtZct5YLv9UaW134G0Dn6dPT1MN0cndycgx
	 oO+NR+qwBv79E73kGDRVZ/3LoGLjzYNIuaXPVxiTfmTcpiW721W/0z7bpmyp9+ENNWjlb
	 mx1o6FTHPxbwyoaymG9PsssNuEnpcn8xXiEQCbqqze6bQwXv3jyD1Oe3ypWnq4nIkuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=a8C86+Ms9zXJq8hkmem4hC1Y5ALjGfm/d+6GfUt6Jz8=;
	b=1ZDWbMRAquLjpjT0UFzZ7JGSUrcwkssD/05vIkAhQhGWWwFsvy92cDa7x9+pTjbFzQPf
	 Wd1TJXHMbqIkVWUAgIc2zCZ5eLl3ivaLxxQ6yaxHRT1waq8JnkBHVx6FVE0VXB1FOacug
	 flZr5jdjNztdARdnUxmgeBSAOuMlFybUtk3R+P6sPZviPXUafSZ9hk9/YaPUeAIUG76EF
	 +Ex5FRcXFZIjHhWmu18qKnY38cs2gmgcloHxlybnjjMgVJqRH5bz/hkZDGqfVDYqa8VNy
	 ju30GjrUX17eyi6t/oLGA3cmKai0HvtgCo4/1uTWQDIoLKU9ETqSF02jHW6dGmHk9Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=olN+SRdi;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 691E6606A32D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:37:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 691E6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=olN+SRdi
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso2296945e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:37:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797302239; x=1797907039; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a8C86+Ms9zXJq8hkmem4hC1Y5ALjGfm/d+6GfUt6Jz8=;
        b=olN+SRdinG+7m/T+T7oqJDvPUF+XUpLMy+L//9bbBEjSrtULKfh5QlixdrjEAao5zA
         xJ38yblDqAqoHKd4lygIYUF1rDNIqfJ/Bpn+Xv/++Gkyl7nlmJWgaTGRII6+JoFMoiRZ
         M0K+kGkuopjX53iYeqZEKWhudKlQdC1y8vpO7b9rzEp5fkB5R7UhHf5Xk8TG2ZnBSn7c
         43dKRw/IOqtsk2BJEH4g0pGhWTBV+e1Fuy3TmfPx7kGQz5JMmiMwK7FnZJW8DZNcfrW5
         KVv/eJcwjEowXypsBu31vFcB76rHPaWIK1vhjtJv8LLZDqWFFZJmX0sWYRl73wiZVtxb
         54UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797302239; x=1797907039;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a8C86+Ms9zXJq8hkmem4hC1Y5ALjGfm/d+6GfUt6Jz8=;
        b=uIeb81+5zUpcAKJtKJkDv1THgNqana/q5Yk5wY1M+V87+wSF/TI/iMfIyLJ8sFZLQB
         FQrHqfT2hypJR7LImfrQv2wmxN8ewQ4dDiXyor6zybVkDbYLk70/HMPc8c/Ugex1l/1H
         kyucuJSbkx43MVNHI9UnYbLBy+iGD2IGJ/D7IbRYokTu720MQJPjzjNWOC+u7BtGW2C9
         KK+Q5K13V8lOQHqmWdUSc8RbrG+4a5SpifUsZf+8g8rkQ+fBiSQ/me3VdVE8++LZUJ3p
         v3fsoaOHy+eBA2u2fDI6pM13Hyt5B5VX6jbXddyL/6Qp/ahUSiFdy4pUnDTJ2yPS6obt
         /MhA==
X-Forwarded-Encrypted: i=1; AL+hErE44vC9mJ9Zj5NBE1HhMRdPzmx45V4O3tPvyTk0zwJqMeCR+UWmlCfb4hTQZWlvapdyj8ETik4qEqwrcSw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8tUICaFePlnYQSY3BgbgcmV3g+YQlcT+bbEf4ZL3gz5pJ22RTr
	nVB/ew/jrlBEG3b9jNKwwnxt5jRQCEM03XgOc7fw0SK5xyW8OXNJkkHU
X-Gm-Gg: AZFdTZe6pgNaxcplf6MbIxuoJUSvgAuNTOOrdnw6r9LnoeTMmyXNr/I2DX0B6zhcRb3
	HGajSv63sVYQsv00W0cVfPJA3taZ81PxSHLN/zVDRoh59F/H/yUEq9iKYo/LJz/FyvgmqEoyCsX
	2xjJ7u5j1q3jRcgJNruUhGVk+CQaGpuuEPl58eryAx7mMumSc15rZAord+JfOBH8nmtkqUiS7IV
	4k6goQII0e5gXJQ2MfuR+YVVFP5rcKzF4a87GmYvrGnpr+QZ3DrgdrTu8244wh4nNBxQGckqk5P
	9eVN2BUleosOBT6Z30+ffLeSw/QQqY215v7kT0CuHEZnMaWRGvTkYb7gP9T+xd8ja0BQoiN+Vit
	cy+eU7KgHZ/3xal0sVkyK0CUKu+TuBfn37emG9SbLsWWvceDv0lV3Vxksw5sqN52dt/azD5UBNM
	c5T/FRjwET/0sxurcMTjNm5yl7Bzh89UXmogAoivMW1lXyH4ctSEJNpxgP+zoJL1jzXUquljEgb
	2LniRQdpcvhEOxBRQmSc1OD/uo0y1DSHlt/XCK6UQaQ0g8EFMeTDzG4HM12vvV3ENBF2RR1F98O
	4SjiHGJOcdP2v27DRsFwBsG5F+fRmo1a4pu0ckuuYDbJLUbbWWT60qT+oIp2TF+PY1QVjT2T0eW
	HfPeJDNKTWjyjLakzaqLJiGQgRH2cQH+CK6u42ok=
X-Received: by 2002:a05:600c:5395:b0:4bd:8327:c400 with SMTP id 5b1f17b1804b1-4bd8b919cc2mr15489505e9.9.1797302238623;
        Mon, 14 Dec 2026 18:37:18 -0800 (PST)
Received: from [127.0.0.2] (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7dbb6sm17394385e9.1.2026.12.14.18.37.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:37:18 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
From: Julian Braha <julianbraha@gmail.com>
Date: Tue, 15 Dec 2026 02:37:12 +0000
Subject: [PATCH v2 1/3] scripts: add bit count parameter back to the host
 hash table functions
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-b4-hashtable-fix-v2-1-36e49820a90e@gmail.com>
References: <20261215-b4-hashtable-fix-v2-0-36e49820a90e@gmail.com>
In-Reply-To: <20261215-b4-hashtable-fix-v2-0-36e49820a90e@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>, 
 Sami Tolvanen <samitolvanen@google.com>, 
 Julian Braha <julianbraha@gmail.com>, linux-kernel@vger.kernel.org, 
 linux-modules@vger.kernel.org, linux-kbuild@vger.kernel.org, 
 torvalds@linux-foundation.org, ljs@kernel.org, david.laight.linux@gmail.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=8144; i=julianbraha@gmail.com;
 h=from:subject:message-id; bh=3LmLdtVrZUwf8jvFSf9O41jyVF9JBAkZqQheCx7fZxw=;
 b=owGbwMvMwCV2ZGrzIdbiQgXG02pJDNkKy+/Mvp5TvfXI0++FH96dftez5deqNQFJJey3Qzl/n
 WdYaXx1f0cpC4MYF4OsmCLLr1WWqb9fe4gL1vg6w8xhZQIZwsDFKQATmZ3CyHBKx4MzULfozIop
 bp0qB6K1N9Qsdn4Q58nwnGN16ZYfcTsY/hec4GBYxukZ5n/1+6Ic1ddRqe/FiplOHdX+OfXb69z
 wIE4A
X-Developer-Key: i=julianbraha@gmail.com; a=openpgp;
 fpr=DEF5E89D3A6C6B7C39450AA90664101D2FC252D1

This partially reverts commit 0a3128e75108 ("kconfig: add macros useful
for hashtable").

As Linus noted when reporting the 'make oldconfig' performance issue,
when the kernel's internal hash table implementation was copied over for
Kconfig to use, it also improperly simplified the parameters of
DECLARE_HASHTABLE() and DEFINE_HASHTABLE() to take "sizes" instead of the
actual number of bits.

Revert this simplification and update the callers of HASHTABLE_DECLARE()
and HASHTABLE_DEFINE() accordingly.

Suggested-by: Linus Torvalds <torvalds@linux-foundation.org>
Acked-by: Linus Torvalds <torvalds@linux-foundation.org>
Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
 scripts/gen_lineinfo.c                | 2 +-
 scripts/gendwarfksyms/die.c           | 2 +-
 scripts/gendwarfksyms/gendwarfksyms.h | 2 +-
 scripts/gendwarfksyms/kabi.c          | 2 +-
 scripts/gendwarfksyms/symbols.c       | 4 ++--
 scripts/gendwarfksyms/types.c         | 2 +-
 scripts/genksyms/genksyms.c           | 2 +-
 scripts/include/hashtable.h           | 8 ++++----
 scripts/kconfig/expr.c                | 2 +-
 scripts/kconfig/internal.h            | 8 ++++----
 scripts/kconfig/symbol.c              | 2 +-
 scripts/kconfig/util.c                | 2 +-
 scripts/mod/modpost.c                 | 2 +-
 13 files changed, 20 insertions(+), 20 deletions(-)

diff --git a/scripts/gen_lineinfo.c b/scripts/gen_lineinfo.c
index 38bacbd11538..653c6772fb52 100644
--- a/scripts/gen_lineinfo.c
+++ b/scripts/gen_lineinfo.c
@@ -146,7 +146,7 @@ static struct file_entry **files;
 static unsigned int num_files;
 static unsigned int files_capacity;
 
-static HASHTABLE_DEFINE(file_hashtable, 1U << 13);
+static HASHTABLE_DEFINE(file_hashtable, 13);
 
 /* Monotonic row counter; see the seq tie-break in compare_entries(). */
 static unsigned int next_seq;
diff --git a/scripts/gendwarfksyms/die.c b/scripts/gendwarfksyms/die.c
index 052f7a3f975a..d475f4a71207 100644
--- a/scripts/gendwarfksyms/die.c
+++ b/scripts/gendwarfksyms/die.c
@@ -9,7 +9,7 @@
 #define DIE_HASH_BITS 16
 
 /* {die->addr, state} -> struct die * */
-static HASHTABLE_DEFINE(die_map, 1 << DIE_HASH_BITS);
+static HASHTABLE_DEFINE(die_map, DIE_HASH_BITS);
 
 static unsigned int map_hits;
 static unsigned int map_misses;
diff --git a/scripts/gendwarfksyms/gendwarfksyms.h b/scripts/gendwarfksyms/gendwarfksyms.h
index 32cec8f7695a..ad6ff6b8a5c3 100644
--- a/scripts/gendwarfksyms/gendwarfksyms.h
+++ b/scripts/gendwarfksyms/gendwarfksyms.h
@@ -208,7 +208,7 @@ void die_map_free(void);
 
 /* A cache for addresses we've already seen. */
 struct cache {
-	HASHTABLE_DECLARE(cache, 1 << CACHE_HASH_BITS);
+	HASHTABLE_DECLARE(cache, CACHE_HASH_BITS);
 };
 
 void cache_set(struct cache *cache, unsigned long key, int value);
diff --git a/scripts/gendwarfksyms/kabi.c b/scripts/gendwarfksyms/kabi.c
index e3c2a3ccf51a..61b68a6d13a5 100644
--- a/scripts/gendwarfksyms/kabi.c
+++ b/scripts/gendwarfksyms/kabi.c
@@ -87,7 +87,7 @@ struct rule {
 };
 
 /* { type, target } -> struct rule */
-static HASHTABLE_DEFINE(rules, 1 << RULE_HASH_BITS);
+static HASHTABLE_DEFINE(rules, RULE_HASH_BITS);
 
 static inline unsigned int rule_values_hash(enum kabi_rule_type type,
 					    const char *target)
diff --git a/scripts/gendwarfksyms/symbols.c b/scripts/gendwarfksyms/symbols.c
index 42cd27c9cec4..1f302c993a84 100644
--- a/scripts/gendwarfksyms/symbols.c
+++ b/scripts/gendwarfksyms/symbols.c
@@ -9,9 +9,9 @@
 #define SYMBOL_HASH_BITS 12
 
 /* struct symbol_addr -> struct symbol */
-static HASHTABLE_DEFINE(symbol_addrs, 1 << SYMBOL_HASH_BITS);
+static HASHTABLE_DEFINE(symbol_addrs, SYMBOL_HASH_BITS);
 /* name -> struct symbol */
-static HASHTABLE_DEFINE(symbol_names, 1 << SYMBOL_HASH_BITS);
+static HASHTABLE_DEFINE(symbol_names, SYMBOL_HASH_BITS);
 
 static inline unsigned int symbol_addr_hash(const struct symbol_addr *addr)
 {
diff --git a/scripts/gendwarfksyms/types.c b/scripts/gendwarfksyms/types.c
index 9c3b053bf061..adf2e82410bb 100644
--- a/scripts/gendwarfksyms/types.c
+++ b/scripts/gendwarfksyms/types.c
@@ -100,7 +100,7 @@ static void type_expansion_append(struct type_expansion *type, const char *s,
  * const char *name -> struct type_expansion *
  */
 #define TYPE_HASH_BITS 12
-static HASHTABLE_DEFINE(type_map, 1 << TYPE_HASH_BITS);
+static HASHTABLE_DEFINE(type_map, TYPE_HASH_BITS);
 
 static int __type_map_get(const char *name, struct type_expansion **res)
 {
diff --git a/scripts/genksyms/genksyms.c b/scripts/genksyms/genksyms.c
index 83e48670c2fc..d1b8f36d63c7 100644
--- a/scripts/genksyms/genksyms.c
+++ b/scripts/genksyms/genksyms.c
@@ -24,7 +24,7 @@
 #include "genksyms.h"
 /*----------------------------------------------------------------------*/
 
-static HASHTABLE_DEFINE(symbol_hashtable, 1U << 12);
+static HASHTABLE_DEFINE(symbol_hashtable, 12);
 static FILE *debugfile;
 
 int cur_line = 1;
diff --git a/scripts/include/hashtable.h b/scripts/include/hashtable.h
index 45abcb12bfce..c529caa83775 100644
--- a/scripts/include/hashtable.h
+++ b/scripts/include/hashtable.h
@@ -7,11 +7,11 @@
 
 #define HASH_SIZE(name) (ARRAY_SIZE(name))
 
-#define HASHTABLE_DECLARE(name, size)		struct hlist_head name[size]
+#define HASHTABLE_DECLARE(name, bits)		struct hlist_head name[1 << (bits)]
 
-#define HASHTABLE_DEFINE(name, size)						\
-	HASHTABLE_DECLARE(name, size) =						\
-			{ [0 ... ((size) - 1)] = HLIST_HEAD_INIT }
+#define HASHTABLE_DEFINE(name, bits)						\
+	HASHTABLE_DECLARE(name, bits) =						\
+			{ [0 ... ((1 << (bits)) - 1)] = HLIST_HEAD_INIT }
 
 #define hash_head(table, key)		(&(table)[(key) % HASH_SIZE(table)])
 
diff --git a/scripts/kconfig/expr.c b/scripts/kconfig/expr.c
index 2b91d16bf14f..27278830de98 100644
--- a/scripts/kconfig/expr.c
+++ b/scripts/kconfig/expr.c
@@ -16,7 +16,7 @@
 
 #define DEBUG_EXPR	0
 
-HASHTABLE_DEFINE(expr_hashtable, EXPR_HASHSIZE);
+HASHTABLE_DEFINE(expr_hashtable, EXPR_HASH_BITS);
 
 static struct expr *expr_eliminate_yn(struct expr *e);
 
diff --git a/scripts/kconfig/internal.h b/scripts/kconfig/internal.h
index d0ffce2dfbba..dc571d54c18e 100644
--- a/scripts/kconfig/internal.h
+++ b/scripts/kconfig/internal.h
@@ -4,16 +4,16 @@
 
 #include <hashtable.h>
 
-#define SYMBOL_HASHSIZE		(1U << 14)
+#define SYMBOL_HASH_BITS	(14)
 
-extern HASHTABLE_DECLARE(sym_hashtable, SYMBOL_HASHSIZE);
+extern HASHTABLE_DECLARE(sym_hashtable, SYMBOL_HASH_BITS);
 
 #define for_all_symbols(sym) \
 	hash_for_each(sym_hashtable, sym, node)
 
-#define EXPR_HASHSIZE		(1U << 14)
+#define EXPR_HASH_BITS		(14)
 
-extern HASHTABLE_DECLARE(expr_hashtable, EXPR_HASHSIZE);
+extern HASHTABLE_DECLARE(expr_hashtable, EXPR_HASH_BITS);
 
 void expr_invalidate_all(void);
 
diff --git a/scripts/kconfig/symbol.c b/scripts/kconfig/symbol.c
index 27138252c667..87b88b6feeaa 100644
--- a/scripts/kconfig/symbol.c
+++ b/scripts/kconfig/symbol.c
@@ -971,7 +971,7 @@ bool sym_is_choice_value(const struct symbol *sym)
 	return !list_empty(&sym->choice_link);
 }
 
-HASHTABLE_DEFINE(sym_hashtable, SYMBOL_HASHSIZE);
+HASHTABLE_DEFINE(sym_hashtable, SYMBOL_HASH_BITS);
 
 struct symbol *sym_lookup(const char *name, int flags)
 {
diff --git a/scripts/kconfig/util.c b/scripts/kconfig/util.c
index 0809aa061b6a..80969620d24b 100644
--- a/scripts/kconfig/util.c
+++ b/scripts/kconfig/util.c
@@ -14,7 +14,7 @@
 #include "lkc.h"
 
 /* hash table of all parsed Kconfig files */
-static HASHTABLE_DEFINE(file_hashtable, 1U << 11);
+static HASHTABLE_DEFINE(file_hashtable, 11);
 
 struct file {
 	struct hlist_node node;
diff --git a/scripts/mod/modpost.c b/scripts/mod/modpost.c
index 811a45b6e627..350df4c00ef8 100644
--- a/scripts/mod/modpost.c
+++ b/scripts/mod/modpost.c
@@ -235,7 +235,7 @@ struct symbol {
 	char name[];
 };
 
-static HASHTABLE_DEFINE(symbol_hashtable, 1U << 10);
+static HASHTABLE_DEFINE(symbol_hashtable, 10);
 
 /**
  * Allocate a new symbols for use in the hash of exported symbols or

-- 
2.56.1

