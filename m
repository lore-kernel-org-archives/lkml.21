Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399880;
	b=DfFFm5lC125miamDmpZ6KtzSnQAZerakUJhvNlTMThJwFrcUtMHZZvecCKZq66irq2z8
	 X5eRziYc0f1wWkJ4sdZ6Xge3wFlh6P2sUnoyfAfnM+mpgbn8SxoIcE0O+bGYPj6iuvl6M
	 rZATxPvX9W1xaEnlri3/xv9sCpBh7MKhXEyLsQzRBAj+DI2yjJT5sik/aGGrdEPgwueao
	 kLkEqwVGxPw0PQzjoUpXnVGo0snFA1sabGeaj5uaUykITYh9/eIQIyNNK6U/6g3hmHN1e
	 RVpSJA0XK7S8gYzFah5vwaSSg5S8XPsIGFKzWQvcPBL8hM7/jpZIEWvz4pG3Fs3LMgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399880;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=bWeBiGtLCO0trDt5WHZXg8QSgDE60+KXaRRVszObg5A=;
	b=OXpqi4X+5NDvHQrwqxyzBmZqpl6z/cD/UHkrBxBh2gohAqe6n8uhDx44PcG1NVKr5GPu
	 4i2Znr49ox1Gvuc80Wb0V7WlZ8wpjnFSLg3MNd7N5jzEMTPlyBi7A8g7U8Ccxz6lejDug
	 aArYCKQ0tU7rp+/9htZvnw06rbRzbqKWnxMlYa4HKs8GsykloI06lbZs9y25LZtslt7es
	 foEp1hNilkpZoV+VgnazX7We875QqUyW+uT1IdiIRXiilDWhPaiq4NvoH5Lz+tzaoDbWa
	 qUzzHtJg30W0M8V0UZRrFvoU6OeuZagZDMmQbVzLypVVGE663XO4VBBvt6Mq9ets7bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="m/vifaPn";
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C8A606A68A
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:44:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96C8A606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m/vifaPn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797399879; x=1828935879;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=bWeBiGtLCO0trDt5WHZXg8QSgDE60+KXaRRVszObg5A=;
  b=m/vifaPnmjrPAR3Hnke6/yH+LBdHALfDbR2jG1N8ziUaBfnddxi0e7UP
   M/ZrzWuWsA/pMn4lmUckTPBS37yHPFnoe1HJ2nfqXa2C4U31ewUMo/UED
   1nbGgXwxqhvHThySfNul+bqSP4jGu2EZnGTOLRBjN9qv/cc23ktEBwB8F
   hWo1aIZYvQJIce+6js+Xprv9yA5bK2l2Cn3t8wmsGtRBxvu2ui6ep/TFd
   by/yiqpGJU2ElKsjDFuQbGPu+J4xuH7rkd7qhV8lmVVifjI3noX9gJ1cm
   Puh43lyYXMeiSGhFtqeZmCSum+vjmvH5CxSPi/GUV/uv6inYcW4pUVi6i
   Q==;
X-CSE-ConnectionGUID: 6KxJoByuTF60X54tzBEXEA==
X-CSE-MsgGUID: ZrHk2dNHQRudOrs2IXxbCQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6354500"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6354500"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 21:44:36 -0800
X-CSE-ConnectionGUID: 2eZaLxk2RViIruYIxAPNOw==
X-CSE-MsgGUID: U/KHM5XCRQCvJvVvTda/lA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17339194"
Received: from gsse-cloud1.jf.intel.com ([10.54.39.91])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 21:44:36 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: Carlos Santa <carlos.santa@intel.com>,
	Ryan Neph <ryanneph@google.com>,
	Natalie Vock <nat@pixelcluster.dev>,
	Arun Pravin <arunpravin.paneerselvam@amd.com>,
	Matthew Auld <matthew.auld@intel.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Subject: [PATCH v9 07/29] drm/ttm/pool: Add beneficial-order page preallocation
Date: Tue, 15 Dec 2026 21:44:07 -0800
Message-Id: <20261216054429.1443990-8-matthew.brost@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216054429.1443990-1-matthew.brost@intel.com>
References: <20261216054429.1443990-1-matthew.brost@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Defragmenting a buffer object means replacing its sub-optimal (below the
beneficial order) chunks with beneficial-order ones. Allocating those
chunks is exactly the high-order, reclaim and compaction heavy work that
must not happen under the object's dma-resv lock, where it would stall
every other user of the object.

