Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973674;
	b=JcBYKcRXR6CZsWjY5wa7iIsjGhpnQF3lXZx6MMdlIjnRT/NvMvu2xyKRo3rgP9lT6hOe
	 MzKd9T2qESIPtqktG3kBLJgVeUJcJSfi+sNea3ds5kNbOMc4NDS0pzsUZitA3JG7zNOUQ
	 /MdYq/EuZfummmbpoK58aMTZ6144DXOyCpUmh0//xtBfmQ0JQsYRuLZD2zYEOPM1v26Vd
	 cdaQzMNjTi9enomO0JApKVHwoi23zc1cg93ktOiYv+EsEgnOk7edLtqz1v/RfwADtVw5Y
	 oTB8PInTP4pDs3BsTew5gq+5UD4EBITuHn2jOd745DwvXgQNrhCyb9pY/daXq0IPfOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KXrdajvD2KUm3539luGHmGg1TkqnaKZLth3RLsmbqaY=;
	b=oboAcW1AtlS8zdSONtxNZ6us5OdFfbQcvFblR305Nzp9zD5BWEwhPcURcFixSN8HLYL9
	 i4AsMUH+ortCsvkvx709DY6Xslh7Y4b+2pl+LLKkjbKgCXG1aiu+bTXKgEE7hpH6uqa57
	 C2vxkzdBzaVzHmSCBBDizyR0N7/Bq8Co7HA+O83PewWkVHgpwQckAWRZyOYdN2Brjtmww
	 JLoiVRAXOdj6g5AV23IfPZm712OyOPnk02+oIVYaVZullbe0ZQKaUp/yJvtNpVan/J8El
	 dnBKXI4q6HcLTCFOQNVX/HagGaYL2/Tu1PBuGd2hhdEvDhkZtJ7sxSghlE3RK5tk7Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oxkzcT1M;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91353606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:21:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91353606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oxkzcT1M
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so240561b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:21:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796973673; x=1797578473; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KXrdajvD2KUm3539luGHmGg1TkqnaKZLth3RLsmbqaY=;
        b=oxkzcT1MNUavmfhzbwoooVagp/sBrAuTejkhzqi0O36+abBPAe34jXNbjV6iynbLRx
         Tox19PNX2OqptgJNACWNU1Tuxl+v9lOKwHiO0oM0Sbq/betky24rLjj90t5rnCokdI+u
         DKYo6hw6/X+LJJtCujtJzINbdAjBriQ0ju9oOYREP8xkcwuvEL+ANP4g3sJDyYnJeKsN
         3DZqdBGMz9l4a8cT/xyCPFRmaBJh9SiaN3ANwzgrpk+cOEl/0oTt9W/5E+42ZLi2D8tb
         cOB8TTIOSaeMvkO4xKoU1NDOx5ssxSUW8cQixbQ4+hLWgN6rgNgUdS+s93jLrFaqZWQa
         +9tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973673; x=1797578473;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KXrdajvD2KUm3539luGHmGg1TkqnaKZLth3RLsmbqaY=;
        b=AaTUTyfPReI77n+S6IU6aQqMiZW3wNokpP9GmqpNGSeb5Ga1TMzHtT2tdBYAoJ/TAH
         QUGQ8wngV4BXo436wkmR+y30vFBUFvjwjTcN8jYJCkbYmcU2Y6nZkwMpUGGC4kZN26OY
         hkkovsD9/ctMc6PYYtQS7RAzz3TlEyK9wO+oXRIrgx4dOx7mpwQ08DKWqMoaKX4Qqe2B
         eS9E+W3hF7UVTKkoFdEPdJkamAsiBvjEhLi8YkUsigkivEZRFgRXb2nzQtDWp7P10iEJ
         dDMJPByCpLZl6rJp423vvrkcn2gOKNS1DGGk3YUIDVLSdnPZ06j1OtGFsAd1Wti7RgTn
         /IFA==
X-Forwarded-Encrypted: i=1; AL+hErGVf5IEyg1QvzFlp8I8QQsHJ+9reU5hyl7S1MYSu5QCDWfrmcIPBJs3YchqVzHQpHK4DNCKdd0EBJPRBKY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrBiOOMWgG2qZ76Th5IRZiMtg847tsBDPj2E3zB6JfM0DR0LMs
	qZb2GnFDHvAabp9jaSY3O9opwa7fc7skHw1bTQg5x/pV9BaRS+vl1nz8
