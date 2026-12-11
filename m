Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973680;
	b=eBc0ahf4xlcfObPknGYjdBV76458wi6hUrhWUdDN485okpOk0doYDvbukENZUSnAw72L
	 /5qSgWe24fy/PR3JhIIx6yeVYoQbRhIcXtNp+Nvw9QyFXM5hXPlUynPiSmgJOCtsTbM1p
	 5pItEWrs01YFSDUZGmHu4Nwxm0tYMZIhJcOoQ1mDUvAjply4O77ppfoxlA7MqgddMjT9q
	 wCAvOSOiYakwwq1nkzj3qPJg5avH3bHYoQaRK0JMR0RxdqJ3tuPSu30moCwRKYzFmdnkT
	 KZUtmmPQHfPVOpB4I9lnOKT40NhLcmDbnRekCSziE5XhWj6Rk1TVBiInL9wjaU02VRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R1W/+Zg8lBW5VmPFGrGM32tbk5r9TMUn4Q9CVU39SdE=;
	b=n81mFm0N4DyvZt1L3dEPfz8WnH0aSIozG7PnaEoewmyX+SJgUXDQ75Hgj15n/KPy0eL+
	 JBrg83ZVPWhWHuJUfhLBORurV1fCeCpe78MDrICQdDcmEJKQnor6buEtK2PL3qrbpz4ag
	 6Xl4/NDnxjsESMI/R4HAHtM+ufJcIVrkQ4IIVULJCab2uuBOyA689vqImZTJlUlvmvTl9
	 FHoVF6gL9xxZnJoaozTkR7MsznO728iLClcWqVHQ/bJSAYWnClLua35jN53aINJpCQL6E
	 22dapIctJ/dvBh6Pbk17Wm8Ubz0Q43oTAMYKO63hCji8AjJyJyAPEdTjxX/QbDEi6eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NfEpQSrx;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4E83606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4E83606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NfEpQSrx
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b271e573adso250345b3a.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796973679; x=1797578479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R1W/+Zg8lBW5VmPFGrGM32tbk5r9TMUn4Q9CVU39SdE=;
        b=NfEpQSrxF3Po49BvLA9T4gaun34UtNlOzWVUZsKYz5n0MrNO4gtOQDMpklq4ASffxP
         ju/+FxLwA7Z6GePMc+Bm2h7PHXWuH9QBfZ8xtZa6huVs7izxHa7Tes9FCQFztnLIPPHy
         izmCUOMEphz8e1ASzHaQGF8PDBzlNKjMFoEBWHG1ktgkrGhQU5tvZDPfMkcxqqBczFwg
         lYh71AUjfbUaMjiiit2Cj4dRrAfqhoZgIjwy49Wt5NbWotSLMwaCYGhloXNI+osEzUYc
         TdyZXoxL4MrZ0NqMwzzKVGCfU10PBks7gXEPGUPdpV6btCv4XoEuO4e0p+gqQIOJh4h8
         B1bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973679; x=1797578479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R1W/+Zg8lBW5VmPFGrGM32tbk5r9TMUn4Q9CVU39SdE=;
        b=ccz9U7n57Ms15gLt6r6EpBh+cxXI9vxOts/IVYSbgqCLoxQWdQvkmaYMedgJurW9Ng
         PHci/i5mBoQk5mKxe7+zsA6BEmsFpAQlR/dyyl7Tgrub6953gRtR6TZlXr70kfHQ+qWP
         vJMnhb5baYfCj3JjTs2QuPEd55upjbBLbEIgMAc4dMtpAsxW9+ivS6Tbxb9N3o9CYDGm
         /ZomoDY/mbKsd6TodxOQi4Zc+w9pSN0kB50Kk1u54M82UsfkrewDc5KbNxVcPrjqCmJs
         q6GKNokovfxjbEw24ZNQDys3CtO9ErPNI6KEYrgnq8nFCaC4+GH8UQ7pFEGQ+MEaxKtA
         8kCg==
X-Forwarded-Encrypted: i=1; AL+hErGpVrjAX+NmHOhPO7+zagGJVf8r6KkCqMDaXaOR40YwdfxvTMJxobRsf8rIbg8WbHl8D2ksXRYiWoanPtY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOWEUtT7PLBX6+erthaLDnI+DICWzXyiJvt0TdoOlOUVNlvpPM
	F/BdxX7+TPTmrVIcdg9sT3aqtYIemahcwuoCcgiLN/pYBOEz+9neinGstGaia0Mk
