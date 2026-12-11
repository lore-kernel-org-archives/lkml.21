Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954259;
	b=JskinCf69eYxeq9KmzFsPTfpA4/o8s1beQ/cjNNl6VSocFUBVGsG7AiL6mvKXSPLHZG/
	 tu7Ihx3/hf60OnNeJ9xsTo7VOXytdtfl/2WBkDlAQjPCdYODqRvBUDRVuLtCzBdPCQFYH
	 Hd9bcufKF0AYmpARXM370/+LC5Agr3LCSeWOwNFIdCBMJSchK1uc1FCTtlA50jZ2jG4Qr
	 dSX/3WMVy97IwvKuqgv7oSVtCoxO4OjDqh1/Iu89tXaA0ZZllXCb6XSJVXgWUQAwzD4Pe
	 Nu2BszMMVLw0gyfn9hLgAACAGH8r55LDHpp+f+JAzmP1eJ9XhR2V0GbYLV9e8tAm4dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954259;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Rwxud2KGgKdmCIKN07l3i/Cck4zYqSrCRf/s3nEJ8hs=;
	b=myD0odwSOaVJ9SkmoAJLs3CWY0/lMH4gyIXts5mxBaavhfj4e1vLD21gHx09wobzBTzJ
	 EK1zsehbCRnrYXIIMxp35nucg7i+jRJO0lXmNk3Gy55wyrtakza3WBBeO5SIQxyJXCjpx
	 gDGNReV1kvmXjwCFN1k/47e9wkO5f8NzbHD3kJPv1UWGtic0peQCL/43cVpbF5J+wCjaq
	 +1xiWx3ITQvHwksewylTQvSLXua5ME2l0tfOW77jwoNB6UpgOJoqOv/HkBQb449Zi2JF4
	 igjW61anQkUx4ZKgfgxswdM36/5W2y/jsehgeXWYSvb+onfN+ENqvtWhqMdZr8OPt2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mIJ+4Grb;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C930606A33F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C930606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mIJ+4Grb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796954259; x=1828490259;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Rwxud2KGgKdmCIKN07l3i/Cck4zYqSrCRf/s3nEJ8hs=;
  b=mIJ+4Grbt6YqOas26+CueQXyWsxDURLb/kRghcYwYmoZ4O7AOoSNxu+h
   AXC2ut4+rhK2U4ZiCmLpeXWpvyn9LJQnivs9004S+pyDlWo6BIjPEO/xl
   PpWxsfyxE8NtCMB0jzlqFGG6kdp8ULmeqlkwq/8KWyXcsZZ2v8TD/il7i
   pWpmsfoV9TE5BYmE6t7QqdZWWt4yTpLEWauicuJfLLtCWRyQo15ivZe/Y
   /w1CmhF37KrXdC4KVv/J2471DZ+kP6CN0zlQti8XRLbVf4d74KGneCjyw
   dBdxhY4tWZoVRUs8SQ9cm865v5xm0itNyNrynxSxbBi28OSIpvtnAVbPT
   w==;
X-CSE-ConnectionGUID: qd5lED7RToWxQAuUGd8D7Q==
X-CSE-MsgGUID: 1FsTzQlDSL2gowP0DusjDA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5958185"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5958185"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 17:57:36 -0800
X-CSE-ConnectionGUID: +rIMAUAaQhazIWmpNwVGPQ==
X-CSE-MsgGUID: L0XTdHB2QWWH3FTQ7Z0Q1A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="7228831"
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
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Subject: [PATCH v7 13/30] drm/xe: Implement the ttm_device_funcs.defrag callback
Date: Thu, 10 Dec 2026 17:57:11 -0800
Message-Id: <20261211015728.724000-14-matthew.brost@intel.com>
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

Implement &ttm_device_funcs.defrag so ttm_bo_defrag() can re-back Xe BOs
with beneficial-order pages.

TTM hands the callback the BO already pointing at the new tt, which shares
every chunk it did not replace with the old, still populated tt. DMA map
the new tt, invalidate the BO's VMAs so they rebind to it, and relocate
the contents on the GPU via xe_migrate_copy_defrag(), reading the old
pages through the old tt's sg table. The copy fence is added to the BO's
kernel fences, behind which TTM releases the old tt, so the callback need
not block.

Only BOs with system placement are defragged, so the tt never carries
DGFX FlatCCS backup pages the copy would drop. On a wedged device fail
rather than commit uncopied backing.

