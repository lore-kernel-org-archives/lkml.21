Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971857;
	b=PrvZ8/us8vD3Z3Yr/3P/Zv3NbVRrfLuE3SgzvtxVY27YUCSal9ViNqLGQvGzGz8kNWrE
	 fKrSzYuievIQ6K8dPyO+OlanaRZJ/oQyKRCcr1CUiUgyMeLyKPxtz2Nx2NKl5PMUFo+t+
	 XJtfSrPqsxWKyCELd98jvzqMdIUGbHk2c2QUzvAbty3IOMNViMeK8OWt+bFcXF4CaOc0k
	 GUXUae+8PVpjcHKruLDOMAy+wy0Z9Wrn50zt4niJSqfr+2MQsrvHiXwsYfpy1kDrfVU8j
	 n6sQ81NySmjFV1BiDywDUq9nt6zyf8Z7g6OHaTRhLwIYrfNUlRhFUWm6/tL2IDVwyBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971857;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=vnuNGR9fBmYSmi4+MhVEf1Wtyu2wD2IyY2WZYUwMKFA=;
	b=tJBorVph2na+ukPmWWUTLl2aaNT0VumxMSDRlPuETl7lKSSoZ/zHrVdiVo7umHpqH5oS
	 jdcXpoBnNYEUHO9fll6f6VdpuOuQi6W6FJ+gzG65fTJ+pQU8noNmChPpS1sv5BNy5i1Qk
	 94PFMoTPi36XYkkEHUMrUcvo07AiS5lq2hg58Y6prwTEkgEtSMM8BzivXhfQ7fXGTJS4n
	 O1qahXysvI1d0XYTui4G20PqxxIA1EDTZKNH7EQAPvNzjg7zZue+KKS7TeN3uhoWOtl0S
	 UGNCyW1othOIs8qO88ZEDkMhd5nCntFjis4SEHtY9ZghRn10hk3gtdRLvc6OMn2Y1Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mgubcdTc;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC965606A680
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:50:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC965606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mgubcdTc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796971857; x=1828507857;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=vnuNGR9fBmYSmi4+MhVEf1Wtyu2wD2IyY2WZYUwMKFA=;
  b=mgubcdTcVgCLKgforO3Io0jAjyUAPLXvugl1oKyERa/9PKOQy14nwSfU
   JMCUnbfyKJAxsBBbmvWteJRsGtpyrVKyZDpFIDZEfVJ9xiQ4BAWtUETDV
   ndYJO0P8WbDUCkKK+Yodws65V8DgRONP8bHi1UFElf4iFPAgpaGZMIpt7
   Quf3C4AZDBEzUJ9LU2lbntr4HYylPZ03SG2kI6coc+TgrMcAvcHFJE6KA
   /VbXIEEO/gtpRID4SydxOikD7ua3LMFSKseu7jeEQHptEm+brM9dQvG6H
   iCBF5SrHsvWBO4g13QHNOCmlMMCqm+OZjcfYoBs1JRwyVLB53cxcu8KwG
   A==;
X-CSE-ConnectionGUID: Sdk3mQBtSAiMKZoF411s2w==
X-CSE-MsgGUID: SdOYTU9HS02RrYYl+trk1A==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5912792"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5912792"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 22:50:53 -0800
X-CSE-ConnectionGUID: 9Eq2Qg3ARoGkPZIUl7L4ug==
X-CSE-MsgGUID: CM/CtDb3RnyRpvS0M9Vu8Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="16347252"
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
Subject: [PATCH v8 16/29] drm/xe: Add defrag GT stats
Date: Thu, 10 Dec 2026 22:50:29 -0800
Message-Id: <20261211065042.961733-17-matthew.brost@intel.com>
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

Add observability for the page defragmentation worker.

Introduce five primary-GT statistics counters: defrag_added_count (BOs
queued onto the defrag list after being backed at a sub-optimal page
order), defrag_success_count (BOs fully re-backed at the beneficial
order), defrag_partial_success_count (BOs only partially re-backed at
the beneficial order), defrag_failed_count (attempts that failed and
left the BO on its original backing) and defrag_mb_moved (MiB of backing
re-allocated by defrag moves). The ineligible/already-removed fast path
is intentionally not counted as either success or failure.

v5:
 - Mention counter only valid on root GT in kernel doc (Niranjana)
v8:
 - Fix the number of counters in the commit message (Sashiko)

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
 drivers/gpu/drm/xe/xe_bo.c             | 19 +++++++++++++++++++
 drivers/gpu/drm/xe/xe_gt_stats.c       |  5 +++++
 drivers/gpu/drm/xe/xe_gt_stats_types.h | 21 +++++++++++++++++++++
 3 files changed, 45 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index eb20dc7837d5..9b21ca2b0801 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -29,6 +29,7 @@
 #include "xe_dma_buf.h"
 #include "xe_drm_client.h"
 #include "xe_ggtt.h"
+#include "xe_gt_stats.h"
 #include "xe_map.h"
 #include "xe_migrate.h"
 #include "xe_mmio_gem.h"
@@ -1453,6 +1454,8 @@ static void xe_bo_defrag_add(struct xe_bo *bo)
 		bool kick = list_empty(&xe->mem.defrag.list);
 
 		list_add_tail(&bo->defrag_link, &xe->mem.defrag.list);
+		xe_gt_stats_incr(xe_root_mmio_gt(xe),
+				 XE_GT_STATS_ID_DEFRAG_ADDED_COUNT, 1);
 		if (kick)
 			xe_bo_defrag_kick_locked(xe);
 	}
