Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954257;
	b=hAAu/69ZmhTkhMt86D5Eh1KlLCQ1TXp47TWnv5IiEv+rklg0xzG44dzshZe4hEiGvOIX
	 pXDSUMKtfQDdUNVFs5aokhMjOuDnN73t32hWQTjYRUO4kGnwEq0ooTaMLT4G3mjRGd/zs
	 +Hl2HVRVAhU1ovmxhpyCrKonVwROx7KPWcSJIKPXJS1xiT9Lp0Wew26o5zK+GYppi81/v
	 LlFpecsj8dmHlicDfA8w9ylbPzOSX7F9vMYJBu5cwgyD/08FhJdyz1o7FzHcxm2jRW9vb
	 AVA+DqLH/ksGCYcqYP392Pb/3PW7YeG77trAirtiG4LQQeoqV37dML/9wylYuo8obBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954257;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=YeinHM887JsImJ1K//kgP/8QrErbHw+GuJBxm471Gpk=;
	b=PC3XafGobkPAoNlIsS/GYDUN7SRlwa1K83UL4hiSOLwhVUKB8gyA761ogxSdZYSpXtFI
	 mr2upyvmF1u4E/GpEQoU5ZaSuQFbRpzbbqU9OkA5IgfH8DitaOBHRgdMy4Jc6VGdTO1gr
	 Lh+f/w8VYblIToNx0ewGiBwAXLVsrIClMvRNutnEMext8C4z9Fc15LEbMqdHLZVLcx/D/
	 QSMH4JNtyt8PecMk6zY23JYQ/GB3hibkDJC7dt3xx82sMn5s3yK58YZAmL06RfVEbkcEC
	 0zqiWEfab4O4Hn7mgd32vj0P5gscoeWfLLDb7AZ7OBo6HaWKex8NQCaBswEZrl+lGEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nWlfKDZj;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD52F606A334
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD52F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nWlfKDZj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796954258; x=1828490258;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=YeinHM887JsImJ1K//kgP/8QrErbHw+GuJBxm471Gpk=;
  b=nWlfKDZjFw4Frb9Gjf/iG0ZPn0pb61Lin842vASX7MRWc9Fg1s4HEaf8
   VvCWKBUK4suD4eASdC+gqpSDd7ywdW/fpUwmhCMpqE5bS9X+68D/bhQ65
   nYc1NZEmUbfppgPpbXLOEUrdCR5+k2k9ns6Yo+DmJ6A4I5Lmp7fADJseM
   ignbsBpimzOH1X/e3VmukDMDUVHCgH5stxUfYvszOzUakbvFF3hPOa3uE
   eJlLjqFyWQqTCjQOB0mUeHKO5AiAp3siGmzmVJRnwCP7KGbJtytzBvS1/
   qyZ3B1PnJTwqhJEhKCa4KeLqCArLtnlZbnB40E1qrzxoHrT4hni8E9ote
   g==;
X-CSE-ConnectionGUID: XQh9/V7/Q5WOCTEohfK4BQ==
X-CSE-MsgGUID: XM+Utsq5T1i4FXWE6cbWog==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5958129"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5958129"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 17:57:35 -0800
X-CSE-ConnectionGUID: 9XPmeUZhQLKYvorj29FY6g==
X-CSE-MsgGUID: WCJXdi2xTLySvvj3OOSLVg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="7228807"
Received: from gsse-cloud1.jf.intel.com ([10.54.39.91])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 17:57:34 -0800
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
Subject: [PATCH v7 05/30] drm/ttm: Add fault injection for beneficial-order allocation failures
Date: Thu, 10 Dec 2026 17:57:03 -0800
Message-Id: <20261211015728.724000-6-matthew.brost@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211015728.724000-1-matthew.brost@intel.com>
References: <20261211015728.724000-1-matthew.brost@intel.com>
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
the allocation falls into the existing lower-the-order path that sets
the TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED tt page flag.

This lets the TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED tracking and the
driver-side defrag path be exercised deterministically, without having to
drive the system into real memory fragmentation to provoke a sub-optimal
backing.

The knob is registered at
/sys/kernel/debug/ttm/beneficial_order_fault_inject and compiles out
when CONFIG_FAULT_INJECTION is disabled.

v7:
 - Return the page from ttm_pool_iter_acquire_page() (Natalie)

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
 drivers/gpu/drm/ttm/ttm_pool.c | 30 +++++++++++++++++++++++++++---
 1 file changed, 27 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_pool.c
index 8817818e808b..d26c72b38d74 100644
--- a/drivers/gpu/drm/ttm/ttm_pool.c
+++ b/drivers/gpu/drm/ttm/ttm_pool.c
@@ -53,6 +53,7 @@
 #ifdef CONFIG_FAULT_INJECTION
 #include <linux/fault-inject.h>
 static DECLARE_FAULT_ATTR(backup_fault_inject);
+static DECLARE_FAULT_ATTR(beneficial_order_fault_inject);
 
 /*
  * Exposed to ttm_backup.c so a mid-compound subpage can be made to fail
@@ -878,11 +879,13 @@ struct ttm_pool_alloc_iter {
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
@@ -891,6 +894,18 @@ static struct page *ttm_pool_iter_acquire_page(struct ttm_pool_alloc_iter *it)
 	struct ttm_pool_type *pt;
 	struct page *p;
 
+	/*
+	 * Fault injection: pretend allocation at (or above) the device's
+	 * beneficial order failed, forcing a sub-optimal backing. Exercises the
+	 * beneficial_order_failed tracking and the driver defrag path without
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
@@ -919,6 +934,9 @@ static struct page *ttm_pool_iter_acquire_page(struct ttm_pool_alloc_iter *it)
  */
 static int ttm_pool_iter_lower_order(struct ttm_pool_alloc_iter *it)
 {
+	bool at_beneficial = it->beneficial_order &&
+			     it->order == it->beneficial_order;
+
 	if (!it->order)
 		return -ENOMEM;
 
@@ -928,10 +946,13 @@ static int ttm_pool_iter_lower_order(struct ttm_pool_alloc_iter *it)
 	 * pages. Record it so the driver can later try to defragment the object
 	 * back to beneficial order.
 	 */
-	if (it->beneficial_order && it->order == it->beneficial_order)
+	if (it->fail_beneficial || at_beneficial)
 		it->tt->page_flags |= TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED;
 
-	it->order--;
+	if (it->fail_beneficial)
+		it->order = it->beneficial_order - 1;
+	else
+		it->order--;
 	it->page_caching = it->tt->caching;
 	it->allow_pools = true;
 
@@ -1680,6 +1701,9 @@ int ttm_pool_mgr_init(void)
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

