Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796546970;
	b=WjVSxZ404bS6EDmtDrdiTjfeCE08ZWTYUx8NNukSjXLgHsi/fkcYjTbR9IgzasTdJNJ1
	 URpdL6P0NolNLYAKtn0YxWR3i2uyXXaXSKXXh4GMgspfl0I3IYTOc5CecWeXr3o8Ebcag
	 6yflIMYeqzeDDYgAVyv3R26rqmsI7GFNGCowG7JezBjN5mVV/RlNzxQTo7YogzEE7sjaX
	 +Yqc8VXuhkzloVUpYMrqMPt6vbQEVUk1IIwan46uoatAJ6W/gwWsc5iiaeIYfB1y7ydHQ
	 t6Jf2LbnX08F/QDd1L6Of88SmbWhmWATzJOMMYfsVGrXPDxUR+3sQU5cU16AsA+ypVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796546970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nLAa9+tWYNV0YyXc5Y4tXCwlXxBFCUvge8+FJHH0+2c=;
	b=VGTIDKWjsdVt5LJfQtkDSARQjhT5lTiwRw1j1abZPAbIQrK8gTheBvX8x+jsKygqAOTi
	 u7xSDbLypfW4NBCFe+0zJkR+U0R7zd2SDNjOFSmlUhRsUMuJ065fe3bcn+jGcJCAP+OBp
	 kTeYdkzsC0ILqF8U+bdXnQOUN1OoO4bTo4LweDUsEult5mAM/yJJIO9/Q4EJYEQAZiZWJ
	 KCrENpT5BIfKdYq+VRZMLMuh08B3rxg0NXiceWJBmcXlrbmPZXI9wZJsmMr0CDjgXop1y
	 tGUDYrsdi1jnc/aad8tpv1O4GehbCjnSsog+RxVSKmQPEkOd+lPqcYmTDY3LYM6LL9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=FIepfdqv;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED3D5606A691
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 08:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED3D5606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=FIepfdqv
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38699cf08dfso3438976eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 00:49:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796546968; x=1797151768; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nLAa9+tWYNV0YyXc5Y4tXCwlXxBFCUvge8+FJHH0+2c=;
        b=FIepfdqvm+B9SYqGjrEuy59ynU/AuYhFk3YTzPbLjZ5KP9pHbUsWgI8QH8CS9l1B/7
         EhmcO9j+WP61eCgBg93IK+Q10bs2kTl7mhFloM79JcKiLOcRwokh6ti6t49Jkszzjtsv
         609epxND5szz32ZIBwZGhcsKZKe0EH5Wz1XlE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796546968; x=1797151768;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nLAa9+tWYNV0YyXc5Y4tXCwlXxBFCUvge8+FJHH0+2c=;
        b=JNDpM+iLDIqfpogEWbAYxnk4RWKieypGKvUqDLmHwZsvex5+q19ha6+6aYb+aLod/E
         Yx2cK9GeVj57PPJhzffho3fMFOo3XG7WuHxJrtVQf/1m5laUzi2kV/yPp8rgmaFv4RIj
         /esQNlLR6ll7cDCUqkpqsGD0YMId3eJ2e08OdAPHVjetxV+eDAeDekLwYcReQbY4pzfL
         FaKO8dl8D3zr2J4o4WPf6q9lfeDtft6eKl+2G5Igza1hWAah8smEfJOgg/QQSI4HuXM9
         bnchLnMkW/m4e4Sqz3NIt+dNLn6vteHBroPhVO8hbYdw0lK/8eWB5oAWvnw9oRKBEEbn
         c3UA==
X-Forwarded-Encrypted: i=1; AL+hErH086QEGwMdLB0XhPLX4ne+XkgP8IbO/Oqd9X3hdHikjMWDRkyL0zfBSlAWFmpOAGyWvAL1zsXU9vMTk70=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPH1ziQTnS6/SOJJ5PbWbN5GEn6MAVQflb9PmmFPSvEbK8J491
	xgBPfkLNiNV/ygruauq8ZVODPLaQw8ZNgTDwPSNoRPX6juKnJrYU75cIZ6BdBR/Tdw==
X-Gm-Gg: AZFdTZfayoZ1KDTYS0DrXksjPCA8R4Gn8KWBSMiu0qLX2SNDGYuhU+lzlvczIXJ9uH6
	uhHnVL2AUej1H4JIKIAsf8e1Rnw7LSEh+FOjNWXWBALFk0C7mrjz8rmJw3cH+XL+wGEuhbWh+yj
	5sBnr23YhkZ9JDbqi5TGDCvs1QjsYiNKhEhHlSqM7R0KyRVELI5lADC8zVlOQK9M5VN9EvhPKjq
	WSYil5wadXxwS2TJp1bzDWAGoze43fwZvypCuhxrkAnThuuZGBU0+2Cm+2xXlPhjzo8JSsg1lwu
	Xh/2olTr1Gqsf5NHhbZaitnd8IKz1y1yaF2HJxpu6xKV96lzW25DhxLnRdUmm6SjOgGIi9V2V2r
	8ACY9xJUnhO14luuhRvqsQfqUDXtmxMUsWI3GI4zTWNpUwYh9klFPapY4vJ1KVb7NKnEeG8PzJ5
	5rCpeh64g656tCAg8uhT5U4mhG2lfGVuX+xXSvikQrJPLr7b7deL0faAAAXBqBY348tbjUbBdtR
	xYyyuC0wbelHVe/tfEQM2aArRzH+lPQazzMyHwcrHkECCVew42ALXiVE3wWhytAfxvpxCs3+RBO
	ilEDF94zIHR7O9rhIGv36ruV3G8uzs96sqBGvqeGmI7L/+wA5LR9tZdNiN5fS9LnYbysTkmofOF
	HFhz+dmrP8edQzeXGXw==
