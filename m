Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971855;
	b=TYRd7CRQ41ebjmiptvWIwT6IUWGVsy0dkx9YcSNSZreNcoIt2ru3eQflOF4DwSCLTviA
	 OB4m1Taq2idVK+cE66kUm5sr9UnDgC7AgHFY9o7Mmt0z57rSrlgsVHYocIErIBBU3CBv8
	 y6eZKLKs3tkUxTLGjUYa7e64UQJyGSdhfY0azeow4JZSZFi3Y1UCiyNvoO/i8Tlrm1nAu
	 Pj5p6S8pmPTEEKAKwD3t49rsfKJGpl+N2Rq03lnkDhCvS0q3Tg2wRVWmNanpi/iECmnVK
	 wc77cQyJLQDzQBcdHIBdW/L2em0E860p9svKdQnNtt422Jn9IPU/39Ic0bTNAxcTySw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971855;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ynwe7mbjutSRbAr1a1pqbDL/SbquxgjsUiaPLO3ZBk8=;
	b=cxZbAsNwRX7mLhzS+c86o0MElt7o0jeTWXsvMPFZZCFTkgnHKXOtO8sA3BQOeu1wWsWP
	 zpyA4AOTRpk2FHBMLOtmiBO+WudrXpC1d7mtsYI4cXYddkx7bc4DTVJwjHVDCXfHhuZPL
	 q50vWIFj+WHep8XAkXqB03JiOfrZs3GwY5XPqHGWIUXYgiUL8UjYC99LlLuFaKwhdIaF8
	 +zXoMGhPwwPpaVA/pKO4UxbnXrPqzodqS5GglETmoyB+OYdH8NTLU7Hjjc+q+DMOYIpCV
	 6enyBGx7KO3NN8vA+iqoJ3hJwk1nJBVQevJ8PYjCORNtd8o1tDLrpPVSRhloP6+3oRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZdeyvCmU;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA3EB606A336
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:50:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA3EB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZdeyvCmU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796971855; x=1828507855;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Ynwe7mbjutSRbAr1a1pqbDL/SbquxgjsUiaPLO3ZBk8=;
  b=ZdeyvCmUPYgUI9z0tcIq7KB9JbcfikZTmsTYpqoh681HVbc+iOUKLutr
   qfQIYrzC7HLcRy9RijVfwoCsQJJskiAR/veEIzrrn2+zX7wrph1ju1sQj
   9y5J0Q1CcagB4cpUVnTVjfFT0ob9mFcpA6VKwEqDOygV22Kx52vdXHHEN
   N+6cOnC3uC9k2nHYeM+CALUgyIJdm90PP1nuTwFzqqSMlplA/s1iglW7U
   zOGvy+h14gVnjsHSfFAyUH2//WvSRDqZyLlxYr8e9jw1S0RW37rv3Hr+t
   ug9JY36AfBJXyqkpRsuH3NgnaNysJzdeNOdZRzNSUc/d2GzvH3qR62L/p
   A==;
X-CSE-ConnectionGUID: 40Aa7WakQz+rh3ax1TPg/A==
X-CSE-MsgGUID: Djm1xMeJSLafurYrwQ8tVA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5912709"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5912709"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 22:50:52 -0800
X-CSE-ConnectionGUID: rEcVaVv2TFuFmzfsATFYjw==
X-CSE-MsgGUID: EqFZC/i+Rvuyf0DnfBSvNA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="16347219"
Received: from gsse-cloud1.jf.intel.com ([10.54.39.91])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 22:50:52 -0800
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
Subject: [PATCH v8 05/29] drm/ttm: Add fault injection for beneficial-order allocation failures
Date: Thu, 10 Dec 2026 22:50:18 -0800
Message-Id: <20261211065042.961733-6-matthew.brost@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211065042.961733-1-matthew.brost@intel.com>
References: <20261211065042.961733-1-matthew.brost@intel.com>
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
index eceafb7c89a6..1b5bea248bc6 100644
--- a/drivers/gpu/drm/ttm/ttm_pool.c
+++ b/drivers/gpu/drm/ttm/ttm_pool.c
@@ -53,6 +53,7 @@
 #ifdef CONFIG_FAULT_INJECTION
 #include <linux/fault-inject.h>
 static DECLARE_FAULT_ATTR(backup_fault_inject);
+static DECLARE_FAULT_ATTR(beneficial_order_fault_inject);
 
 /*
  * Exposed to ttm_backup.c so a mid-compound subpage can be made to fail
@@ -875,17 +876,20 @@ struct ttm_pool_alloc_iter {
 	struct ttm_tt *tt;
 	const struct ttm_operation_ctx *ctx;
 	struct ttm_pool_alloc_state *alloc;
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
@@ -894,6 +898,18 @@ static struct page *ttm_pool_iter_acquire_page(struct ttm_pool_alloc_iter *it)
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
@@ -924,7 +940,10 @@ static int ttm_pool_iter_lower_order(struct ttm_pool_alloc_iter *it)
 	if (!it->order)
 		return -ENOMEM;
 
-	it->order--;
+	if (it->fail_beneficial)
+		it->order = it->beneficial_order - 1;
+	else
+		it->order--;
 	it->page_caching = it->tt->caching;
 	it->allow_pools = true;
 
@@ -941,6 +960,7 @@ static int __ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
 		.tt = tt,
 		.ctx = ctx,
 		.alloc = alloc,
+		.beneficial_order = ttm_pool_beneficial_order(pool),
 		.page_caching = tt->caching,
 		.allow_pools = true,
 	};
@@ -1670,6 +1690,9 @@ int ttm_pool_mgr_init(void)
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

