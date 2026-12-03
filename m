Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335217;
	b=tjcIYMoJoULrz0wu5A9VhU31zB5DnrLs161sc5mR9S2ef9f9eogo/unfJK8l34b3hm5x
	 P7Lgnx/K1PCRTguHe5qpufC4qV+/meUB6aNL6d2tO5TyM/puu8d/YAneuyLYmDoa47whA
	 YYqjDPLogWpsqkYlZfRqLKFAOM61XtydVV0f6JeIsxrQ8jYf6nbOUxE72WMtGTf8v3FSt
	 wDxq6iqNuHM8iyCo21ObNdfOUZPU7fMF10Oie/e5q+MuJ2CgS4r5ZTFyh4fpW1s/MPHvQ
	 y8kRGqHPLDppNzyTku9hh/2p/6egahozsKW1+dZOMGmpwg3Vl6dAk/fjK+nepNKP5+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ThsQRIMfyIdHvaog63ByKDjLPJ3PzJvnlt5rPdm40sQ=;
	b=gK71AcDWJIXnJ7zH88fIsjFXpM/9phl7Ql2WFolKD2iIfZQfBXzUaDr4nE8Z0TJH1Cd2
	 TqJwIJIUYqAOUEwoLYvRaF+Rvwjs23f3ocvQC39TRc0QH36hyMZ9vHdKzyD03HUy23iI2
	 ChyU/Dgix+ivk5mbX//ew5C7XH10NgAoQYy8B3RM8JGsuZBXxQb78NvHYAodoEwnoJbh3
	 XQVcXauGMyPJ7Z5X0yATS20t1j4hJGX54LVDQnPKTFFs4ahmBfKGJ0qwQVKkpHI1IUcyv
	 Lhi6Z+5XIoqXhBgLHvEsfoFu8rnSnGVG7g2VYPWEwnIbWYuTr/PYcjjUWJwlb55lv4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W4rwx2ZT;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9333E606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 22:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9333E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W4rwx2ZT
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b335eeb340so2548767b3.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 14:00:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796335216; x=1796940016; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ThsQRIMfyIdHvaog63ByKDjLPJ3PzJvnlt5rPdm40sQ=;
        b=W4rwx2ZTdxiHyeMVtOw6RHaCZDyDBxQBlq/bkKPdg5a3hQGsGsch1wpo48/+cbCXmS
         5nbA0UHHHDIcIcuNe7bMnW6t5ZUVgt8S5JPhrUKknUX30lKVR6Rk7phAphA23I7woNHh
         p441u2hkpnlCugM60okEOF2ud8pUZCjduCsbBoEwjzv5YpzfUb2+S9Kdp9uI+FkZm1Mf
         OqbP11BvEx65fHfWZeFzKT0ZdwZPfco2F5JRw+iVkOa5CRBI0CQdIOCsWi3/59jITezW
         0HZCzDtDSPuoZe8JkXMFEw8+MmRWfkk3GjGaWUbkHWG0AE4hKixpZ6vUqQdGySZSzBkw
         HcJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335216; x=1796940016;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ThsQRIMfyIdHvaog63ByKDjLPJ3PzJvnlt5rPdm40sQ=;
        b=z/kANUdbzFvUMBsDZ6xi3wZ2uBjaX7AjI7nNftKwOjCqU3fBMp+NUpns9WbOmlQduJ
         q9BNzAL3dRobuhaBvLdrMp7UaGtJ3qqPaLYHHDy9MIjDuV2mxMTYWu13lb0zm24aSmtL
         EWT98ad1RAsTtmD6sevNLIb/voCqoG1Ku17UtTtgoBhurTcqyHTFPq2I0syIW2czih2t
         7OUwPBFbT9Tdc1jhEK9p9FUUC8zmdny/imcAplbU109fXdmWK/tlRWR8B639iD2x1hXO
         MU4QZNGCq6CAYFag8F04Lll9j7t9yuH9bxiBWkEyZYo8RAVPiYeNRSlkeO5IU9fkP2ct
         o7DQ==
X-Forwarded-Encrypted: i=1; AL+hErGkIc7/NoQo9A4cyDbZaa9L+mKRBjkebc4/CgDjt36pHonlaUYBLMT/SnFDWuqHPooykIpXM1wesSBwmm4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8vSOGtXjhwzajWymmGZ5jlM9wFeP+n+mPQRFSYWuPXNa/C3cO
	QL6clP/Z1LwCTL/DiKat4NAJC7W6HbhywLEiu74OvnSQayrVWDgqZydp
