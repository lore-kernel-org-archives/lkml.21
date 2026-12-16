Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399879;
	b=ZlI0Tng7ypJXDw57pDZHrQxDQ3UnJur9U1m+l4EAeWhYT2OAEouhMpcpvYxVMLNn2D4t
	 GglGJWPtFYjf426i89XLyIjP4Q0byqsZy8ldOAUjbc4lpuxAjAHIrRcLnbtGB+XQM99Fo
	 klkG+qQ1wMMV2rYfr1jrVNiaZoIbfhxO/KNlRxcARmDkKt4u4MI5rSfTN4IwhrI1wZ7Yg
	 ccwtLdzvHhJwSIXO93jcgGJ6t1JN+nPxTbpelmoTV+SJyxkXz57d6cpKuYVOFY4yghKMM
	 HzTVsgfeVKX5FGhqPZ7jVwUZS4G7mZ39jBHDFAKq77SxO/gpIrGxOvn0iF96DmYEl5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399879;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=YvA9QbXPG/1s5NMbXDeQxCgs9/lAbgnL2hDneba223c=;
	b=g9H6t4RQM13ZpUmYNlVxG7N9+Iau3UIWOccQmz3nTSVQgVGQhRy/XnYn7oL4dzF3oFx9
	 3mqy7h5YvnmV0hB/MnjHJ7zRvrLPUMbD7jSuMzD1kD3Val353NqHDdWTNzS3XM/fFe4oz
	 SZLy5stINs1RpZtHunQYhHWJPxa6fkz6U8MnMXAJoEbm3uC0itzqegJ57LpD7HMsCz9KE
	 FvBmSeKKWy6aK2GBACSRnk2gszCWA+kXD6chUjHtUF1xZyHSEteVsY+pQiXaS9JvJ+6vU
	 jWMEnCjnRtlbfqLpSriQSyUpogH5OQznY5YRIQGgBhXbmw2rxejYG595ApjwCD1RuHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ErB7rHCQ;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 090F1606A337
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:44:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 090F1606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ErB7rHCQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797399879; x=1828935879;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=YvA9QbXPG/1s5NMbXDeQxCgs9/lAbgnL2hDneba223c=;
  b=ErB7rHCQnbT3sRyynwT68fqHorIiCEWlBMRMzgVBSOHfgu26bF2O7+jd
   UP2pls91fEry+Tbl/iM9g6xtopYRwvqVBzbOAKNNgtoUYF5z1XDGa9NlN
   9HXsFxtnwXvV2MJR1RcwBGu7NdVyxJDW47qi+h4Hp4Sm1kBIKFRVYQ6F8
   GMQjCXk7PcDXzX1yJwf43+BweGc6oo8k33PP/TcIW2+GoNOYLuMS3zyMU
   vxktv20uN4XHrOgZr4sLzdKfsX3gUCZzJ1owqVhdWpuYbo3jH/D96zWqN
   llevFHb9zEV7bWyUgWj+mWwF7vyo5AFoIj7gf37gNvcwP1PV32MLbFH6n
   A==;
X-CSE-ConnectionGUID: MRmm1vFuTLi8VJELq7Y1Jg==
X-CSE-MsgGUID: N3vDWla9SMWBIUgX9g32Dw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6354481"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6354481"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 21:44:36 -0800
X-CSE-ConnectionGUID: 9jnjM4RESrODkp7kvbTHhQ==
X-CSE-MsgGUID: EjWiaqN9Ste2hnv9omNkNw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17339188"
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
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
Subject: [PATCH v9 05/29] drm/ttm: Add fault injection for beneficial-order allocation failures
Date: Tue, 15 Dec 2026 21:44:05 -0800
Message-Id: <20261216054429.1443990-6-matthew.brost@intel.com>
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

Add a beneficial_order_fault_inject debugfs fault attribute, mirroring
backup_fault_inject, that forces allocation at (or above) the device's
beneficial order to fail in __ttm_pool_alloc(). When triggered, both the
pool take and the system page allocation are skipped for that order, so
the allocation falls into the existing lower-the-order path and the tt
ends up backed by sub-optimal pages.

