Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798779;
	b=QvF66kMGHqv4w6aC8DVnZtjRszFzFnGbboC9b30tuWlK5yFA/7RbVoMVYrK8nZKQG5QU
	 /S0ZTKw/303xCU6P48a1AKDxfqLagDzgeKmNaZtqKcu+Ne0LozgrQTAK9OmN+uY7iXNOR
	 Au4PHi9/YsMFeoI6qRVaGhLA2+mK4TckycmgtnWCk7xLDE7Wd/wJrDFYjcbHQMdHPyvI2
	 dZaKAIx+OEb1Z+hfHl4aD/qBCJMzxOR54beG/FklEwjS2Y2RLaqrGe+QBj0Zuoikliijl
	 DwYwv/5+oxZZEPBzR1DUCt5na/pYcD9G9Rv4/lFP9iDRIM6u1C91/1IgddSxg7PGugw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A7U2Jbji0rlgPA29mGqM7xcw5Bdh4gtNq0aU1GFUumg=;
	b=ydId67LFH+RYtNpdH5UphNhxEjDIltJ4Z5mjrCzZeAgJ5MBe63t/H83w09ma4anYMeJ0
	 xRSHhlWfd04W8HmOdFzSx367yTfBn6Av8IprMafX8/OresIwLgCD+5kSoTIzqZyuZjdSt
	 m8FJ2tV/a6tRKnyb/cq1nkxHxO4JHXncuPDkWbzzQjH1bVgrrQVqFw8W9B8I5qda8Sbps
	 rsVR1U8aEaVP+RR7caw+iMuwluIUItVyeGUoMJaOzDUHkiILpKR30gZotn87CgLDaTS5P
	 nLBcaioRcMEtAucmI9yQQqst40MfUOOQds5AE707tUgYVxTnT6Auia7w1/VM+OAfukQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=bFXMtiob;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3AE8606A33B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 06:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3AE8606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=bFXMtiob
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0458cc9easo6679795ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 22:46:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796798778; x=1797403578; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A7U2Jbji0rlgPA29mGqM7xcw5Bdh4gtNq0aU1GFUumg=;
        b=bFXMtiobYgYGZrFIkIaRXHW6uGuK+7CbyuHbgpJQuq94EG15r8guAo5eGCRTNWMk2g
         lVNnIAf8jYjOVRfhpPI4iv+1QnSe4o/Wi9NdrTmGmyjbrlv2G+jwA0EF5NyRb1Capvwk
         JVUR05+IFvSBT7GnMga8A6ZWctE6K/vMy79v0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796798778; x=1797403578;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A7U2Jbji0rlgPA29mGqM7xcw5Bdh4gtNq0aU1GFUumg=;
        b=NpOy4LY7s4Q4Fxi8Rbre6Zf6uzwdb6vHUHjKqgaYGjR+0xq/WMLr9GlyKE1DDA/L4Q
         o0BwOXzeUdRkmIKQfvmD0vyWTUwYbvlXczRg9ABBz4NEN6SxNTMUiK2po3AexTkDH3DE
         GkGse0pVkV0ZWxUQDIuhxPTE5S3K8TGXGf0prdhQVY9CVK9MaJWNjuEG/RS05OE2eCJ9
         fzqNqJiY1bpUxg2YPK9y1QemUgB29ErlFXZyNPg2Ln3y3rtT7I+S3kQywNq5FIUglh2a
         4i3uIASXIPxm12GO/aZYNm2vaHDFWNBkYZ90IPi61jli4iOEmNpMC0S7aX0JeCrP/cej
         0buw==
X-Forwarded-Encrypted: i=1; AL+hErE+vib69huCD8gbPIw5QFoTy17bRIwIbOEx/jvplp94w2bAodJE1zdTPnDm+3ekm340nbYBWpZrTe3UXx0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqjL454OCkJIzV1UL9DstQCB6Ui6GZZyUwk4L+LWRXTyjdvZsa
	9oAtATyOxAluKpI6RYzqvNOK9ow/pLXaFuNO1oEznaSIwJ1c0aLodoQ2GAkyhL2O4UEQByxBN+d
	x3qY=
X-Gm-Gg: AZFdTZd9+MxuwQvFTH4PbmYrFBvAdockdKLw7avVvuQgCGYvNEYurji7+rx1Wt5QIpp
	L/OcZaZ628vZLH4aGZZhPrhW0BrXoBaW7M8PvKCzGCbxklu6FCTiuKq+d7Ch9RrOMvZi3md/GXI
	IjzwHdkmQY6gi1tW+KG7azYpKABo7V+cSPnbdDdXJIMCFT33JVm7nEDVEHJwFUTSnCgNWvRwYFI
	0KS3/TPYY3xj2pBq+4VJAHeShM2ysIjzbB1b1a6XEKWJhBVJSs5V1QezECJXCC44IGgZS5oW3Fz
	CmyZPUPtQB8UGRpWoW4uX0D5O0Heozh0i/UC0+EgIeTd2TS/lm8gTkbJv5xx/2hJjuAz9Hs+DFo
	BCt+DN/whe9CJUPCcKLuh9/23MSQftiNKnkjoHWTOKLwZjcva3T2dco4T5dK3He5pDK5U7quw2j
	Ih+IYOHkKv7N+xMc+Wk+qkrjnOUxQJLrhU3hBnxCtqVUa279hUzeUL0OgnjyB/H3X0ufX4aCWFZ
	jRlTPz9O/jA/2cfKpjdqEtc3LOimUP2xwTal+A2xOSDnTvKRDjBdYO2FMYwt1LBfKPnPDGoU+PO
	PQ6WJiVGrcsmKm7kOMo6YAj3qUu2fu0qqhPSW/gnVbYlKFVtboZALX7xnkrn/g6TwGfMY9lBuyE
	SNoiIc1lLy3EYg1RR