X-Gm-Gg: AZFdTZd29iMldjD1BZL9ZjxzhCDYIWvVVLW7dOxTUE+sn8AYPfR8h61IAuonQEAMJ6o
	E3FpoXhmsHMQTqoKcc1sXG/tWNolVyhf3iJHrWt4ExlmnSLixm49C1uWcCpiK+OIvFxxO+qhUwv
	YdlitcGMPH84HQWCENEPph2MyLMXktVlhwDHZG+kdYWlxlWrIDjY1dnGOaqGDoWWFy3Pfw3E1nh
	Pv5pBaBNoP/xrfLwyJGcy2z54VXZZ6EZdYnSIpSBR3xG77wgpeTHLvmr90A8tcPZjjeGAO0/mDn
	2D3CXw9OO6JoD7Dft5ODQRlCqqVaVrtL8Npu6EdyS0C7w2ZgEpGMmNVs95TCJNs4LIV6d7lAXbe
	ZaB2bQ7BjwlQiDMhNMW3DeNDhyvaTGewFmVnf+tKWFugn63qOe7OLnJZJUfffNS0JSeBlvnZSbh
	svmWPFSWhRurCtXZpIvXs7zU9XuT3FzlLggeB0SAziPkHBwkoVypE1FtrpfzHxkHk0vRFQPSi/1
	Y//KmF68TklzlVm6hRkKAqfy6tHdooVWabJ5kVNz+hNUQLYHxURljvVXQ26TQgjjZSOH6VyO/YT
	xG1CVm1QcDRFZsJum3+R2MwqlTNBNLGS4DzUjVAniiWncKariC+vwFt1+3pX1v0f/ehNoyBkv78
	LCkALaGs/pfNt2qSHlyc+ACFRhc0dGbrWkoAw
X-Received: by 2002:a05:690c:6284:b0:8b4:cd96:e2d7 with SMTP id 00721157ae682-8b66065bc13mr1120047b3.41.1796335215458;
        Thu, 03 Dec 2026 14:00:15 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:b::])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd1ba08sm194709d50.14.2026.12.03.14.00.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:00:14 -0800 (PST)
From: Nhat Pham <nphamcs@gmail.com>
To: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Michal Hocko <mhocko@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Hugh Dickins <hughd@google.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Arnd Bergmann <arnd@arndb.de>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	Marco Elver <elver@google.com>,
	Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Jeff Layton <jlayton@kernel.org>,
	linux-doc@vger.kernel.org,
	cgroups@vger.kernel.org,
	Tejun Heo <tj@kernel.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Subject: [PATCH v7 02/20] mm, swap: prepare the swap IO path for vswap
Date: Thu,  3 Dec 2026 13:59:52 -0800
Message-ID: <20261203220010.1302207-3-nphamcs@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261203220010.1302207-1-nphamcs@gmail.com>
References: <20261203220010.1302207-1-nphamcs@gmail.com>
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

Swap I/O derives its device and sector from folio->swap. A virtual entry
identifies the folio's slot, so the I/O path needs its selected physical
entry separately.

Pass the physical entry through submission and completion. Check batch
adjacency using the previous folio's entry and size, and carry reclaim's
NOFS restriction for the backend check. Physical folios still supply
their own entry.

Signed-off-by: Nhat Pham <nphamcs@gmail.com>
---
 include/linux/swap.h     |  2 +-
 include/linux/swap_ops.h | 11 ++++---
 mm/page_io.c             | 62 +++++++++++++++++++++-------------------
 mm/swap.h                |  3 +-
 mm/swapfile.c            |  6 ++--
 mm/vmscan.c              |  4 ++-
 mm/zswap.c               |  2 +-
 7 files changed, 49 insertions(+), 41 deletions(-)

diff --git a/include/linux/swap.h b/include/linux/swap.h
index b3849df810f7..26f63356da82 100644
--- a/include/linux/swap.h
+++ b/include/linux/swap.h
@@ -412,7 +412,7 @@ extern int __swap_count(swp_entry_t entry);
 extern bool swap_entry_swapped(struct swap_info_struct *si, swp_entry_t entry);
 extern int swp_swapcount(swp_entry_t entry);
 extern struct swap_info_struct *get_swap_device(swp_entry_t entry);