@@ -1584,6 +1587,19 @@ static int xe_bo_defrag_one(struct xe_device *xe, struct xe_bo *bo,
 
 	xe_dbg(xe, "Defrag attempt on BO size=%zu: ret=%d consumed=%llu\n",
 	       xe_bo_size(bo), ret, *consumed);
+
+	if (*needs_more)
+		xe_gt_stats_incr(xe_root_mmio_gt(xe),
+				 XE_GT_STATS_ID_DEFRAG_PARTIAL_SUCCESS_COUNT,
+				 1);
+	else if (!ret)
+		xe_gt_stats_incr(xe_root_mmio_gt(xe),
+				 XE_GT_STATS_ID_DEFRAG_SUCCESS_COUNT, 1);
+
+	if (!ret)
+		xe_gt_stats_incr(xe_root_mmio_gt(xe),
+				 XE_GT_STATS_ID_DEFRAG_MB_MOVED,
+				 *consumed >> 20);
 	xe_bo_unlock(bo);
 	goto out;
 
@@ -1591,6 +1607,9 @@ static int xe_bo_defrag_one(struct xe_device *xe, struct xe_bo *bo,
 	xe_bo_defrag_remove(bo);
 	xe_bo_unlock(bo);
 out:
+	if (ret)
+		xe_gt_stats_incr(xe_root_mmio_gt(xe),
+				 XE_GT_STATS_ID_DEFRAG_FAILED_COUNT, 1);
 	ttm_pool_prealloc_fini(pool, &pp);
 	return ret;
 }
diff --git a/drivers/gpu/drm/xe/xe_gt_stats.c b/drivers/gpu/drm/xe/xe_gt_stats.c
index 2a40924660ee..5ab0a9fa09dc 100644
--- a/drivers/gpu/drm/xe/xe_gt_stats.c
+++ b/drivers/gpu/drm/xe/xe_gt_stats.c
@@ -161,6 +161,11 @@ static const char *const stat_description[__XE_GT_STATS_NUM_IDS] = {
 	DEF_STAT_STR(PRL_2M_ENTRY_COUNT, "prl_2m_entry_count"),
 	DEF_STAT_STR(PRL_ISSUED_COUNT, "prl_issued_count"),
 	DEF_STAT_STR(PRL_ABORTED_COUNT, "prl_aborted_count"),
+	DEF_STAT_STR(DEFRAG_ADDED_COUNT, "defrag_added_count"),
+	DEF_STAT_STR(DEFRAG_SUCCESS_COUNT, "defrag_success_count"),
+	DEF_STAT_STR(DEFRAG_PARTIAL_SUCCESS_COUNT, "defrag_partial_success_count"),
+	DEF_STAT_STR(DEFRAG_FAILED_COUNT, "defrag_failed_count"),
+	DEF_STAT_STR(DEFRAG_MB_MOVED, "defrag_mb_moved"),
 };
 
 /**
diff --git a/drivers/gpu/drm/xe/xe_gt_stats_types.h b/drivers/gpu/drm/xe/xe_gt_stats_types.h
index 24abeb9f2137..41b32c502c3f 100644
--- a/drivers/gpu/drm/xe/xe_gt_stats_types.h
+++ b/drivers/gpu/drm/xe/xe_gt_stats_types.h
@@ -137,6 +137,22 @@
  * @XE_GT_STATS_ID_PRL_ABORTED_COUNT: Times the page reclaim process was
  *   aborted.
  *
+ * @XE_GT_STATS_ID_DEFRAG_ADDED_COUNT: Times a buffer object was added to the
+ *   page defragmentation list after being backed at a sub-optimal page order.
+ *   Only valid on root GT.
+ * @XE_GT_STATS_ID_DEFRAG_SUCCESS_COUNT: Times the defrag worker successfully
+ *   re-backed a buffer object at the beneficial page order. Only valid on root
+ *   GT.
+ * @XE_GT_STATS_ID_DEFRAG_PARTIAL_SUCCESS_COUNT: Times the defrag worker
+ *   partially re-backed a buffer object at the beneficial page order. Only
+ *   valid on root GT.
+ * @XE_GT_STATS_ID_DEFRAG_FAILED_COUNT: Times the defrag worker failed to
+ *   re-back a buffer object at the beneficial page order. Only valid on root
+ *   GT.
+ * @XE_GT_STATS_ID_DEFRAG_MB_MOVED: Data (MiB) actually (re)allocated while
+ *   re-backing buffer objects at the beneficial page order. Chunks borrowed
+ *   from the old backing for free are not counted. Only valid on root GT.
+ *
  * @__XE_GT_STATS_NUM_IDS: Number of valid IDs; not a real counter.
  *
  * See Documentation/gpu/xe/xe_gt_stats.rst.
@@ -203,6 +219,11 @@ enum xe_gt_stats_id {
 	XE_GT_STATS_ID_PRL_2M_ENTRY_COUNT,
 	XE_GT_STATS_ID_PRL_ISSUED_COUNT,
 	XE_GT_STATS_ID_PRL_ABORTED_COUNT,
+	XE_GT_STATS_ID_DEFRAG_ADDED_COUNT,
+	XE_GT_STATS_ID_DEFRAG_SUCCESS_COUNT,
+	XE_GT_STATS_ID_DEFRAG_PARTIAL_SUCCESS_COUNT,
+	XE_GT_STATS_ID_DEFRAG_FAILED_COUNT,
+	XE_GT_STATS_ID_DEFRAG_MB_MOVED,
 	/* must be the last entry */
 	__XE_GT_STATS_NUM_IDS,
 };
-- 
2.34.1