X-Received: by 2002:a17:903:2f48:b0:2f0:2207:f163 with SMTP id d9443c01a7336-2f42c573204mr16656065ad.59.1796798778196;
        Tue, 08 Dec 2026 22:46:18 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:12cc:5172:e86:7603])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5cc0sm9035575ad.38.2026.12.08.22.46.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:46:17 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Barry Song <baohua@kernel.org>
Cc: Brian Geffon <bgeffon@google.com>,
	Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Xueyuan Chen <xueyuan.chen@vivo.com>,
	Nanzhe Zhao <nzzhao@126.com>,
	Chris Wiseman <chriswiseman@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [RFC PATCH v4 2/5] zsmalloc: introduce lockless zs_class_can_compact()
Date: Wed,  9 Dec 2026 15:45:39 +0900
Message-ID: <20261209064551.1637354-3-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261209064551.1637354-1-senozhatsky@chromium.org>
References: <20261209064551.1637354-1-senozhatsky@chromium.org>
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

__zs_compact() always takes pool->lock for writing and class->lock
before checking if a class can be compacted, which can be expensive
and slow if the locks are contended.

Introduce an optimistic lockless fast path and check
zs_class_can_compact() locklessly at the start of __zs_compact()
before taking the locks; once locked, the loop checks it again
with exact counts.

x86_64 QEMU/KVM (8 vCPUs, LZ4 zram, 64 MiB across 64 size-class
buckets, medians across interleaved boots):

                                            before    after
  No-op compact (2000 calls)               9.50 us  6.01 us (-36.8%)
  Partial frag (4/64 buckets, 50 rounds)  11.75 us  8.68 us (-26.1%)
  Contended compact + 4 I/O threads       10.27 us  6.40 us (-37.7%)
  Contended concurrent I/O p99             4.57 us  4.40 us  (-3.7%)

Suggested-by: Nhat Pham <nphamcs@gmail.com>
Suggested-by: Chris Wiseman <chriswiseman@google.com>
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 mm/zsmalloc.c | 28 ++++++++++++++++++++++++----
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index e4a359fcfaa8..6e4caf264330 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -535,18 +535,27 @@ static struct size_class *lookup_size_class(struct zs_pool *pool, size_t size)
 static inline void class_stat_add(struct size_class *class, int type,
 				  unsigned long cnt)
 {
-	class->stats.objs[type] += cnt;
+	WRITE_ONCE(class->stats.objs[type], class->stats.objs[type] + cnt);
 }
 
 static inline void class_stat_sub(struct size_class *class, int type,
 				  unsigned long cnt)
 {
-	class->stats.objs[type] -= cnt;
+	WRITE_ONCE(class->stats.objs[type], class->stats.objs[type] - cnt);
 }
 
 static inline unsigned long class_stat_read(struct size_class *class, int type)
 {
-	return class->stats.objs[type];
+	return READ_ONCE(class->stats.objs[type]);
+}
+
+static inline bool zs_class_can_compact(struct size_class *class)
+{
+	unsigned long obj_allocated = class_stat_read(class, ZS_OBJS_ALLOCATED);
+	unsigned long obj_used = class_stat_read(class, ZS_OBJS_INUSE);
+
+	return obj_allocated > obj_used &&
+	       obj_allocated - obj_used >= class->objs_per_zspage;
 }
 
 static void __init zs_stat_init(void)
@@ -1999,6 +2008,9 @@ static unsigned long zs_can_compact(struct size_class *class)
 		return 0;
 
 	obj_wasted = obj_allocated - obj_used;
+	if (obj_wasted < class->objs_per_zspage)
+		return 0;
+
 	obj_wasted /= class->objs_per_zspage;
 
 	return obj_wasted * class->pages_per_zspage;
@@ -2011,6 +2023,14 @@ static unsigned long __zs_compact(struct zs_pool *pool,
 	struct zspage *dst_zspage = NULL;
 	unsigned long pages_freed = 0;
 
+	/*
+	 * Fast lockless check to avoid taking pool->lock and class->lock
+	 * for classes that have no compactable pages.  The exact counts
+	 * are re-checked under locks below.
+	 */
+	if (!zs_class_can_compact(class))
+		return 0;
+
 	/*
 	 * Protect against races between zpage migration and zs_free() /
 	 * zs_rebind_handle() (only when ZS_OBJ_CLASS_BITS does not apply),
@@ -2018,7 +2038,7 @@ static unsigned long __zs_compact(struct zs_pool *pool,
 	 */
 	write_lock(&pool->lock);
 	spin_lock(&class->lock);
-	while (zs_can_compact(class)) {
+	while (zs_class_can_compact(class)) {
 		int fg;
 
 		if (!dst_zspage) {
-- 
2.56.1.987.g2ec0ab4260-goog