-sector_t swap_folio_sector(struct folio *folio);
+sector_t swap_entry_sector(swp_entry_t entry);
 
 /*
  * If there is an existing swap slot reference (swap entry) and the caller
diff --git a/include/linux/swap_ops.h b/include/linux/swap_ops.h
index d57b95931cd9..61c5abf59a7b 100644
--- a/include/linux/swap_ops.h
+++ b/include/linux/swap_ops.h
@@ -12,11 +12,14 @@ struct swap_iocb {
 	struct bio_vec		bvecs[SWAP_CLUSTER_MAX];
 	int			nr_bvecs;
 	int			len;
+	swp_entry_t		entry;	/* first slot in the batch; addresses the IO */
+	swp_entry_t		prev_entry;
 };
 
 struct swap_io_ctx {
 	struct swap_iocb	*sio;
 	struct swap_info_struct	*sis;
+	bool			nofs;
 
 	/*
 	 * Pressure window: opened by swap_read_folio() on the first folio
@@ -40,15 +43,15 @@ struct swap_io_ctx {
 struct swap_ops {
 	unsigned int		flags;
 
-	bool (*can_merge)(struct folio *folio, struct folio *prev_folio,
-			size_t prev_folio_size, int rw);
+	bool (*can_merge)(struct folio *folio, swp_entry_t phys,
+			struct swap_iocb *sio, int rw);
 	void (*submit_write)(struct swap_io_ctx *ctx);
 	void (*submit_read)(struct swap_io_ctx *ctx);
 };
 
 void swap_fs_prepare_rw(struct swap_io_ctx *ctx, int rw, struct iov_iter *iter);
-bool swap_fs_can_merge(struct folio *folio, struct folio *prev_folio,
-		size_t prev_folio_size, int rw);
+bool swap_fs_can_merge(struct folio *folio, swp_entry_t phys,
+		struct swap_iocb *sio, int rw);
 int swap_fs_activate(struct swap_info_struct *sis, const struct swap_ops *ops);
 
 #endif /* _MM_SWAP_OPS_H */
diff --git a/mm/page_io.c b/mm/page_io.c
index 62d1a5d42287..062bfce6f0de 100644
--- a/mm/page_io.c
+++ b/mm/page_io.c
@@ -265,7 +265,7 @@ int swap_writeout(struct swap_io_ctx *ctx, struct folio *folio)
 		return AOP_WRITEPAGE_ACTIVATE;
 	}
 
-	__swap_writeout(ctx, folio);
+	__swap_writeout(ctx, folio, folio->swap);
 	return 0;
 out_unlock:
 	folio_unlock(folio);
@@ -340,36 +340,36 @@ int sio_pool_init(void)
 }
 
 static bool swap_can_merge(struct swap_io_ctx *ctx, struct folio *folio,
-		int rw)
+		swp_entry_t phys, int rw)
 {
-	struct swap_info_struct *sis = __swap_entry_to_info(folio->swap);
-	struct bio_vec *last_bv = &ctx->sio->bvecs[ctx->sio->nr_bvecs - 1];
-	struct folio *prev_folio = bvec_folio(last_bv);
-	size_t prev_folio_size = folio_size(prev_folio);
+	struct swap_info_struct *sis = __swap_entry_to_info(phys);
 
 	if (ctx->sis != sis)
 		return false;
-	return sis->ops->can_merge(folio, prev_folio, prev_folio_size, rw);
+	return sis->ops->can_merge(folio, phys, ctx->sio, rw);
 }
 
-static void swap_add_folio(struct swap_io_ctx *ctx, struct folio *folio, int rw)
+static void swap_add_folio(struct swap_io_ctx *ctx, struct folio *folio,
+		swp_entry_t phys, int rw)
 {
-	struct swap_info_struct *sis = __swap_entry_to_info(folio->swap);
+	struct swap_info_struct *sis = __swap_entry_to_info(phys);
 	struct swap_iocb *sio = ctx->sio;
 
 	/*
 	 * Callers flush a batch this folio can't join before adding it,
 	 * see swap_read_folio() and __swap_writeout().
 	 */
-	VM_WARN_ON_ONCE(sio && !swap_can_merge(ctx, folio, rw));
+	VM_WARN_ON_ONCE(sio && !swap_can_merge(ctx, folio, phys, rw));
 
 	if (!sio) {
 		ctx->sis = sis;
 		ctx->sio = sio = mempool_alloc(sio_pool, GFP_NOIO);
 		sio->nr_bvecs = 0;
 		sio->len = 0;
+		sio->entry = phys;
 	}
 	bvec_set_folio(&sio->bvecs[sio->nr_bvecs], folio, folio_size(folio), 0);
+	sio->prev_entry = phys;
 	sio->len += folio_size(folio);
 
 	/*
@@ -388,7 +388,8 @@ static void swap_add_folio(struct swap_io_ctx *ctx, struct folio *folio, int rw)
 	}
 }
 
-void __swap_writeout(struct swap_io_ctx *ctx, struct folio *folio)
+void __swap_writeout(struct swap_io_ctx *ctx, struct folio *folio,
+		swp_entry_t phys)
 {
 	VM_BUG_ON_FOLIO(!folio_test_swapcache(folio), folio);
 
@@ -410,9 +411,9 @@ void __swap_writeout(struct swap_io_ctx *ctx, struct folio *folio)
 	 * swap_read_folio(). But the write path opens no pressure window,
 	 * so there is nothing to order this against.
 	 */
-	if (ctx->sio && !swap_can_merge(ctx, folio, WRITE))
+	if (ctx->sio && !swap_can_merge(ctx, folio, phys, WRITE))
 		swap_write_submit(ctx);
-	swap_add_folio(ctx, folio, WRITE);
+	swap_add_folio(ctx, folio, phys, WRITE);
 }
 
 /*
@@ -493,7 +494,7 @@ void swap_read_folio(struct swap_io_ctx *ctx, struct folio *folio)
 	 * window opens, so that each batch is billed for its own read
 	 * rather than for the next folio's lookup and decompression.
 	 */
