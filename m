Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971857;
	b=VvtU8kTPYeT/WxI/Q/sZwhM/+qsXaM3Ssb8UR1q4hz79SAnTVQCRRb9FUQnrvJUVsWdM
	 ys79ECNyAUN92vF9lRc8aZNWjZiPapWyKB72smWPcfunzcJolhasyqh0WZDiDe7AQ6Tjq
	 2qO5YqcEIz4AoTRZ5oPQxyubvsRnOq59AM0YAcFszH2v5b5GlLYxJ6qAyjL75KAYeP4W3
	 /QIXqy6+svZjBoypluTFVTpdQc+rV1HxNAN/EfZ5g1Wbopvmzf4Hbqpj9GAPVoeZxOTmb
	 aKLyAwySKkymM9xS4FGFZyPkcD0tiC5UGKpFQ31LurUqoAb5E/qwluyJJp8iY38LGAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971857;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=waQM9G9i0s8sOZX5laf1UNDEWLH9WhfpOmVmthLTtck=;
	b=hTc6w+UYmonArZioa0YT3LyOf6TXEb8DAt+uxdvEC7QA3kNjqZyGOadkToUe4mwdqIc0
	 mKbGEtJ19A2OPo67pPngKbj6/iUmgJzqK3I0KIoQLnvQy+MBjJJtDTBZzHCBcNt2kH6EO
	 ZqdWq948OQfauykV7lFcAPo/Q3ixNjjKj5wtvlDfqLb4XpvMz8MDFQASRXytc8YNFxHAz
	 RsdoeZNhKEFTcum6tDsB+itrrdNAurBrWfWhgeb3h8egxMn2qRQ72/fkxpnjUg5Oe84iH
	 xYZL30yWcZzs0fIgV2C2RyN1eGQj9cp/dB7ETH24NCQtZttW/DnASe4ZIGWLE9tiSmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XtNNWBGJ;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41DBF606A690
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:50:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41DBF606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XtNNWBGJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796971857; x=1828507857;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=waQM9G9i0s8sOZX5laf1UNDEWLH9WhfpOmVmthLTtck=;
  b=XtNNWBGJDQHIZVOJl0nG1gitmM4/7tqIXB7Eg9g9IcMyq54oexO8s4x9
   g2YDaM1JzYY5mKYDUWvOJ6HvkxgjGBIXtAgvBs//cmi7BZt2HpK+fUC7l
   YFtOeBrVslTlDtVMh5VudDGoKFrdlNQoPQx+6GGj+bfht2B/4eBDnvdZl
   pQv8OFhnRen280ufYfqe4rvwd77wCg/puijIF+btAzR8XRiqj4HZ1X3vS
   +NQtu2dfdlTWzFYG9JnWm/7s3pcmzkjFR+jtOSnXg1LEtwqLj5oxVQMoy
   RqwmTtKul3jmewkekj8pbi/ST9Ey//BqeFQPM00CxDeHE10GmbfbipWn+
   g==;
X-CSE-ConnectionGUID: Bv/1Exr2SsCAbDloMZre1w==
X-CSE-MsgGUID: 32tgF0seSqK6vebk3udfAg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5912800"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5912800"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 22:50:53 -0800
X-CSE-ConnectionGUID: eT3HKmGWRVa+A5K74wmJ9w==
X-CSE-MsgGUID: WSwERCL3T/iYbKezSSkObw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="16347255"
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
Subject: [PATCH v8 17/29] drm/xe: Add Kconfig.profile options for BO defrag configuration
Date: Thu, 10 Dec 2026 22:50:30 -0800
Message-Id: <20261211065042.961733-18-matthew.brost@intel.com>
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

Add Kconfig.profile options to make XE_BO_DEFRAG_* defines configurable:
- DRM_XE_BO_DEFRAG_SIZE_LIMIT: Maximum number of bytes to defrag per
  work run
- DRM_XE_BO_DEFRAG_INTERVAL_MS: Default delay before defrag worker runs
- DRM_XE_BO_DEFRAG_INTERVAL_MAX_MS: Upper bound for defrag worker
  interval