v7:
 - New patch (Natalie)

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
 drivers/gpu/drm/xe/xe_bo.c | 87 ++++++++++++++++++++++++++++++++++++--
 1 file changed, 84 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index 382f4664287c..580d2a47c0b2 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -1537,9 +1537,8 @@ static int xe_bo_move(struct ttm_buffer_object *ttm_bo, bool evict,
 		bo->lru_stamp = jiffies;
 
 	/*
-	 * On failure TTM restores the BO's previous backing (for a defrag move
-	 * only after we return, while bo->ttm is still the new tt), so leave
-	 * the defrag list membership untouched.
+	 * On failure TTM restores the BO's previous backing, so leave the
+	 * defrag list membership untouched.
 	 */
 	if (!ret)
 		xe_bo_defrag_update(bo);
@@ -1547,6 +1546,87 @@ static int xe_bo_move(struct ttm_buffer_object *ttm_bo, bool evict,
 	return ret;
 }
 
+/*
+ * xe_bo_defrag() - &ttm_device_funcs.defrag callback
+ * @ttm_bo: The buffer object, now backed by the new tt.
+ * @old_tt: The previous, still populated tt.
+ * @ctx: The operation context.
+ *
+ * Relocate the contents of the chunks ttm_bo_defrag() replaced from @old_tt
+ * into @ttm_bo's new tt entirely on the GPU and switch the device mappings
+ * over: the new tt is DMA mapped, VMAs are invalidated so they rebind to it,
+ * and the copy fence is added to the BO's kernel fences, behind which TTM
+ * releases @old_tt.
+ *
+ * Return: 0 on success, negative error code on failure, in which case nothing
+ * references or writes the new tt.
+ */
+static int xe_bo_defrag(struct ttm_buffer_object *ttm_bo,
+			struct ttm_tt *old_tt,
+			struct ttm_operation_ctx *ctx)
+{
+	struct xe_device *xe = ttm_to_xe_device(ttm_bo->bdev);
+	struct xe_bo *bo = ttm_to_xe_bo(ttm_bo);
+	struct xe_ttm_tt *old_xe_tt = container_of(old_tt, struct xe_ttm_tt, ttm);
+	struct ttm_resource *res = ttm_bo->resource;
+	bool need_ccs = !IS_DGFX(xe) && xe_bo_needs_ccs_pages(bo);
+	struct xe_migrate *migrate;
+	struct dma_fence *fence;
+	int ret;
+
+	xe_bo_assert_held(bo);
+
+	/*
+	 * Only BOs with system placement are defragged (see
+	 * xe_bo_needs_defrag()), so the tt never carries DGFX FlatCCS backup
+	 * pages the copy would drop.
+	 */
+	xe_assert(xe, bo->flags & XE_BO_FLAG_SYSTEM);
+	xe_assert(xe, res->mem_type == XE_PL_TT);
+
+	if (!xe_bo_defrag_supported(xe))
+		return -EOPNOTSUPP;
+
+	/* Wedged queues skip submission, don't commit uncopied backing. */
+	if (xe_wedged(xe))
+		return -ENODEV;
+
+	ret = dma_resv_reserve_fences(ttm_bo->base.resv, 1);
+	if (ret)
+		return ret;
+
+	/* TTM unmaps the new tt when it unpopulates it on failure. */
+	ret = xe_tt_map_sg(xe, ttm_bo->ttm);
+	if (ret)
+		return ret;
+
+	ret = xe_bo_move_notify(bo, ctx);
+	if (ret)
+		return ret;
+
+	migrate = bo->tile ? bo->tile->migrate : xe->tiles[0].migrate;
+	xe_assert(xe, migrate);
+
+	trace_xe_bo_move(bo, XE_PL_TT, XE_PL_TT, false);
+	if (xe_rpm_reclaim_safe(xe))
+		xe_pm_runtime_get(xe);
+	else
+		xe_pm_runtime_get_noresume(xe);
+
+	fence = xe_migrate_copy_defrag(migrate, bo, res, res, old_xe_tt->sg,
+				       need_ccs);
+	xe_pm_runtime_put(xe);
+	if (IS_ERR(fence))
+		return PTR_ERR(fence);
+
+	dma_resv_add_fence(ttm_bo->base.resv, fence, DMA_RESV_USAGE_KERNEL);
+	dma_fence_put(fence);
+
+	xe_bo_defrag_update(bo);
+
+	return 0;
+}
+
 /**
  * xe_bo_bump_lru_locked() - Bump a BO on the LRU and stamp its last use
  * @bo: The buffer object, reserved by the caller.
@@ -2267,6 +2347,7 @@ const struct ttm_device_funcs xe_ttm_funcs = {
 	.ttm_tt_destroy = xe_ttm_tt_destroy,
 	.evict_flags = xe_evict_flags,
 	.move = xe_bo_move,
+	.defrag = xe_bo_defrag,
 	.io_mem_reserve = xe_ttm_io_mem_reserve,
 	.io_mem_pfn = xe_ttm_io_mem_pfn,
 	.access_memory = xe_ttm_access_memory,
-- 
2.34.1