Add a small preallocation API so the high-order allocations can be done
up front, without any lock held:

- ttm_pool_prealloc_fill() allocates up to a requested number of chunks
  at the pool's beneficial order (with reclaim allowed) and applies the
  requested caching to all of them in a single set_pages_array_*()
  call. A short fill is not an error.
- ttm_pool_prealloc_dma_map() optionally DMA maps the chunks, so IOVA
  allocation and IOMMU updates also stay out of the lock for tts with a
  TTM managed dma_address array.
- ttm_pool_prealloc_fini() unmaps and frees any chunks left unconsumed.
- ttm_pool_prealloc_order() reports the chunk order, so callers can size
  the request from ttm_tt_suboptimal_pages().

The bag is consumed by the defragmentation path added in a following
patch. DMA-alloc pools and pools without a beneficial order are not
supported and get an empty bag. The beneficial-order fault injection
attribute also cuts fills short, to exercise partial fills.

v7:
 - Rebase / restructure to workout side ttm_bo_validate (Natalie)
 - Add dma-map prealloc support
 - Drop RB as enough has changed
v8:
 - Disable preallocation if the beneficial order exceeds MAX_PAGE_ORDER
   (Sashiko)
 - Zero the preallocated chunks (Sashiko)
v9:
 - Record the pool in the prealloc bag (Natalie)

Cc: Carlos Santa <carlos.santa@intel.com>
Cc: Ryan Neph <ryanneph@google.com>
Cc: Natalie Vock <nat@pixelcluster.dev>
Cc: Arun Pravin <arunpravin.paneerselvam@amd.com>
Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Cc: Maxime Ripard <mripard@kernel.org>
Cc: Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>
Cc: Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
---
 drivers/gpu/drm/ttm/ttm_pool.c | 201 +++++++++++++++++++++++++++++++++
 include/drm/ttm/ttm_pool.h     |  36 ++++++
 2 files changed, 237 insertions(+)

diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_pool.c
index bc40ded08496..882d0a3d73e8 100644
--- a/drivers/gpu/drm/ttm/ttm_pool.c
+++ b/drivers/gpu/drm/ttm/ttm_pool.c
@@ -1165,6 +1165,207 @@ void ttm_pool_free(struct ttm_pool *pool, struct ttm_tt *tt)
 }
 EXPORT_SYMBOL(ttm_pool_free);
 
