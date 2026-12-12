Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042829;
	b=aQLrVDK1ZdWVky7lf2BXqxQtkxcQVwC959mQnDZtonGww/ZP5n1Xhmb5w3Ey+Qa3i1YS
	 yNpfRm0tvy8fLrQEtDB8vZSVeOzQ+wM1mzhqla5TJZqkIyoxYPwf8edoHjLkRGOxXpgZa
	 cIzH/HaQuaSTng2idICvMSJxjAgtzfK4Peb95h2LfrHFDY2run+dI3/LGv12jRavmV4MZ
	 1sfTjIxMzEZvXDCeGMc6OahLVkk46FG5/Zkv1YJwZ77jlEi/d4y5Ng664+5z9S17V0MxB
	 qjqmlW/5yanzWP3lTxOr2YJbGwG2sxEa7UvgrsTAdNdodOsczbTpCctHOn1fIMbdTtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=9KWup5ZQlH0dOn1VwM9HWMgCKh36YXrhg5sjUTt6qUM=;
	b=2Yub5+i4GdeRtCGY/jNz+q8R/OhhZs1l0WkT6LSoN12pmUBoMhgf4V73W2JSUDrVBz1X
	 MN3/mkKenH89B5I6ZJ9g+sTOdWPPsNkZop4Bh88zpML7EBChmpqPyRwJY0Uf8IpCpnNJH
	 USoC9Ugme49ZQKdkb0l9uw+YtOAd7bHWuj0nc4MSXzaGgUsvldUk/ZPWnYs9fZiC2OmMA
	 lOIeFoMc5khmxwVDqywM93gWJZZUSd4bJ2gGzEOxn/DGy2cHk1Gqp503k1zyKtyIPyEnV
	 0XLl21javIoNaR90xRs5AUBKnEtujqcA0yo8dZdZN0YXc2bShnd1dRSzL6Fl8piY7Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kuRJHNuu;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F0EB606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F0EB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kuRJHNuu
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38751528506so223607eec.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:33:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797042828; x=1797647628; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9KWup5ZQlH0dOn1VwM9HWMgCKh36YXrhg5sjUTt6qUM=;
        b=kuRJHNuuJSexWrbBBikKI3QfZhkcUXX/6vcanLmX8RMYmCJ5JtaFrH3oGHzCFLibFk
         7m73Q5tlsTWxZRIWy1TFRb14J3mFXm3tHLpXZ8IUpuegSEgjV0qJMNyBJYbmYMdIozVt
         KBRZHM5BgUlVXZg91oIZ6EMWiJdwf2K8f8dpTKNderph8MvutvYguTBpagYMa+xVOM6D
         imXLNq5rLZB+qUPZFMQ7V3tIVj7cw+Al5jUQZC6Mefapu3++9kLd6E8sc2BYVpgRi3L9
         YwW8PhGFbKp9UBesfl1hxiEwoecpfwzFe9XGoWYhxzemYh1c2LV+b7lB5aKUUPE/AxWZ
         XH2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797042828; x=1797647628;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9KWup5ZQlH0dOn1VwM9HWMgCKh36YXrhg5sjUTt6qUM=;
        b=tBKrvLtF5Ys8H6dHkVsVZA+MeW4SxaHHPD2yY//Z70Z0JKCRo6mhL+PA/pOoUr5btY
         yEcmYshWTDVxBRMtWvOY8c4CIrEIVkuw9/OFxN/GhBdjBnk7eVjOhUwkiama6ONPOcCH
         +gS4m4toEC4XnlWxZHlPmpfu7WAmOYDIR7ryBjBXX1SJdBSfNC2ctIJqsICBWykdAZVG
         OepBAHJ8cERfF2+gNVkgYdnsgmeL0bdg5sMC2oGIm5Jfv5oRPZaQ+tf3F7rddqVJW5/Y
         RhQLFrU0cfPJOi3+n4f/0XeClFQDrSL7StmAYP6kQbk0LmZI1DJBl2KeZPe/xOg2IxHD
         jGJA==
X-Forwarded-Encrypted: i=1; AL+hErHH+gLqMXmZJvLjFG6+i3oYMW/rxvjP+i7AZF+YX8gArNoTs4H+I3m8iXbwHcVD98rxCl2jkVIkIzBWxzI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFku4PDQNgZoaZKawi1WXrppgBZ/QVuMRWC85jCyvGNteIrf+b8
	alW46cRjo3M6MWKeSHi1TlvjJg0hzSAQ6A5s0jL3AjPGihdxvf8iNJg3