X-Gm-Gg: AZFdTZejzkhCJOlIz1uiLfx11a4Q//uRSrb0X8klIVvBgifjeGqLLjg/rJH5DmE4Ak/
	B8pTeakNfNXdSVSxsO8WnOiDfj/U/t6ybCzBX+w1YPlR0dte8nnGEHgmF4l01mlq+XROs8dCB/U
	pxDpNHdy4Z7gG0MOXVo7qmUI6G6q1NJSYY1GpwwYzYBByFbfBNCkgtbLu3td+zFYbcT00U8fiRH
	ZQMiDIQGa6K2G9jNPP3scmvYoELqMIhym3geB2aJwQyuZDZcGuJo5v+RnCGgS+SNpai6Rv4F0om
	gq/TnveaGH6dHtfvXKrgGcf9tkn+oDF5kmPdYVOeu4+R3l2oILaUvlJnRvQAOZLTKyRpmUC14R0
	+eRjsQJwaBkOokR4of9ZsEJFQrzIWDJFlWAC4Ha5P8iLqOZpIUmorUdwdoJL4ldTwr+tJ9BgOw2
	/WHCDBxkBMxYRuvJZeoYWvPpdw+VHm7VFKLW0w1HWZz+Ta/T/lWgvZaPaNWgebGVfZ0Sfeysxqi
	SrxarcIkCJXoKxOySwcwJ5Zph7NeYKe08idFDXD3AJqQGh1lJVcasoNGS64PuMErRdXIL3N0AwK
	Ub8ZBxjH05K44BUDtDnKwG40JK5+nuc0PlAGyskExF6uj/oe8g==
X-Received: by 2002:a05:6a00:3c94:b0:8e1:ee85:22ed with SMTP id d2e1a72fcca58-8e7c809cb45mr1888680b3a.36.1796973679090;
        Thu, 10 Dec 2026 23:21:19 -0800 (PST)
Received: from hongfeng.mioffice.cn ([43.224.245.240])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e86bea4a9fsm523171b3a.8.2026.12.10.23.21.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:21:18 -0800 (PST)
From: Hongfeng Chen <chenhongfeng0212@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Barry Song <baohua@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Jens Axboe <axboe@kernel.dk>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Minchan Kim <minchan@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Wenchao Hao <haowenchao@xiaomi.com>,
	Wenchao Hao <haowenchao22@gmail.com>
Cc: Hongfeng Chen <hongfengchen@xiaomi.com>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Youngjun Park <youngjun.park@lge.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: [RFC PATCH 3/4] zram: batch statistics updates when freeing slots
Date: Fri, 11 Dec 2026 15:20:45 +0800
Message-ID: <20261211072047.1868714-4-chenhongfeng0212@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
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

From: Hongfeng Chen <hongfengchen@xiaomi.com>

Currently, __slot_free() updates the zram statistics for every slot
it frees.  When a range of slots is freed together, the same counters
are updated over and over again.

This patch lets __slot_free() accumulate the statistics in a struct
slot_free_acct, and callers commit them with slot_free_acct_commit()
after the whole range is freed.  The statistics are then updated only
once per range rather than once per slot.

Signed-off-by: Hongfeng Chen <hongfengchen@xiaomi.com>
---
 drivers/block/zram/zram_drv.c | 78 ++++++++++++++++++++++-------------
 1 file changed, 50 insertions(+), 28 deletions(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 3413ed45fcc4..184eae3486d2 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -182,6 +182,15 @@ static void set_slot_size(struct zram *zram, unsigned long index, size_t size)
 	zram->table[index].attr.flags = (flags << ZRAM_FLAG_SHIFT) | size;
 }
 
+/* Clear the size, every flag and ac_time; only the lock bit is kept. */
+static void clear_slot_attr(struct zram *zram, unsigned long index)
+{
+	zram->table[index].__lock &= BIT(ZRAM_ENTRY_LOCK_BIT);
+#if defined(CONFIG_ZRAM_TRACK_ENTRY_ACTIME) && BITS_PER_LONG == 32
+	zram->table[index].attr.ac_time = 0;
+#endif
+}
+
 static inline bool slot_allocated(struct zram *zram, unsigned long index)
 {
 	return get_slot_size(zram, index) ||
@@ -2088,32 +2097,45 @@ static bool zram_meta_alloc(struct zram *zram, u64 disksize)
 	return true;
 }
 
-static __always_inline struct zs_handle *
-__slot_free(struct zram *zram, unsigned long index)
+/* Statistics changes owed by slots cleared with __slot_free(). */
+struct slot_free_acct {
+	u64 bytes;		/* compr_data_size */
+	unsigned int pages;	/* pages_stored */
+	unsigned int same;	/* same_pages */
+	unsigned int huge;	/* huge_pages */
+};
+
+static __always_inline void
+slot_free_acct_commit(struct zram *zram, const struct slot_free_acct *acct)
 {
-	struct zs_handle *handle;
+	if (acct->bytes)
+		zram_stat_sub(zram, ZRAM_STAT_COMPR_DATA_SIZE, acct->bytes);
+	if (acct->pages)
+		zram_stat_sub(zram, ZRAM_STAT_PAGES_STORED, acct->pages);
+	if (acct->same)
+		zram_stat_sub(zram, ZRAM_STAT_SAME_PAGES, acct->same);
+	if (acct->huge)
+		zram_stat_sub(zram, ZRAM_STAT_HUGE_PAGES, acct->huge);
+}
 