-	if (ctx->sio && !swap_can_merge(ctx, folio, READ))
+	if (ctx->sio && !swap_can_merge(ctx, folio, folio->swap, READ))
 		swap_read_submit(ctx);
 
 	/*
@@ -529,7 +530,7 @@ void swap_read_folio(struct swap_io_ctx *ctx, struct folio *folio)
 
 	/* We have to read from slower devices. Increase zswap protection. */
 	zswap_folio_swapin(folio);
-	swap_add_folio(ctx, folio, READ);
+	swap_add_folio(ctx, folio, folio->swap, READ);
 
 	/*
 	 * Synchronous devices do the whole read at submission time, submit
@@ -561,8 +562,6 @@ static void swap_fs_write_complete(struct kiocb *iocb, long ret)
 	bool failed = ret != sio->len;
 
 	if (failed) {
-		struct folio *folio = bvec_folio(&sio->bvecs[0]);
-
 		/*
 		 * In the case of swap-over-nfs, this can be a temporary failure
 		 * if the system has limited memory for allocating transmit
@@ -570,7 +569,7 @@ static void swap_fs_write_complete(struct kiocb *iocb, long ret)
 		 * folio_rotate_reclaimable but rate-limit the messages.
 		 */
 		pr_err_ratelimited("Write error %ld on dio swapfile (%llu)\n",
-				   ret, swap_dev_pos(folio->swap));
+				   ret, swap_dev_pos(sio->entry));
 	}
 
 	swap_write_end(sio, failed);
@@ -642,7 +641,7 @@ static void swap_bdev_submit_write(struct swap_io_ctx *ctx)
 	bio_init(bio, ctx->sis->bdev, sio->bvecs, ARRAY_SIZE(sio->bvecs),
 			REQ_OP_WRITE | REQ_SWAP);
 	bio->bi_iter.bi_size = sio->len;