X-Gm-Gg: AZFdTZdTnZ14mZcfkfLgUWSyVO8VyE6TcBM5YLSymGc/T8cHKEMKPYR7y8tA7ux6yMD
	rr0rlB+t6+pq+lw285Nau1vy+AJsGBQnNcytty6UEsFlZR2Ie3cUe1X/yuF06HrJbWt1aS8ehAw
	iCGGOI/yiaiIUhIQqGAtvV9Un75DZD/s2ivQ/icHWY3uwu9GEvy6GqKrnpdQM92GTKmlP6TzfQz
	R1Rh41aMTcr3HwD5ZgmKAAkotnSu71reNLR2Hycyf7HXGADoM4w6qPAXKP9S/J/NqfdRL/9/fyK
	x9epyt+cM25DaZpBF3oSRujcm/DMGPfxKoOgIpcq8+bPe0S4DstSz0VbILTCPE98lommR0oOYgr
	m6/05r972tEKlhaf2sUIJSeyOhUBgJtvIbqqPoPEfHskeTZ/+80Orxt41EP75gSBQygmuREY8oT
	spawTiZJesdQdSRvpy2I9I3mPrHSUBBw1zNyL3sxT/LF/KVwjQiXNHSrfR0zUAVTAbU33AgdPpo
	uAElJxgMoboIXqDQmGM7R9VOTpueHE0+z7xetqZb7973evExu//xdivvSZ6m10lxkRdFUooJyhR
	fbjav2wS/jnSD9LamGivf+PYZh9ceHnjSlDe
X-Received: by 2002:a05:693c:8804:20b0:386:a698:6755 with SMTP id 5a478bee46e88-389f455a065mr1088842eec.0.1797042827993;
        Fri, 11 Dec 2026 18:33:47 -0800 (PST)
Received: from [192.168.20.112] ([2400:4050:d860:9700:75bf:9e2e:8ac9:3001])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770bd70sm1577007eec.24.2026.12.11.18.33.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 18:33:47 -0800 (PST)
From: Masaharu Noguchi <nogunix@gmail.com>
Date: Sat, 12 Dec 2026 11:33:40 +0900
Subject: [PATCH] mm/zswap: make zswap_pools xarray lock IRQ-safe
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
Message-Id: <20261212-zswap-pools-xa-irq-v1-1-361b5247d372@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf+2ACbU2uUpxkdqpHSgmzYBKx
 bsLfQd4O0yqiiHSjiqLmuYZkVxDGN9pnoT1iUjwrb867zz/bE2FS84f4y2x1i+Hx036yxi6ID0
 aQqny0u2f3ofjOAGa/FRWZAAAAA==
X-Change-ID: 20261212-zswap-pools-xa-irq-9b8e74c959e7
To: Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
 Nhat Pham <nphamcs@gmail.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Jianyue Wu <wujianyue000@gmail.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com, 
 Masaharu Noguchi <nogunix@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797042825; l=4681;
 i=nogunix@gmail.com; s=20261202; h=from:subject:message-id;
 bh=+RSZV4NKihr22Ixp835JNtokSBUlrfLx0GbRxcNvqQk=;
 b=VTQaSHaEJ6QaOJS7xtqlJJ1u44m0N6pDLmQ/sfYZe+ZL3hJc7JhQ1+QQyYKKUmlYNv0E6mMMa
 2RcENyc3rS9BDjXj4ML2BbbZPzfBPMo+I0oFQHjdxTLweA84XDtJfhL
X-Developer-Key: i=nogunix@gmail.com; a=ed25519;
 pk=NgtNsZ+zeVmdqlocewi1nv2/pD3VYxk5S++pnPHKDf8=

zswap_pools is currently initialized with XA_FLAGS_LOCK_BH and updated
via xa_alloc_bh() and xa_erase_bh(), assuming __zswap_pool_empty() only
runs in softirq or process context.

However, when zswap_invalidate() is invoked from __remove_mapping() ->
__swap_cache_do_del_folio() -> __swap_cluster_free_entries() ->
swap_range_free(), the caller holds swap_cluster_info::lock via
swap_cluster_get_and_lock_irq() with hardirqs disabled.  If
zswap_entry_free() drops the last reference to a decommissioned pool in
this path, percpu_ref_put() invokes __zswap_pool_empty() synchronously
with hardirqs disabled.  Calling xa_erase_bh() then invokes
spin_unlock_bh() -> __local_bh_enable_ip(), triggering
lockdep_assert_irqs_enabled() in kernel/softirq.c.

Convert zswap_pools to XA_FLAGS_LOCK_IRQ, use xa_alloc_irq() in
zswap_pool_create(), and use xa_lock_irqsave() / __xa_erase() /
xa_unlock_irqrestore() in __zswap_pool_empty() so erasing preserves the
caller's IRQ state.