X-Gm-Gg: AZFdTZdQN3ow27km5l4IH4cqf43gRz42p3uCqIIm/OHW3IlZyJdD/Nt4vdE5CPuCgTe
	KJ1siMk+z4iTC0ysz09ULkm1iFhdlG9HyaQi8LD3n0u1T6sj64OS7+Qu5CyJ6+O2haid3wGTabT
	RuL5TQPD0YZ9vA9laAQ4qfYNe/kvW1H7gfPcT2T/PUiGZYbdSmxnxs7mpoMhcz7d+NVYMcmrbS1
	dKHKeB7rakgCYz5z4G+RVpdvOsPRvSSX7wgfpRsm681lAw9mvYAVWRqayJraDbTJ6a9C8gP7nwz
	XFsPHsmBNKDF3jcUlMtonP1SAbyTFqHPBGBp7u5ogAqaZ4U0+qU+QzYQs8k/xdkv0ZhQRB8oAgX
	U+qxgzUWBwG4RtG65gJLTVcCJo9ZWbwml5Pg3s9tGhCIwVRqrK8H2PGu76nVYunup4fX7j7hKIs
	B4UTyuQR4Q/gnEV6u09PJRfuTGyGbqVmP3rYxvjlePy6rVlCtP1JcPU1QZJFbPfrIvL7Tp2Op9G
	RQP10oFtoI3QRKGXuhgWzJic7aXgLaXoWJ66imsZHtMDZHmLboIwQDMaYT+fY+49hFx55/9uIUx
	MUnaGURTj4MNACOVTUmoL+WOb3NdlyzaeAuEEBkn1ETpwc7S0Q==
X-Received: by 2002:a05:6a00:b88:b0:8e1:cbec:c9d2 with SMTP id d2e1a72fcca58-8e7c525d596mr1994120b3a.36.1796973672887;
        Thu, 10 Dec 2026 23:21:12 -0800 (PST)
Received: from hongfeng.mioffice.cn ([43.224.245.240])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e86bea4a9fsm523171b3a.8.2026.12.10.23.21.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:21:12 -0800 (PST)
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
Subject: [RFC PATCH 2/4] mm/swap, zram: pass the freed slot range to swap_slot_free_notify()
Date: Fri, 11 Dec 2026 15:20:44 +0800
Message-ID: <20261211072047.1868714-3-chenhongfeng0212@gmail.com>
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

swap_range_free() already has the freed slots as one contiguous range,
so pass the whole range to swap_slot_free_notify() instead of calling
it for each slot.

zram_slot_free_notify() still clears each slot under its slot lock.
Instead of freeing each handle right away, it collects the handles and
frees them with zs_free_batch(), up to ZS_FREE_BATCH_MAX at a time.

Signed-off-by: Hongfeng Chen <hongfengchen@xiaomi.com>
---
 drivers/block/zram/zram_drv.c | 58 ++++++++++++++++++++++++++++++++---
 include/linux/blkdev.h        |  3 +-
 mm/swapfile.c                 |  7 +++--
 3 files changed, 59 insertions(+), 9 deletions(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 6e1d25f51da6..3413ed45fcc4 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -2088,7 +2088,8 @@ static bool zram_meta_alloc(struct zram *zram, u64 disksize)
 	return true;
 }
 
-static void slot_free(struct zram *zram, unsigned long index)
+static __always_inline struct zs_handle *
+__slot_free(struct zram *zram, unsigned long index)
 {
 	struct zs_handle *handle;
 
@@ -2129,16 +2130,26 @@ static void slot_free(struct zram *zram, unsigned long index)
 
 	handle = &zram->table[index].handle;
 	if (!zs_handle_is_allocated(handle))
-		return;
-
-	zs_free(zram->mem_pool, handle);
+		return NULL;
 
 	zram_stat_sub(zram, ZRAM_STAT_COMPR_DATA_SIZE,
 		      get_slot_size(zram, index));
+	zram_stat_sub(zram, ZRAM_STAT_PAGES_STORED, 1);
+	set_slot_size(zram, index, 0);
+	return handle;
 out:
 	zram_stat_sub(zram, ZRAM_STAT_PAGES_STORED, 1);
 	zram->table[index].element = 0;
 	set_slot_size(zram, index, 0);
+	return NULL;
+}
+
+static void slot_free(struct zram *zram, unsigned long index)
+{
+	struct zs_handle *handle = __slot_free(zram, index);
+
+	if (handle)
+		zs_free(zram->mem_pool, handle);
 }
 
 static int read_same_filled_page(struct zram *zram, struct page *page,
@@ -2860,13 +2871,50 @@ static void zram_submit_bio(struct bio *bio)
 	}
 }
 
