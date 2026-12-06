Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796546961;
	b=Y69dWx8rAKayMSFv1FAyfWP4xaLwPChYWLfUESFRzD+M3VnBExkSxrCcYQBV0Qrk80MU
	 GBNIfUCIxh7x6E1JMY50abxE2SsrU2UlfFrvHLu9z0GjuWfwFfbm+P4Agh6xbPdlPoZ3c
	 oUD1I9T/Qi5YiCp9+WIiauUrGVUP2YmhWxlsK5uDNpCMYdJsQJq2UpM0XokCRKwc1OvzZ
	 5u+zlAiYO9FdjiET3s20PTRhh3k+2B4i2KWx4Q7hZbJ0e54ezwkZFtln6gIThYsDxeLnH
	 NiDii7lPl3l5nDrwsbapH8SVU7iaRvhldyIX7Y6TCD+A7qF8FTFk8FsY1w3WM4+l67g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796546961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A7U2Jbji0rlgPA29mGqM7xcw5Bdh4gtNq0aU1GFUumg=;
	b=hgL4kYpQZkizn48nO8fb8/4ayq13uyW9pYR1FprsvSMOP6ciHn0uvtFNTHlT9H+v1UNu
	 rhtW+lCShIteeyGxnq5DWHrImXNi1cXOmZ8tmgfvJzEGHl8eKf8dwUXDMedZDxg4b08bj
	 65KMq02uujdDCUpDHMk3e9vSaDnnYjJ3LcV98Zxj+f523tycku8QE2isYI6Ffb8YeD0AY
	 MlLNbMjlYKKEbumnK93tIO0oMvezhxpvCCbdTGPR7Dspw9Qr28Vf/no3PzTi1AkKJUqso
	 GZ7ob3Rkl6340Ucezxem2A8MxaPY/NXRuo6j5QyLgNIRxtZVFrLKJtq1w7D2Q1pbtVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=UPm3YdHi;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC4D3606A332
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 08:49:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC4D3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=UPm3YdHi
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38431138772so3370324eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 00:49:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796546960; x=1797151760; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A7U2Jbji0rlgPA29mGqM7xcw5Bdh4gtNq0aU1GFUumg=;
        b=UPm3YdHix1Mobn4KYGxzmkCWAeyMkiPuFEHL3UmptCm/RIUIxZo8UvDzC9lSP+jguM
         zJLVEbYEyVJ4mvSZAM/T9PNBLnGpQ5hn5iucp0AnMWg8UiVVOx+Q83sKdL9mwX6pAKIv
         U3Ng6CPrwXmtZEAFM1FyFFRwDGu2HUZGHe854=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796546960; x=1797151760;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A7U2Jbji0rlgPA29mGqM7xcw5Bdh4gtNq0aU1GFUumg=;
        b=ZV+lP8+fUb9Uj43jsxTK31D0vDq72xQZ/YPC+d+4QzGJqPam6dNffDOeoHxZY2oRAf
         dFShULYmJ8RNtGw1tnUyMuvO+neNSklJWQjLPt30LaDZXAQ8+At6aQjw5nLmPL9LcNrI
         8EilnpINHHgd0f8TW/0So8Prx7WyHgZ+HRFD+D0hQAjyTidK9QWV3FpQNM923Sy0V+dx
         NXIyDs5qo2T11mZGSEBrC4ACWlH/5re1DuVp9AduyIAqaeVpU+nANOsE28YLiL5+JRNs
         KdBekoPZp39Hrh6rvbreLryK9OhxI0OQZKRGKSrRUEsO4/dpQbU6jEU34rK+cdS94GXV
         IdXg==
X-Forwarded-Encrypted: i=1; AL+hErHeCE87X/8fns1s11jdDmMRv1+5fvO+9QXPgFEXuWnE9diLbP5mmO8LELSk6d32cUZ3uUYVR5Jb81xm2N0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcddVYw2lyoURAwGC8cwClk7/a7wFMQvI5N128HWcKTK/OZbWw
	mQqD2L+asl2I/f8WGnDSGRElQK3zmk7EmM6avgfn66NpMLwEQj6l8zzC8z/TdUJMSw==
X-Gm-Gg: AZFdTZfO+UhPkU/plDKf+XK4JbkiVouMyd3Eo9F5nfx9YQQyohP041ELvxGitmxndfc
	aEBKAh0FQUAGnmmrqP5xEi+/gtsNSe46UtJbQDVq/v4HCEA1Y1vSRFLhu24ECKaBPvdxXHFAdXI
	chP/8PBUO7I4OLpmN+9JRjMZDlmDNyTgVzgYBKsymLCv/hosjUjFqUYFD+1JztlOW1gufAZhXxj
	tT0mYSn4Bui/o9mGMUR6osdEGkb9jJH2oQo8i+kZgP9TsoXDDtAfFp10kvGGffl7PSN+vnRje9e
	x3XhwJH/Fdn7ik79YLiIBDIxuO63vwjJtkHclEdR3vtzJPANcZ3qmTo/AeHlGwnlLPl324bF0WU
	aU/53j9CkTBLRuA5yHU5Rwowrz8RTFJ5DggXiXZKsAXqEr6eD/r5cuv5am3maLDBnutRwDMZth4
	r+motvNnnX0/x4NqtnwShUE050X0R16viUjTrsUXaJjLm0PF2XayDTtTfQ3zalqvH+sTTi5syuV
	idWfscu0GFNTKBz1Rsed58/nQmEIU/d+o91Adi3bx1V7g40UCbbVGb/Z4u/OVbE6npdrrxVz9qb
	S2K4e6SQAWcw9wUsFMOKEffbxsobe1uHS4Bj6Zc62kQAFLI98LW3BG/kMDdTKVImXOPVfMRPusI
	FZxdLNTv90CsnDesCCu4=
X-Received: by 2002:a05:7300:c8c6:b0:36a:1f4f:3e9 with SMTP id 5a478bee46e88-3875219fe35mr7575641eec.20.1796546959789;
        Sun, 06 Dec 2026 00:49:19 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm28289274eec.12.2026.12.06.00.49.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:49:19 -0800 (PST)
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
Subject: [RFC PATCH v2 2/5] zsmalloc: introduce lockless zs_class_can_compact()
Date: Sun,  6 Dec 2026 17:48:51 +0900
Message-ID: <20261206084905.2849666-3-senozhatsky@chromium.org>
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

