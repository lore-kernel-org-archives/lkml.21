Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797302241;
	b=G3zn0ZRUWy23Y7UVCOfzPqGVrjKBPoTkwMRYU0AHGLUEqNzC4Y8KvKRT3fOkGQb6XavQ
	 abAymJjUtK/PGDGjlCl6tvyKKT7z6E3yJ3DE39HGhCS6x8DX0qiS4Vx3G3p97qcLxxWCP
	 sDlViaaJi09JSfetm9YlgB1bdu2LbSwzda/QzVZzOLQ9SuNkVuxacqLAW0vWc0HM3UT9f
	 8kG4X7TpCGgZizhoZJ+sC9ICaE8SNYSN5UJDZMboty/AH2HLw9v/g0OnqehyYhVQfnQ3l
	 1GJRyDXV7A9aHWVnlmAwdd3YLEV2A07vzSwF7Sch5gIBGli9tadNvG2HXqtrszwXXGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=aDZ3R7QRSsAvNJL1JUsc9k7fkBayARCy91RCfAErjY4=;
	b=HbyWiGj9tBG+WhB/Q2U2qp7d4AxAKZvjGH5smX+lFsPRvXJ2OxifuFCmtG9G8Kgtvv4H
	 RCpBzrMUIECtempRSxcLsMoOmniTYog4885XqFgMDqPuS95ByefibNzPlWUk5X9KF+kGj
	 bdYCrYVeZ7ztlsmXcIS5Ei3yphzh6cigOOuwr8PiPPN3HGcR2vlFRhNdQ3Ec3UFSMIzaB
	 XSbiBJdaDf8VHugW9hZ81XmDMbMfqRUiINewPA3neSzX6LqNZlgN61u4KwmnYkqFs19ZN
	 StnI8MPdYxZKd22DQwvD3v4/kcbvfqmBSk1W3rhgUblYO4wEDbhCbIthEcrIV7B6L7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhieP4Iz;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 238D4606A338
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:37:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 238D4606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhieP4Iz
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a32576da88so148657f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:37:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797302239; x=1797907039; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aDZ3R7QRSsAvNJL1JUsc9k7fkBayARCy91RCfAErjY4=;
        b=uhieP4Izpx6kEwupxB3/p5fXbnMi5zNOrZPNqP4z3B7q6CbRog4VaXaa0vdBVqCWoH
         ZpXSaUZOeXpe/jbiTg4l5utYEVkSIIB5rwFlg+3Yokyp44jx06PdUmbfla4p4Oe5xl3p
         vUKYMP+CQJNUKFc7ctBD76BxIqcwnMxKsEqIk6BLiHQBKaRTen54+U8A8Cz6bWz+ByOR
         z7nGqwToMg45iPLf5E4CSXROzBI0hm6VifmvuPzKiRr3sGfukT+DCqFYw1cGfBQDsvcV
         oS5zmc2fNUFwVhEeTbiTp4AlJT9u6GfzryKcfiGS57ZJ2jg+qmJK0HnNHZVLt5VEP+sv
         opvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797302239; x=1797907039;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aDZ3R7QRSsAvNJL1JUsc9k7fkBayARCy91RCfAErjY4=;
        b=hmxMbInZYDgEM/E+4AhTJYC9Vd0m9YTc2lidlaKAui2YTvJwWrxpBHk26QtAw2RumF
         4bTtcxmA0DKq/bH2nGLxTwPC0TuOTue6qUqbNS9laNKvBEzj+ac4UBgRGwIU4muBVXEg
         Al9f46yD7FkHPW1VsOxMTgSyE3Ext7JXWEcKX5pJn5IpqNr1vuQcdqJpt/9GkIdYWd3e
         adjM4eHJWHnvQCvd6SD75i8nisVusjOJnKpQt8UVGCWbOBbodn7to8bqbWdptuJm1g9n
         9jn4fMh+OBkpd1F7xQCbAbD5+Ij2lsX4Vs2p+oL2gB2ZI0UIyYgg7gjHr2TrHE8qjWLL
         bBwg==
X-Forwarded-Encrypted: i=1; AL+hErHQ7ZVlptX+1KvuXnIbI0tw1oSGYOWwpPQ4gIBsDAd+mPBwxj/dessYNzG+jbM5vqelGPbaOeoSlhCAFC8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Ctnpbt2626+vemhJR7aP3hbBkagt2PsZ/IiaRVzS75CvMlKuK
	/AitkVZvuASBnOoChjjub8xesVD3lRIVX8A0z+mTdfGL6g39ndx/4U5W