X-Received: by 2002:a05:7301:5156:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-387520ee706mr7682472eec.6.1796546968117;
        Sun, 06 Dec 2026 00:49:28 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm28289274eec.12.2026.12.06.00.49.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:49:27 -0800 (PST)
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
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [RFC PATCH v2 5/5] zsmalloc: back off deferred compaction on no-op runs
Date: Sun,  6 Dec 2026 17:48:54 +0900
Message-ID: <20261206084905.2849666-6-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261206084905.2849666-1-senozhatsky@chromium.org>
References: <20261206084905.2849666-1-senozhatsky@chromium.org>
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

With a fixed 5s delay, long stretches of below-threshold frees or
contended compactions that free no pages still wake up the compaction
worker every 5s.

Follow mm/compaction.c's defer-shift pattern: exponentially back off
(5s -> 10s -> 20s -> 40s -> 80s) when deferred compaction has nothing
to compact or fails to free pages, resetting back to 5s once compaction
makes progress or the threshold is changed.

Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 mm/zsmalloc.c | 28 +++++++++++++++++++++++-----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index f5a0f9cd4393..5cff1eaf364a 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -43,6 +43,7 @@
 
 #define ZSPAGE_MAGIC	0x58
 #define ZS_COMPACT_DELAY	(5 * HZ)
+#define ZS_COMPACT_MAX_DEFER_SHIFT	4
 
 /*
  * This must be power of 2 and greater than or equal to sizeof(link_free).
@@ -276,6 +277,7 @@ struct zs_pool {
 	struct work_struct free_work;
 #endif
 	unsigned int compact_threshold;
+	unsigned int compact_defer_shift;
 	struct delayed_work compact_work;
 	/* protect zspage migration/compaction */
 	rwlock_t lock;
@@ -2156,26 +2158,41 @@ static void async_compact_pool(struct work_struct *work)
 	struct zs_pool *pool = container_of(work, struct zs_pool,
 					    compact_work.work);
 	unsigned int threshold = READ_ONCE(pool->compact_threshold);
+	unsigned int shift = READ_ONCE(pool->compact_defer_shift);
 	unsigned long total_pages;
 	unsigned long pages_to_free;
 
-	if (!threshold || atomic_read(&pool->compaction_in_progress))
+	if (!threshold)
 		return;
 
+	if (atomic_read(&pool->compaction_in_progress))
+		goto backoff;
+
 	total_pages = zs_get_total_pages(pool);
-	if (!total_pages)
+	if (!total_pages) {
+		WRITE_ONCE(pool->compact_defer_shift, 0);
 		return;
+	}
 
 	pages_to_free = zs_pool_can_compact(pool);
 	if ((u64)pages_to_free * 100 < (u64)total_pages * threshold)
+		goto backoff;
+
+	if (zs_compact(pool)) {
+		WRITE_ONCE(pool->compact_defer_shift, 0);
 		return;
+	}
 
-	zs_compact(pool);
+backoff:
+	if (shift < ZS_COMPACT_MAX_DEFER_SHIFT)
+		WRITE_ONCE(pool->compact_defer_shift, shift + 1);
 }
 
 static void maybe_schedule_compact(struct zs_pool *pool,
 				   struct size_class *class)
 {
+	unsigned long delay;
+
 	if (!READ_ONCE(pool->compact_threshold))
 		return;
 	if (delayed_work_pending(&pool->compact_work))
@@ -2183,8 +2200,8 @@ static void maybe_schedule_compact(struct zs_pool *pool,
 	if (!zs_class_can_compact(class))
 		return;
 
-	queue_delayed_work(system_dfl_long_wq, &pool->compact_work,
-			   ZS_COMPACT_DELAY);
+	delay = ZS_COMPACT_DELAY << READ_ONCE(pool->compact_defer_shift);
+	queue_delayed_work(system_dfl_long_wq, &pool->compact_work, delay);
 }
 
 static void init_deferred_compact(struct zs_pool *pool)
@@ -2212,6 +2229,7 @@ int zs_set_compact_threshold(struct zs_pool *pool, unsigned int threshold)
 		return -EINVAL;
 
 	WRITE_ONCE(pool->compact_threshold, threshold);
+	WRITE_ONCE(pool->compact_defer_shift, 0);
 	if (!threshold)
 		cancel_delayed_work_sync(&pool->compact_work);
 	return 0;
-- 
2.56.1.987.g2ec0ab4260-goog

