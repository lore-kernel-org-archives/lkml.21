Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644751;
	b=NfX3tzXn1VVs+L3IBACc1tYVpScYFNyGdVy/3qBScriIeqSgr6uPJwHXuSjIdWrSIh6p
	 cejPZnZn9DJ8sLTQU1ExiFwu97QbyI36DHUv4NnqbFX9/Mdyt/eoFfEghU02eAluuqcjI
	 xf0XZ0qKLjDHodXxFQjeDsWhNz4wugcHGqxBDTtwGlA7wncjwwSMc7cy7gRGPwwgEQWJD
	 uZu6P+21KZeGUlenZPI4YXfXoNxvenCx3mSzsFtU4W52W/CGBt1OXpZQhUtsTrUDMcQ6Z
	 uyvmDeVeg1VRFMTHhb7lRtEMGz4APyguY0aak2ir7vrYR1tvZpq1igJdl5Ns+l8majw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A7U2Jbji0rlgPA29mGqM7xcw5Bdh4gtNq0aU1GFUumg=;
	b=ZizOIHHHxOYBwPZUpI5sW0FU5Nqwxep8QogYw1dn9u1RkKVVyMdMmlBoh8i/pmx9xwaw
	 1KJ4hnHgWJHE1GIbNaHE0J2D2Dxql47JXt9XnYOBh4qWsBI5BLhYEeo0qYvYH+dqf2wL+
	 PloswXl5tSwzRvYwpTHBXjn/dY/4Eo+4e0Fad0C35JlwZ5tAfY2nDVyBSO6gGcvWV1aba
	 o3a1CVygb9Ti96+R4KDHCVHVgmFapcECFOtiY1QPXmMRw5eAmv/KPh9AwhlbiE3iw+FmF
	 GVHKXlA3EPsOUnEGxYJMKMdFXQsBWbygs9une3VZxysO+VLRftBpFn0kbUeweroDmEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=mpxnL0FQ;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 622FB606A68F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:59:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 622FB606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=mpxnL0FQ
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b589050416so3266446c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:59:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796644750; x=1797249550; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A7U2Jbji0rlgPA29mGqM7xcw5Bdh4gtNq0aU1GFUumg=;
        b=mpxnL0FQciW0Qp6I13RAYvF023GmNbD4x4bvv+rKxJwPwmD0pKKeh2DW/ytdYyPjIO
         ytRt22wJlue6YWrXxBIkH+TAldAmpBfGzuRtty8BozxnedCRVIHZ7JnL2KxGmGFxP8HS
         JH8Vc2wiuqHEjLN++qZW18mF+UyOGh6tQUbdQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644750; x=1797249550;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A7U2Jbji0rlgPA29mGqM7xcw5Bdh4gtNq0aU1GFUumg=;
        b=hq6B5khGYTLFBgxvZ7fHjUySS+yYMuU3iufLalzxBtEnMiKoA5YkL7rJRi93gYTa51
         Dkj21yvGBa74mGmA5WJWzkOB4z2XaLPSrlzYIxzzDi0C944poaCuc9sT3UiYIV2CUbkj
         Az1K2HTsCwwtLtzoMdtO5F17Q9NIP6ZWlWRbQQxUEbs5xIGUGRwdZeEkCPj9pojym7iv
         QSv2cVlDa97OqUPOJf9Kd6PhyVRJfb7iF9MqKQoySBDCJWwnG/gN5oHF4j5JXnv4uaGv
         vzfTHH4oF1k45ngaCnjLCreGKYgZ/lKfCbrJu/dkmyKEnJXQNUW4PXiiPG9JqEf9RB8C
         pG4Q==
X-Forwarded-Encrypted: i=1; AL+hErGLqjhZQYiBMvY/5pSGkxPvZNH/p91gn5+B+jewqs8WdNIrZqyIuS9RQtWqqpavnhDtJMtwTx7VqLRe5Nk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+JY63Bmgdybna9JnvrP6dch9XQ+2sxWP/ftjVyNxaumv4+Ey2
	7IXtvbtcSdIfllUfheBAa9OY2esBH5vL0PQHBAMlggeBAXkwnMurIwpxx7WugeYaXg==
X-Gm-Gg: AZFdTZdS8L1Dh1Bsb+DaFpX2MLvnsdLUW+rrHuYNjkZeTDw4QT0YcI5cG4L5w5ef+37
	QDxD1L0JcCFHmPiYbtT1YM+AJQSTPIpOBfYoO9tUvM8u/hgYkHxVKjTGJtRH6mHJv9t6UKrvfcy
	iIbEQOk4iz4BMj9y7gsuYFCzs1ZD777k+B8HxIU17b9TiNcBNLwY1FoDVYjPja4WXKYcthHxy9S
	mJRs38gaNgCKiAQ/Teks+elLnCZiH9Vz1+YsrhbWW70t6ohwAqpfIF5fkUOw6HQVoDwInk1eeiq
	qkIIa/17wV6D6QcH23J9V5XXKIpNQ/Uo6SUo1N3jvX2ozuL1fNTrxl226zqrD1u6XM++i3H1c2F
	kaNBfI0Bg99dtAjsRImDMeQVJhA7qEoxaT76nUMHbsyfvKMXAYgCfCjNI2/Q+r+iO/uWojUQWjD
	TKzizpY2+4UJijoxB6Rt7QssVwPOx4RZJSAGNv2hQJB3wVEzJfNLGURPp7+84AnOGNt2bK0NM0y
	2QTPmXgPecSKkQuS1mXK/o56WyMFq4sboa+PWh5VxGPbKDnhbU/FTc8iljf2H0cWhwyzJDwukYN
	v9ybypjASksK0E6iphfh/Boz0ZE4f2CRcAuJMhbHEhpB6Vem4EDdGL7NIGfN7XMW/kmTA8gj7N4
	R+FcJwI9z6ce910dMdKp2v0g6nDGqVPVvQ8Md9T8=
X-Received: by 2002:a05:7300:d0b0:b0:387:5482:9e1d with SMTP id 5a478bee46e88-3875482a737mr9627731eec.36.1796644750360;
        Mon, 07 Dec 2026 03:59:10 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207a50fsm42648223eec.1.2026.12.07.03.59.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:59:09 -0800 (PST)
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
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Chris Wiseman <chriswiseman@google.com>
Subject: [RFC PATCH v3 2/5] zsmalloc: introduce lockless zs_class_can_compact()
Date: Mon,  7 Dec 2026 20:58:39 +0900
Message-ID: <20261207115852.49249-3-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261207115852.49249-1-senozhatsky@chromium.org>
References: <20261207115852.49249-1-senozhatsky@chromium.org>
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