Update xe_bo.c to use these Kconfig options as defaults via #ifdef
guards, maintaining backward compatibility with hardcoded values when
not configured.

Additionally, disable defrag completely when XE_BO_DEFRAG_SIZE_LIMIT is
set less than 2M by returning early from xe_bo_defrag_update() (and
xe_bo_defrag_remove()) so BOs are never added to the defrag list or the
worker kicked; xe_bo_defrag_add() and xe_bo_defrag_schedule() assert the
limit is at least 2M. A limit of 2M or more must be 2M aligned, which
is enforced with a BUILD_BUG_ON.

v4:
 - Drop DRM_XE_BO_DEFRAG_RECLAIM_BACKOFF_THRESHOLD
 - Add BUILD_BUG_ON for a bad Kconfig (Niranjana)
v8:
 - Fix size limit comment, any value below 2M disables defrag (Sashiko)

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
 drivers/gpu/drm/xe/Kconfig.profile | 31 ++++++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_bo.c         | 33 +++++++++++++++++++++++++++++-
 2 files changed, 63 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/Kconfig.profile b/drivers/gpu/drm/xe/Kconfig.profile
index dd3985e502b8..32bc358e6968 100644
--- a/drivers/gpu/drm/xe/Kconfig.profile
+++ b/drivers/gpu/drm/xe/Kconfig.profile
@@ -101,3 +101,34 @@ config DRM_XE_SHRINKER_MIN_AGE_MS
 	  set kept younger than this is never backed up and can cause OOM.
 	  Only set if that risk is preferred over thrashing a hot working
 	  set. 0 disables.
+
+config DRM_XE_BO_DEFRAG_SIZE_LIMIT
+	int "Maximum bytes to defrag per work run"
+	default 33554432
+	range 0 1073741824
+	help
+	  Maximum number of bytes the defrag worker will process in a single run
+	  before yielding and rescheduling itself. Set to less than large page
+	  size (2M) to disable defrag, otherwise it must be 2M aligned. A
+	  defrag move synchronously reallocates and re-copies a BO's backing
+	  store, which is not free. If a large
+	  number of BOs become eligible at once, processing them all in one
+	  worker run would hold things up for a long, unbounded stretch.
+	  Instead, cap the work done per run and requeue, spreading the defrag
+	  effort out over time.
+
+config DRM_XE_BO_DEFRAG_INTERVAL_MS
+	int "Default delay before defrag worker run (ms)"
+	default 25
+	range 1 1000
+	help
+	  Default delay before (re)running the defrag worker, in milliseconds.
+
+config DRM_XE_BO_DEFRAG_INTERVAL_MAX_MS
+	int "Upper bound for defrag worker interval (ms)"
+	default 15000
+	range 100 1000000
+	help
+	  Upper bound for the (exponentially backed off) defrag worker interval,
+	  in milliseconds, so repeated failures don't push the retry arbitrarily
+	  far out. 15000 ms = 15 seconds.
diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index 9b21ca2b0801..5a38298d00bc 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -62,17 +62,34 @@
  * Only pages a move truly reallocates are charged; pages harvested from the old
  * backing are free, so an object larger than the budget is upgraded in
  * budget-sized slices across runs.
+ *
+ * Set below 2M to disable defrag completely, otherwise must be 2M aligned.
  */
+#ifdef CONFIG_DRM_XE_BO_DEFRAG_SIZE_LIMIT
+#define XE_BO_DEFRAG_SIZE_LIMIT			CONFIG_DRM_XE_BO_DEFRAG_SIZE_LIMIT
+#else
 #define XE_BO_DEFRAG_SIZE_LIMIT			SZ_32M
+#endif
+
+/* Defrag is compiled in only with a size limit of at least 2M. */
+#define XE_BO_DEFRAG_ENABLED		(XE_BO_DEFRAG_SIZE_LIMIT >= SZ_2M)
 
 /* Default delay before (re)running the defrag worker, in milliseconds. */
+#ifdef CONFIG_DRM_XE_BO_DEFRAG_INTERVAL_MS
+#define XE_BO_DEFRAG_INTERVAL_MS		CONFIG_DRM_XE_BO_DEFRAG_INTERVAL_MS
+#else
 #define XE_BO_DEFRAG_INTERVAL_MS		25