+static noinline void zram_slot_free_range(struct zram *zram,
+					  unsigned long offset, unsigned int nr)
+{
+	struct zs_handle *handles[ZS_FREE_BATCH_MAX] __uninitialized;
+	unsigned int i, n = 0;
+
+	zram_stat_add(zram, ZRAM_STAT_NOTIFY_FREE, nr);
+	for (i = 0; i < nr; i++) {
+		unsigned long index = offset + i;
+		struct zs_handle *handle;
+
+		if (!slot_trylock(zram, index)) {
+			atomic64_inc(&zram->stats.miss_free);
+			continue;
+		}
+
+		handle = __slot_free(zram, index);
+		slot_unlock(zram, index);
+		if (!handle)
+			continue;
+		handles[n++] = handle;
+		if (n == ZS_FREE_BATCH_MAX) {
+			zs_free_batch(zram->mem_pool, handles, n);
+			n = 0;
+		}
+	}
+	if (n == 1)
+		zs_free(zram->mem_pool, handles[0]);
+	else if (n)
+		zs_free_batch(zram->mem_pool, handles, n);
+}
+
 static void zram_slot_free_notify(struct block_device *bdev,
-				unsigned long index)
+				  unsigned long index, unsigned int nr)
 {
 	struct zram *zram;
 
 	zram = bdev->bd_disk->private_data;
 
+	if (nr > 1) {
+		zram_slot_free_range(zram, index, nr);
+		return;
+	}
+
 	zram_stat_add(zram, ZRAM_STAT_NOTIFY_FREE, 1);
 	if (!slot_trylock(zram, index)) {
 		atomic64_inc(&zram->stats.miss_free);
diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
index 215753171cef..6e00ad2f2477 100644
--- a/include/linux/blkdev.h
+++ b/include/linux/blkdev.h
@@ -1589,7 +1589,8 @@ struct block_device_operations {
 	int (*set_read_only)(struct block_device *bdev, bool ro);
 	void (*free_disk)(struct gendisk *disk);
 	/* this callback is with swap_lock and sometimes page table lock held */
-	void (*swap_slot_free_notify) (struct block_device *, unsigned long);
+	void (*swap_slot_free_notify) (struct block_device *, unsigned long,
+				       unsigned int);
 	int (*report_zones)(struct gendisk *, sector_t sector,
 			    unsigned int nr_zones,
 			    struct blk_report_zones_args *args);
diff --git a/mm/swapfile.c b/mm/swapfile.c
index bad1e45878cc..fae4be6da633 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -1386,7 +1386,8 @@ static void swap_range_free(struct swap_info_struct *si, unsigned long offset,
 			    unsigned int nr_entries)
 {
 	unsigned long end = offset + nr_entries - 1;
-	void (*swap_slot_free_notify)(struct block_device *, unsigned long);
+	void (*swap_slot_free_notify)(struct block_device *, unsigned long,
+				      unsigned int);
 
 	zswap_invalidate(si->type, offset, nr_entries);
 
@@ -1395,10 +1396,10 @@ static void swap_range_free(struct swap_info_struct *si, unsigned long offset,
 			si->bdev->bd_disk->fops->swap_slot_free_notify;
 	else
 		swap_slot_free_notify = NULL;
+	if (swap_slot_free_notify)
+		swap_slot_free_notify(si->bdev, offset, nr_entries);
 	while (offset <= end) {
 		arch_swap_invalidate_page(si->type, offset);
-		if (swap_slot_free_notify)
-			swap_slot_free_notify(si->bdev, offset);
 		offset++;
 	}
 
-- 
2.55.0