+/**
+ * ttm_pool_prealloc_order() - Order of the chunks ttm_pool_prealloc_fill()
+ * allocates
+ * @pool: The pool.
+ *
+ * Return: The pool's beneficial order, 0 if it has none or if it exceeds
+ * MAX_PAGE_ORDER.
+ */
+unsigned int ttm_pool_prealloc_order(struct ttm_pool *pool)
+{
+	return ttm_pool_tracked_order(pool);
+}
+EXPORT_SYMBOL(ttm_pool_prealloc_order);
+
+/* Apply @caching to the @ncpages 4K pages in @cpages in one shot. */
+static int ttm_pool_prealloc_apply_caching(enum ttm_caching caching,
+					   struct page **cpages,
+					   unsigned int ncpages)
+{
+#ifdef CONFIG_X86
+	if (!ncpages)
+		return 0;
+
+	switch (caching) {
+	case ttm_cached:
+		break;
+	case ttm_write_combined:
+		return set_pages_array_wc(cpages, ncpages);
+	case ttm_uncached:
+		return set_pages_array_uc(cpages, ncpages);
+	}
+#endif
+	return 0;
+}
+
+/**
+ * ttm_pool_prealloc_fill() - Preallocate beneficial-order chunks
+ * @pool: The pool to allocate from.
+ * @caching: The cpu-caching to apply to the chunks.
+ * @pp: Prealloc bag to fill.
+ * @count: Number of beneficial-order chunks to attempt.
+ *
+ * Allocate up to @count zeroed chunks at the pool's beneficial order, with
+ * reclaim and compaction allowed, and apply @caching to them. The chunks
+ * replace live backing whose content the driver copies over asynchronously,
+ * and are zeroed so a copy that is late or never runs can't expose stale
+ * memory. Must be called without any dma-resv lock held, as it may stall in
+ * reclaim. A short (or empty) fill is not an error; the consumer copes with
+ * whatever was obtained. Pools without a beneficial order (or one above
+ * MAX_PAGE_ORDER) and DMA-alloc pools are not supported and leave the bag
+ * empty.
+ *
+ * Release the bag with ttm_pool_prealloc_fini().
+ *
+ * Return: 0 on success, negative error code on failure.
+ */
+int ttm_pool_prealloc_fill(struct ttm_pool *pool, enum ttm_caching caching,
+			   struct ttm_pool_prealloc *pp, unsigned int count)
+{
+	unsigned int order = ttm_pool_tracked_order(pool);
+	gfp_t gfp = GFP_USER | __GFP_ZERO;
+	struct page **cpages = NULL;
+	unsigned int i, ncpages = 0;
+	int r;
+
+	memset(pp, 0, sizeof(*pp));
+	pp->pool = pool;
+	pp->order = order;
+	pp->caching = caching;
+
+	if (!order || !count || ttm_pool_uses_dma_alloc(pool))
+		return 0;
+
+	/*
+	 * No highmem: caching is applied in bulk through the kernel mapping
+	 * below, so the pages must be permanently mapped.
+	 */
+	if (ttm_pool_uses_dma32(pool))
+		gfp |= GFP_DMA32;
+
+	pp->pages = kvzalloc_objs(*pp->pages, count);
+	if (!pp->pages)
+		return -ENOMEM;
+
+	if (IS_ENABLED(CONFIG_X86) && caching != ttm_cached) {
+		cpages = kvzalloc_objs(*cpages, (size_t)count << order);
+		if (!cpages) {
+			r = -ENOMEM;
+			goto err_free;
+		}
+	}
+
+	while (pp->count < count) {
+		struct page *p;
+
+		if (IS_ENABLED(CONFIG_FAULT_INJECTION) &&
+		    should_fail(&beneficial_order_fault_inject, 1))
+			break;
+
+		p = ttm_pool_alloc_page(pool, gfp, order, false);
+		if (!p)
+			break;
+
+		pp->pages[pp->count++] = p;
+		for (i = 0; cpages && i < (1U << order); i++)
+			cpages[ncpages++] = p + i;
+	}
+
+	r = ttm_pool_prealloc_apply_caching(caching, cpages, ncpages);
+	kvfree(cpages);
+	if (r)
+		goto err_free;
+
+	return 0;
+
+err_free:
+	/* Freeing restores write-back, whatever state the caching was left in. */
+	for (i = 0; i < pp->count; i++)
+		ttm_pool_free_page(pool, caching, order, pp->pages[i], false);
+	kvfree(pp->pages);
+	pp->pages = NULL;
+	pp->count = 0;
+	return r;
+}
+EXPORT_SYMBOL(ttm_pool_prealloc_fill);
+
+/**
+ * ttm_pool_prealloc_dma_map() - DMA map preallocated chunks
+ * @pool: The pool the chunks came from.
+ * @pp: Filled prealloc bag.
+ *
+ * For tts with a TTM managed dma_address array (e.g. created with
+ * ttm_sg_tt_init()), DMA map every unconsumed chunk of @pp up front, without
+ * holding any dma-resv lock, so that IOVA allocation and IOMMU page-table
+ * updates happen outside of it. Chunks never consumed are unmapped by
+ * ttm_pool_prealloc_fini(). Drivers that DMA map the tt themselves must not
+ * call this.
+ *
+ * Best effort: on failure the bag is left unmapped and the consumer maps the
+ * chunks itself.
+ *
+ * Return: 0 on success, negative error code on failure.
+ */
+int ttm_pool_prealloc_dma_map(struct ttm_pool *pool,
+			      struct ttm_pool_prealloc *pp)
+{
+	unsigned int i;
+	int r;
+
+	if (pp->dma_addrs || pp->used >= pp->count)
+		return 0;
+
+	if (WARN_ON_ONCE(!pool->dev || ttm_pool_uses_dma_alloc(pool)))
+		return -EINVAL;
+
+	pp->dma_addrs = kvmalloc_array(pp->count, sizeof(*pp->dma_addrs),
+				       GFP_KERNEL);
+	if (!pp->dma_addrs)
+		return -ENOMEM;
+
+	for (i = pp->used; i < pp->count; ++i) {
+		r = ttm_pool_map(pool, pp->order, pp->pages[i],
+				 &pp->dma_addrs[i]);
+		if (r)
+			goto err_unmap;
+	}
+
+	return 0;
+
+err_unmap:
+	while (i-- > pp->used)
+		ttm_pool_unmap(pool, pp->dma_addrs[i], 1U << pp->order);
+	kvfree(pp->dma_addrs);
+	pp->dma_addrs = NULL;
+	return r;
+}
+EXPORT_SYMBOL(ttm_pool_prealloc_dma_map);
+
+/**
+ * ttm_pool_prealloc_fini() - Release unconsumed preallocated chunks
+ * @pool: The pool the chunks came from.
+ * @pp: Prealloc bag. Consumed chunks are owned by their tt and left alone.
+ *
+ * Unconsumed chunks premapped by ttm_pool_prealloc_dma_map() are unmapped.
+ */
+void ttm_pool_prealloc_fini(struct ttm_pool *pool, struct ttm_pool_prealloc *pp)
+{
+	unsigned int i;
+
+	for (i = pp->used; i < pp->count; ++i) {
+		if (pp->dma_addrs)
+			ttm_pool_unmap(pool, pp->dma_addrs[i], 1U << pp->order);
+		ttm_pool_free_page(pool, pp->caching, pp->order, pp->pages[i],
+				   false);
+	}
+	kvfree(pp->dma_addrs);
+	kvfree(pp->pages);
+	memset(pp, 0, sizeof(*pp));
+}
+EXPORT_SYMBOL(ttm_pool_prealloc_fini);
+
 /**
  * ttm_pool_drop_backed_up() - Release content of a swapped-out struct ttm_tt
  * @tt: The struct ttm_tt.
diff --git a/include/drm/ttm/ttm_pool.h b/include/drm/ttm/ttm_pool.h
index 429f4f987a19..f7c535a36c4a 100644
--- a/include/drm/ttm/ttm_pool.h
+++ b/include/drm/ttm/ttm_pool.h
@@ -81,6 +81,42 @@ int ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
 		   struct ttm_operation_ctx *ctx);
 void ttm_pool_free(struct ttm_pool *pool, struct ttm_tt *tt);
 
+/**
+ * struct ttm_pool_prealloc - Beneficial-order pages preallocated outside locks
+ * @pool: The pool the chunks were allocated from.
+ * @pages: Array of @count preallocated chunks, each the head page of an
+ *         @order chunk.
+ * @dma_addrs: Optional per-chunk DMA addresses, parallel to @pages, set up by
+ *             ttm_pool_prealloc_dma_map(). NULL when the chunks are not
+ *             premapped.
+ * @order: Page order of every chunk, the pool's beneficial order.
+ * @caching: CPU caching applied to the chunks.
+ * @count: Number of valid entries in @pages.
+ * @used: Number of entries already consumed.
+ *
+ * Filled by ttm_pool_prealloc_fill() without holding any dma-resv lock, so
+ * that reclaim and compaction for beneficial-order pages happen outside of
+ * it. A defragmentation (see ttm_bo_defrag()) later consumes the chunks under
+ * the lock; ttm_pool_prealloc_fini() releases any unconsumed ones.
+ */
+struct ttm_pool_prealloc {
+	struct ttm_pool *pool;
+	struct page **pages;
+	dma_addr_t *dma_addrs;
+	unsigned int order;
+	enum ttm_caching caching;
+	unsigned int count;
+	unsigned int used;
+};
+
+int ttm_pool_prealloc_fill(struct ttm_pool *pool, enum ttm_caching caching,
+			   struct ttm_pool_prealloc *pp, unsigned int count);
+int ttm_pool_prealloc_dma_map(struct ttm_pool *pool,
+			      struct ttm_pool_prealloc *pp);
+void ttm_pool_prealloc_fini(struct ttm_pool *pool,
+			    struct ttm_pool_prealloc *pp);
+unsigned int ttm_pool_prealloc_order(struct ttm_pool *pool);
+
 void ttm_pool_init(struct ttm_pool *pool, struct device *dev,
 		   int nid, unsigned int alloc_flags);
 void ttm_pool_fini(struct ttm_pool *pool);
-- 
2.34.1