X-Gm-Gg: AZFdTZfSiDGOdL9noRs+K7sySnFRntUbcGq3+459SHW0HpUwu9LSmFiyrmyrOtFsX02
	9wuuwGWoUKzuOHU9Kz95TjveFd5GjaDVzooAH8iHUNmU94X60bb+EICvcTZ1GLaP7+oQ0IcQxD2
	ngC8agLJf38tCuLNrizpVMxtNV8Efwdm8QQKWrv7IxhEmmK6ivbhASFT6w91K7CyoCsqAWFCINy
	IPDNzpLcHC6mFkl68Kg23LE+BpTyJccug9GmDf+cRWc1N0y6BNdxAErM+ERri1pr3ryxrXjgjxv
	aBXrmqMX41x53gpalrJb7TfRUvOc10bDJf4qWrL0rrQy569Nhes09vQ9kpL9TIvHJj/GDc65uSX
	lW5TFkoph1LWp+t0gaz1pxR/aSkwQT7ifxRa5ONs6Vovn3GkN4bwCQtS0zWrHPHm2wHDU31OiuA
	KPlVazXfAGVa/LQbRS8W70MGJU8mCKo3ZEmo5pCJpS5deEqu7ltfd9F3XybVSuXvKOxXLyfn5hB
	Qbyr8QTgiH4l9ZQV1WK9rd2ybbpDqL8CO94oCsq+U8a9XD43uiPXlfYhwL4QBYSU152yl/O9toq
	o3hkeDukRnINXZAQ/xiHPH/4j+lSuC0er7U6Y33d9r1inGmvOqQnGgLlicY76op2Db9LkZezZjq
	Ntc+4aymeaGBxUBfS
X-Received: by 2002:a05:600c:1d23:b0:4a6:44b:2593 with SMTP id 5b1f17b1804b1-4bc368cc6a6mr139273285e9.29.1797302239474;
        Mon, 14 Dec 2026 18:37:19 -0800 (PST)