-#ifdef CONFIG_ZRAM_TRACK_ENTRY_ACTIME
-	zram->table[index].attr.ac_time = 0;
-#endif
+static __always_inline struct zs_handle *
+__slot_free(struct zram *zram, unsigned long index, struct slot_free_acct *acct)
+{
+	struct zs_handle *handle = &zram->table[index].handle;
+	u32 flags = zram->table[index].attr.flags;
 
-	clear_slot_flag(zram, index, ZRAM_IDLE);
-	clear_slot_flag(zram, index, ZRAM_INCOMPRESSIBLE);
-	clear_slot_flag(zram, index, ZRAM_PP_SLOT);
-	set_slot_comp_priority(zram, index, 0);
+	clear_slot_attr(zram, index);
 
-	if (test_slot_flag(zram, index, ZRAM_HUGE)) {
+	if (flags & BIT(ZRAM_HUGE)) {
 		/*
 		 * Writeback completion decrements ->huge_pages but keeps
 		 * ZRAM_HUGE flag for deferred decompression path.
 		 */
-		if (!test_slot_flag(zram, index, ZRAM_WB))
-			zram_stat_sub(zram, ZRAM_STAT_HUGE_PAGES, 1);
-		clear_slot_flag(zram, index, ZRAM_HUGE);
+		if (!(flags & BIT(ZRAM_WB)))
+			acct->huge++;
 	}
 
-	if (test_slot_flag(zram, index, ZRAM_WB)) {
-		clear_slot_flag(zram, index, ZRAM_WB);
+	if (flags & BIT(ZRAM_WB)) {
 		zram_release_bdev_block(zram, zram->table[index].blk_idx);
 		goto out;
 	}
@@ -2122,34 +2144,32 @@ __slot_free(struct zram *zram, unsigned long index)
 	 * No memory is allocated for same element filled pages.
 	 * Simply clear same page flag.
 	 */
-	if (test_slot_flag(zram, index, ZRAM_SAME)) {
-		clear_slot_flag(zram, index, ZRAM_SAME);
-		zram_stat_sub(zram, ZRAM_STAT_SAME_PAGES, 1);
+	if (flags & BIT(ZRAM_SAME)) {
+		acct->same++;
 		goto out;
 	}
 
-	handle = &zram->table[index].handle;
 	if (!zs_handle_is_allocated(handle))
 		return NULL;
 
-	zram_stat_sub(zram, ZRAM_STAT_COMPR_DATA_SIZE,
-		      get_slot_size(zram, index));
-	zram_stat_sub(zram, ZRAM_STAT_PAGES_STORED, 1);
-	set_slot_size(zram, index, 0);
+	acct->bytes += flags & (BIT(ZRAM_FLAG_SHIFT) - 1);
+	acct->pages++;
 	return handle;
 out:
-	zram_stat_sub(zram, ZRAM_STAT_PAGES_STORED, 1);
 	zram->table[index].element = 0;
-	set_slot_size(zram, index, 0);
+	acct->pages++;
 	return NULL;
 }
 
 static void slot_free(struct zram *zram, unsigned long index)
 {
-	struct zs_handle *handle = __slot_free(zram, index);
+	struct slot_free_acct acct = {};
+	struct zs_handle *handle;
 
+	handle = __slot_free(zram, index, &acct);
 	if (handle)
 		zs_free(zram->mem_pool, handle);
+	slot_free_acct_commit(zram, &acct);
 }
 
 static int read_same_filled_page(struct zram *zram, struct page *page,
@@ -2875,6 +2895,7 @@ static noinline void zram_slot_free_range(struct zram *zram,
 					  unsigned long offset, unsigned int nr)
 {
 	struct zs_handle *handles[ZS_FREE_BATCH_MAX] __uninitialized;
+	struct slot_free_acct acct = {};
 	unsigned int i, n = 0;
 
 	zram_stat_add(zram, ZRAM_STAT_NOTIFY_FREE, nr);
@@ -2887,7 +2908,7 @@ static noinline void zram_slot_free_range(struct zram *zram,
 			continue;
 		}
 
-		handle = __slot_free(zram, index);
+		handle = __slot_free(zram, index, &acct);
 		slot_unlock(zram, index);
 		if (!handle)
 			continue;
@@ -2901,6 +2922,7 @@ static noinline void zram_slot_free_range(struct zram *zram,
 		zs_free(zram->mem_pool, handles[0]);
 	else if (n)
 		zs_free_batch(zram->mem_pool, handles, n);
+	slot_free_acct_commit(zram, &acct);
 }
 
 static void zram_slot_free_notify(struct block_device *bdev,
-- 
2.55.0