This lets the sub-optimal page tracking and the driver-side defrag path
be exercised deterministically, without having to drive the system into
real memory fragmentation to provoke a sub-optimal backing.

The knob is registered at
/sys/kernel/debug/ttm/beneficial_order_fault_inject and compiles out
when CONFIG_FAULT_INJECTION is disabled.

v7:
 - Return the page from ttm_pool_iter_acquire_page() (Natalie)
v8:
 - Adjust for TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED removal (Sashiko)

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
Reviewed-by: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
---
 drivers/gpu/drm/ttm/ttm_pool.c | 27 +++++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_pool.c
index 63b617bc888d..9ffe1fd7063e 100644
--- a/drivers/gpu/drm/ttm/ttm_pool.c
+++ b/drivers/gpu/drm/ttm/ttm_pool.c
@@ -53,6 +53,7 @@
 #ifdef CONFIG_FAULT_INJECTION
 #include <linux/fault-inject.h>
 static DECLARE_FAULT_ATTR(backup_fault_inject);
+static DECLARE_FAULT_ATTR(beneficial_order_fault_inject);
 
 /*
  * Exposed to ttm_backup.c so a mid-compound subpage can be made to fail
@@ -874,17 +875,20 @@ struct ttm_pool_alloc_iter {
 	struct ttm_pool *pool;
 	struct ttm_tt *tt;
 	const struct ttm_operation_ctx *ctx;
+	unsigned int beneficial_order;
 	gfp_t gfp_flags;
 
 	/* Mutated as the loop walks the orders. */
 	unsigned int order;
 	enum ttm_caching page_caching;
 	bool allow_pools;
+	bool fail_beneficial;
 };
 
 /*
  * Acquire a single page for the current order. Tries a same-order pool page,
- * then a fresh system allocation.
+ * then a fresh system allocation. Fault injection can force the
+ * beneficial-order paths to "fail".
  *
  * Returns the page, or NULL on failure.
  */
@@ -893,6 +897,18 @@ static struct page *ttm_pool_iter_acquire_page(struct ttm_pool_alloc_iter *it)
 	struct ttm_pool_type *pt;
 	struct page *p;
 
+	/*
+	 * Fault injection: pretend allocation at (or above) the device's
+	 * beneficial order failed, forcing a sub-optimal backing. Exercises the
+	 * sub-optimal page tracking and the driver defrag path without
+	 * driving the system into real fragmentation.
+	 */
+	it->fail_beneficial = IS_ENABLED(CONFIG_FAULT_INJECTION) &&
+		it->beneficial_order && it->order >= it->beneficial_order &&
+		should_fail(&beneficial_order_fault_inject, 1);
+	if (it->fail_beneficial)
+		return NULL;
+
 	/* Try to allocate a page from a pool if one exists. */
 	pt = ttm_pool_select_type(it->pool, it->page_caching, it->order);
 	if (pt && it->allow_pools) {
@@ -923,7 +939,10 @@ static int ttm_pool_iter_lower_order(struct ttm_pool_alloc_iter *it)
 	if (!it->order)
 		return -ENOMEM;
 
-	it->order--;
+	if (it->fail_beneficial)
+		it->order = it->beneficial_order - 1;
+	else
+		it->order--;
 	it->page_caching = it->tt->caching;
 	it->allow_pools = true;
 
@@ -939,6 +958,7 @@ static int __ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
 		.pool = pool,
 		.tt = tt,
 		.ctx = ctx,
+		.beneficial_order = ttm_pool_beneficial_order(pool),
 		.page_caching = tt->caching,
 		.allow_pools = true,
 	};
@@ -1668,6 +1688,9 @@ int ttm_pool_mgr_init(void)
 #ifdef CONFIG_FAULT_INJECTION
 	fault_create_debugfs_attr("backup_fault_inject", ttm_debugfs_root,
 				  &backup_fault_inject);
+	fault_create_debugfs_attr("beneficial_order_fault_inject",
+				  ttm_debugfs_root,
+				  &beneficial_order_fault_inject);
 #endif
 #endif
 
-- 
2.34.1