Received: from [127.0.0.2] (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7dbb6sm17394385e9.1.2026.12.14.18.37.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:37:19 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
From: Julian Braha <julianbraha@gmail.com>
Date: Tue, 15 Dec 2026 02:37:13 +0000
Subject: [PATCH v2 2/3] scripts: use the high hash bits to select host hash
 table buckets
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
Message-Id: <20261215-b4-hashtable-fix-v2-2-36e49820a90e@gmail.com>
References: <20261215-b4-hashtable-fix-v2-0-36e49820a90e@gmail.com>
In-Reply-To: <20261215-b4-hashtable-fix-v2-0-36e49820a90e@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>, 
 Sami Tolvanen <samitolvanen@google.com>, 
 Julian Braha <julianbraha@gmail.com>, linux-kernel@vger.kernel.org, 
 linux-modules@vger.kernel.org, linux-kbuild@vger.kernel.org, 
 torvalds@linux-foundation.org, ljs@kernel.org, david.laight.linux@gmail.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4976; i=julianbraha@gmail.com;
 h=from:subject:message-id; bh=3ZoBptsI8sYcqyfmhKFp+QoTt4JorV+5x3pAqdRvn6Q=;
 b=owGbwMvMwCV2ZGrzIdbiQgXG02pJDNkKy++cfiHAbn9JtDFsskZuCJ/t+pm1n7/HrBFTW/FjR
 0r2B4UfHaUsDGJcDLJiiiy/Vlmm/n7tIS5Y4+sMM4eVCWQIAxenAEzkXCHD/+qEgy4GcilbE5J/
 9Re/2inhOWln8qo5z7k50n81ZnOZsTEyXD+QuMwihMmx4TMfgybPnFf3H95UfT21/taWlWV+AjG
 1HAA=
X-Developer-Key: i=julianbraha@gmail.com; a=openpgp;
 fpr=DEF5E89D3A6C6B7C39450AA90664101D2FC252D1

As Linus noted when reporting the 'make oldconfig' performance issue,
when the kernel's internal hash table implementation was copied over for
Kconfig to use, it also passed '(key) % HASH_SIZE(table)' to hash_head()
causing it to use the low hash bits to select the bucket.

To keep the hash table interface simplified (since all of the host hash
tables have constant sizes), let's keep track of the size within the
implementation. To do this efficiently, we make the hash table a union and
track the hash table size in the array length of its 'hash_bits' field.

Add HASHTABLE_DEFINE_EXTERN() so Kconfig can define its two tables
with the same types as their extern declarations.

With this change, the longest bucket chain is shortened from an average of
631 entries to 35, and the number of occupied buckets also increases from
an average of 6,316 to 16,382 out of 16,384. Benchmarks used across 100
runs of 'make oldconfig' on x86-64.

Reported-by: Linus Torvalds <torvalds@linux-foundation.org>
Closes: https://lore.kernel.org/all/CAHk-=wi_GuySe0L-uCAM2+nScCLYGBp5BLi6UUPR1gALmNM_3w@mail.gmail.com/
Suggested-by: Linus Torvalds <torvalds@linux-foundation.org>
Acked-by: Linus Torvalds <torvalds@linux-foundation.org>
Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
 scripts/include/hashtable.h | 29 +++++++++++++++++------------
 scripts/kconfig/expr.c      |  2 +-
 scripts/kconfig/symbol.c    |  2 +-
 3 files changed, 19 insertions(+), 14 deletions(-)

diff --git a/scripts/include/hashtable.h b/scripts/include/hashtable.h
index c529caa83775..78d63eb96fc4 100644
--- a/scripts/include/hashtable.h
+++ b/scripts/include/hashtable.h
@@ -5,15 +5,23 @@
 #include "array_size.h"
 #include "list.h"
 
-#define HASH_SIZE(name) (ARRAY_SIZE(name))
+#define HASHTABLE_DECLARE(name, bits)			\
+	union {						\
+		struct hlist_head hlist[1 << (bits)];	\
+		char hash_bits[bits];			\
+	} name
 
-#define HASHTABLE_DECLARE(name, bits)		struct hlist_head name[1 << (bits)]
+#define HASHTABLE_DEFINE(name, bits) \
+	HASHTABLE_DECLARE(name, bits) = { { [0 ... ((1 << (bits)) - 1)] = HLIST_HEAD_INIT } }
 
-#define HASHTABLE_DEFINE(name, bits)						\
-	HASHTABLE_DECLARE(name, bits) =						\
-			{ [0 ... ((1 << (bits)) - 1)] = HLIST_HEAD_INIT }
+/* Define a table already declared extern with HASHTABLE_DECLARE() */
+#define HASHTABLE_DEFINE_EXTERN(name) \
+	typeof(name) name = { { [0 ... HASH_SIZE(name) - 1] = HLIST_HEAD_INIT } }
 
-#define hash_head(table, key)		(&(table)[(key) % HASH_SIZE(table)])
+#define HASH_BITS(name) (sizeof((name).hash_bits))
+#define HASH_SIZE(name) ARRAY_SIZE((name).hlist)
+
+#define hash_head(table, key)	(&(table).hlist[(unsigned)(key) >> (32-HASH_BITS(table))])
 
 static inline void __hash_init(struct hlist_head *ht, unsigned int sz)
 {
@@ -26,11 +34,8 @@ static inline void __hash_init(struct hlist_head *ht, unsigned int sz)
 /**
  * hash_init - initialize a hash table
  * @table: hashtable to be initialized
- *
- * This has to be a macro since HASH_SIZE() will not work on pointers since
- * it calculates the size during preprocessing.
  */
-#define hash_init(table) __hash_init(table, HASH_SIZE(table))
+#define hash_init(table) __hash_init((table).hlist, HASH_SIZE(table))
 
 /**
  * hash_add - add an object to a hashtable
@@ -58,7 +63,7 @@ static inline void hash_del(struct hlist_node *node)
  */
 #define hash_for_each(table, obj, member)				\
 	for (int _bkt = 0; _bkt < HASH_SIZE(table); _bkt++)		\
-		hlist_for_each_entry(obj, &table[_bkt], member)
+		hlist_for_each_entry(obj, &(table).hlist[_bkt], member)
 
 /**
  * hash_for_each_safe - iterate over a hashtable safe against removal of
@@ -70,7 +75,7 @@ static inline void hash_del(struct hlist_node *node)
  */
 #define hash_for_each_safe(table, obj, tmp, member)			\
 	for (int _bkt = 0; _bkt < HASH_SIZE(table); _bkt++)		\
-		hlist_for_each_entry_safe(obj, tmp, &table[_bkt], member)
+		hlist_for_each_entry_safe(obj, tmp, &(table).hlist[_bkt], member)
 
 /**
  * hash_for_each_possible - iterate over all possible objects hashing to the
diff --git a/scripts/kconfig/expr.c b/scripts/kconfig/expr.c
index 27278830de98..26b0a64b5cb5 100644
--- a/scripts/kconfig/expr.c
+++ b/scripts/kconfig/expr.c
@@ -16,7 +16,7 @@
 
 #define DEBUG_EXPR	0
 
-HASHTABLE_DEFINE(expr_hashtable, EXPR_HASH_BITS);
+HASHTABLE_DEFINE_EXTERN(expr_hashtable);
 
 static struct expr *expr_eliminate_yn(struct expr *e);
 
diff --git a/scripts/kconfig/symbol.c b/scripts/kconfig/symbol.c
index 87b88b6feeaa..c20cd000c273 100644
--- a/scripts/kconfig/symbol.c
+++ b/scripts/kconfig/symbol.c
@@ -971,7 +971,7 @@ bool sym_is_choice_value(const struct symbol *sym)
 	return !list_empty(&sym->choice_link);
 }
 
-HASHTABLE_DEFINE(sym_hashtable, SYMBOL_HASH_BITS);
+HASHTABLE_DEFINE_EXTERN(sym_hashtable);
 
 struct symbol *sym_lookup(const char *name, int flags)
 {

-- 
2.56.1