Reported-by: syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com
Closes: https://syzkaller.appspotmail.com/bug?extid=8c0d16449ca24f4c9d82
Fixes: 6ff57b96ab6b ("mm/zswap: replace the zswap_pools list with an allocating xarray")
Signed-off-by: Masaharu Noguchi <nogunix@gmail.com>
---
Note: An LLM (Gemini) was used to help analyze the report and draft the
patch and commit message; all changes were reviewed, verified (W=1 build
and ARCH=um lockdep test), and signed off by the submitter.
---
 mm/zswap.c | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index ae19e301fced..c36503ad8aa0 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -163,13 +163,14 @@ struct zswap_pool {
 
 /*
  * Live pools keyed by id (1..ZSWAP_MAX_POOL_ID).  XA_FLAGS_ALLOC1 keeps id 0
- * reserved so it is never handed to a live pool.  XA_FLAGS_LOCK_BH makes the
- * xa_lock softirq-safe: it is taken from __zswap_pool_empty(), which runs from
- * a percpu_ref release callback in softirq context.
+ * reserved so it is never handed to a live pool.  XA_FLAGS_LOCK_IRQ makes the
+ * xa_lock IRQ-safe: it is taken from __zswap_pool_empty(), which can run from
+ * percpu_ref_put() in hardirq-disabled context (e.g., zswap_invalidate() under
+ * swap_cluster_info::lock) as well as softirq context.
  */
 #define ZSWAP_FIRST_POOL_ID 1
 #define ZSWAP_MAX_POOL_ID U8_MAX
-static DEFINE_XARRAY_FLAGS(zswap_pools, XA_FLAGS_ALLOC1 | XA_FLAGS_LOCK_BH);
+static DEFINE_XARRAY_FLAGS(zswap_pools, XA_FLAGS_ALLOC1 | XA_FLAGS_LOCK_IRQ);
 static struct zswap_pool __rcu *zswap_current_pool;
 
 /* Global LRU lists shared by all zswap pools. */
@@ -347,12 +348,12 @@ static struct zswap_pool *zswap_pool_create(char *compressor)
 
 	/*
 	 * Publish only after the pool is fully built, so lockless walkers
-	 * never see a half-initialized pool.  The _bh variant pairs with the
-	 * softirq-context xa_lock taken in __zswap_pool_empty().
+	 * never see a half-initialized pool.  The _irq variant pairs with the
+	 * IRQ-safe xa_lock taken in __zswap_pool_empty().
 	 */
-	ret = xa_alloc_bh(&zswap_pools, &id, pool,
-			  XA_LIMIT(ZSWAP_FIRST_POOL_ID, ZSWAP_MAX_POOL_ID),
-			  GFP_KERNEL);
+	ret = xa_alloc_irq(&zswap_pools, &id, pool,
+			   XA_LIMIT(ZSWAP_FIRST_POOL_ID, ZSWAP_MAX_POOL_ID),
+			   GFP_KERNEL);
 	if (ret) {
 		if (ret == -EBUSY)
 			pr_err("cannot allocate pool id (max %d live pools)\n",
@@ -436,12 +437,15 @@ static void __zswap_pool_release(struct work_struct *work)
 static void __zswap_pool_empty(struct percpu_ref *ref)
 {
 	struct zswap_pool *pool;
+	unsigned long flags;
 
 	pool = container_of(ref, typeof(*pool), ref);
 
 	WARN_ON(pool == rcu_access_pointer(zswap_current_pool));
 
-	xa_erase_bh(&zswap_pools, pool->idx);
+	xa_lock_irqsave(&zswap_pools, flags);
+	__xa_erase(&zswap_pools, pool->idx);
+	xa_unlock_irqrestore(&zswap_pools, flags);
 
 	INIT_RCU_WORK(&pool->release_rwork, __zswap_pool_release);
 	queue_rcu_work(system_percpu_wq, &pool->release_rwork);
@@ -499,7 +503,7 @@ static struct zswap_pool *zswap_pool_find_get(char *compressor)
 	unsigned long id;
 
 	/*
-	 * __zswap_pool_empty() can erase from zswap_pools in softirq while we
+	 * __zswap_pool_empty() can erase from zswap_pools concurrently while we
 	 * walk.  rcu_read_lock() keeps the walk consistent and each pool alive
 	 * across tryget().  xa_for_each()'s own RCU does not span the loop body.
 	 */

---
base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
change-id: 20261212-zswap-pools-xa-irq-9b8e74c959e7

Best regards,
-- 
Masaharu Noguchi <nogunix@gmail.com>