+#endif
 
 /*
  * Upper bound for the (exponentially backed off) defrag worker interval, in
  * milliseconds, so repeated failures don't push the retry arbitrarily far out.
  */
+#ifdef CONFIG_DRM_XE_BO_DEFRAG_INTERVAL_MAX_MS
+#define XE_BO_DEFRAG_INTERVAL_MAX_MS		CONFIG_DRM_XE_BO_DEFRAG_INTERVAL_MAX_MS
+#else
 #define XE_BO_DEFRAG_INTERVAL_MAX_MS		15000	/* 15 seconds */
+#endif
 
 static void xe_bo_defrag_worker(struct work_struct *w);
 
@@ -1258,6 +1275,10 @@ static void xe_bo_defrag_fini(void *arg)
  */
 int xe_bo_defrag_init_early(struct xe_device *xe)
 {
+	BUILD_BUG_ON(XE_BO_DEFRAG_INTERVAL_MS > XE_BO_DEFRAG_INTERVAL_MAX_MS);
+	BUILD_BUG_ON(XE_BO_DEFRAG_ENABLED &&
+		     !IS_ALIGNED(XE_BO_DEFRAG_SIZE_LIMIT, SZ_2M));
+
 	spin_lock_init(&xe->mem.defrag.lock);
 	INIT_LIST_HEAD(&xe->mem.defrag.list);
 	xe->mem.defrag.interval_ms = XE_BO_DEFRAG_INTERVAL_MS;
@@ -1295,6 +1316,7 @@ static void xe_bo_defrag_schedule_locked(struct xe_device *xe, bool kick)
 	unsigned long delay;
 
 	lockdep_assert_held(&xe->mem.defrag.lock);
+	xe_assert(xe, XE_BO_DEFRAG_ENABLED);
 
 	if (xe->mem.defrag.suspended)
 		return;
@@ -1394,6 +1416,8 @@ void xe_bo_defrag_kick(struct xe_device *xe)
  * xe_bo_defrag_supported() - Whether background defragmentation is usable
  * @xe: xe device instance
  *
+ * Defragmentation is not supported if XE_BO_DEFRAG_SIZE_LIMIT is less than 2M.
+ *
  * Defragmentation forces TTM moves that reallocate a BO's backing. On a VF
  * platform that requires CCS save/restore this interacts badly with CCS
  * metadata migration (which is currently broken for VF migration), so disable
@@ -1404,7 +1428,7 @@ void xe_bo_defrag_kick(struct xe_device *xe)
  */
 static bool xe_bo_defrag_supported(struct xe_device *xe)
 {
-	return !IS_VF_CCS_NEEDED(xe);
+	return XE_BO_DEFRAG_ENABLED && !IS_VF_CCS_NEEDED(xe);
 }
 
 static bool xe_bo_needs_defrag(struct xe_bo *bo)
@@ -1440,6 +1464,7 @@ static void xe_bo_defrag_add(struct xe_bo *bo)
 
 	xe_bo_assert_held(bo);
 	xe_assert(xe, xe_bo_needs_defrag(bo));
+	xe_assert(xe, XE_BO_DEFRAG_ENABLED);
 
 	/*
 	 * Under the dma-resv lock only the dying-BO path in the worker can
@@ -1479,6 +1504,9 @@ static void xe_bo_defrag_remove(struct xe_bo *bo)
 {
 	xe_bo_assert_held(bo);
 
+	if (!xe_bo_defrag_supported(xe_bo_device(bo)))
+		return;
+
 	if (list_empty(&bo->defrag_link))
 		return;
 
@@ -1498,6 +1526,9 @@ static void xe_bo_defrag_update(struct xe_bo *bo)
 {
 	xe_bo_assert_held(bo);
 
+	if (!xe_bo_defrag_supported(xe_bo_device(bo)))
+		return;
+
 	if (xe_bo_needs_defrag(bo))
 		xe_bo_defrag_add(bo);
 	else
-- 
2.34.1