-	bio->bi_iter.bi_sector = swap_folio_sector(bio_first_folio_all(bio));
+	bio->bi_iter.bi_sector = swap_entry_sector(sio->entry);
 	bio_associate_blkg_from_folio(bio, bio_first_folio_all(bio));
 
 	if (ctx->sis->flags & SWP_SYNCHRONOUS_IO) {
@@ -671,7 +670,7 @@ static void swap_bdev_submit_read(struct swap_io_ctx *ctx)
 	bio_init(bio, ctx->sis->bdev, sio->bvecs, ARRAY_SIZE(sio->bvecs),
 			REQ_OP_READ);
 	bio->bi_iter.bi_size = sio->len;
-	bio->bi_iter.bi_sector = swap_folio_sector(bio_first_folio_all(bio));
+	bio->bi_iter.bi_sector = swap_entry_sector(sio->entry);
 
 	if (ctx->sis->flags & SWP_SYNCHRONOUS_IO) {
 		/*
@@ -689,13 +688,15 @@ static void swap_bdev_submit_read(struct swap_io_ctx *ctx)
 	}
 }
 
-static bool swap_bdev_can_merge(struct folio *folio, struct folio *prev_folio,
-		size_t prev_folio_size, int rw)
+static bool swap_bdev_can_merge(struct folio *folio, swp_entry_t phys,
+		struct swap_iocb *sio, int rw)
 {
-	if (swap_folio_sector(folio) !=
-	    swap_folio_sector(prev_folio) + (prev_folio_size >> SECTOR_SHIFT))
+	struct bio_vec *last_bv = &sio->bvecs[sio->nr_bvecs - 1];
+
+	if (swap_entry_sector(phys) !=
+	    swap_entry_sector(sio->prev_entry) + (last_bv->bv_len >> SECTOR_SHIFT))
 		return false;
-	if (rw == WRITE && !folio_blkg_can_merge(folio, prev_folio))
+	if (rw == WRITE && !folio_blkg_can_merge(folio, bvec_folio(last_bv)))
 		return false;
 	return true;
 }
@@ -711,7 +712,7 @@ void swap_fs_prepare_rw(struct swap_io_ctx *ctx, int rw, struct iov_iter *iter)
 	struct swap_iocb *sio = ctx->sio;
 
 	init_sync_kiocb(&sio->iocb, ctx->sis->swap_file);
-	sio->iocb.ki_pos = swap_dev_pos(bvec_folio(&sio->bvecs[0])->swap);
+	sio->iocb.ki_pos = swap_dev_pos(sio->entry);
 	if (rw == WRITE)
 		sio->iocb.ki_complete = swap_fs_write_complete;
 	else
@@ -722,11 +723,12 @@ void swap_fs_prepare_rw(struct swap_io_ctx *ctx, int rw, struct iov_iter *iter)
 }
 EXPORT_SYMBOL_GPL(swap_fs_prepare_rw);
 
-bool swap_fs_can_merge(struct folio *folio, struct folio *prev_folio,
-		size_t prev_folio_size, int rw)
+bool swap_fs_can_merge(struct folio *folio, swp_entry_t phys,
+		struct swap_iocb *sio, int rw)
 {
-	return swap_dev_pos(folio->swap) ==
-		swap_dev_pos(prev_folio->swap) + prev_folio_size;
+	struct bio_vec *last_bv = &sio->bvecs[sio->nr_bvecs - 1];
+
+	return swap_dev_pos(phys) == swap_dev_pos(sio->prev_entry) + last_bv->bv_len;
 }
 EXPORT_SYMBOL_GPL(swap_fs_can_merge);
 
diff --git a/mm/swap.h b/mm/swap.h
index 0eaedbedc3d6..95c5be9c8c27 100644
--- a/mm/swap.h
+++ b/mm/swap.h
@@ -320,7 +320,8 @@ void swap_read_folio(struct swap_io_ctx *ctx, struct folio *folio);
 void swap_read_submit(struct swap_io_ctx *ctx);
 void swap_write_submit(struct swap_io_ctx *ctx);
 int swap_writeout(struct swap_io_ctx *ctx, struct folio *folio);
-void __swap_writeout(struct swap_io_ctx *ctx, struct folio *folio);
+void __swap_writeout(struct swap_io_ctx *ctx, struct folio *folio,
+		swp_entry_t phys);
 
 /* linux/mm/swap_state.c */
 extern struct address_space swap_space __read_mostly;
diff --git a/mm/swapfile.c b/mm/swapfile.c
index 818189c82ea9..153e73b96a7a 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -330,14 +330,14 @@ offset_to_swap_extent(struct swap_info_struct *sis, unsigned long offset)
 	BUG();
 }
 
-sector_t swap_folio_sector(struct folio *folio)
+sector_t swap_entry_sector(swp_entry_t entry)
 {
-	struct swap_info_struct *sis = __swap_entry_to_info(folio->swap);
+	struct swap_info_struct *sis = __swap_entry_to_info(entry);
 	struct swap_extent *se;
 	sector_t sector;
 	pgoff_t offset;
 
-	offset = swp_offset(folio->swap);
+	offset = swp_offset(entry);
 	se = offset_to_swap_extent(sis, offset);
 	sector = se->start_block + (offset - se->start_page);
 	return sector << (PAGE_SHIFT - 9);
diff --git a/mm/vmscan.c b/mm/vmscan.c
index 99cb209797b4..3ad66f2a16d8 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -1115,7 +1115,9 @@ static unsigned int shrink_folio_list(struct list_head *folio_list,
 	unsigned int nr_reclaimed = 0, nr_demoted = 0;
 	unsigned int pgactivate = 0;
 	bool do_demote_pass;
-	struct swap_io_ctx ctx = {};
+	struct swap_io_ctx ctx = {
+		.nofs = !(sc->gfp_mask & __GFP_FS),
+	};
 
 	folio_batch_init(&free_folios);
 	memset(stat, 0, sizeof(*stat));
diff --git a/mm/zswap.c b/mm/zswap.c
index ff3b0ceb10f4..4732d2938f4a 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1163,7 +1163,7 @@ static int zswap_writeback_entry(struct swap_io_ctx *ctx,
 	folio_put(folio);
 
 	/* start writeback */
-	__swap_writeout(ctx, folio);
+	__swap_writeout(ctx, folio, folio->swap);
 
 	return 0;
 
-- 
2.53.1-Meta

