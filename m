Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574990;
	b=2qUrBosKNVhjlDdixB92lERYsbCRqXuER39Trim7S5cme7/k5W3U7m7QhtvGCs32ReOD
	 kCey6NmZPLZB2a34bghCBh2wltLuuqZnYxHDLmFy0FHqJnnU6S3Vyyjd5vUmPEy+wjL9h
	 OO+ObUw4DP6doN1YjKTm98nfGxixwAlBZPz4e/fvt/GTJ2F/dhc041KZm6BLE3QzqJ+s9
	 lcTb1vvJ4g5aUiTCvSZOzSVvNZa+411gVopo5E3xHXQI/4EZPEtzcBGIKaGnjQPgv5Teg
	 f2FxB0Oc5ty1jzWWUyh+ndtL9tXy4OENHfAytOxut9Q8ifHkC2dC8fBIbaTULHpK3qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574990;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ON81qc/fo6mujLsjqCY3S1MR68MaGQOBL3d4fEIq5MM=;
	b=3fVd9ghmLlDPnyahZcbgphRetOHkeZSFmPCSqDaM3AFSCZ5dpmvIYZuWb2h1IWaTpR6B
	 Awd56hr3THZqpiEN/8MCuFOHCdGnHO/l0yqfl1E1PGlZz0WIHTixYBvpdps51VcB1ws5v
	 cEDQn9UT8I6D1RQs2RHh37TJaDXlWxWzOSXTrrOmQrAckJvrQwm58dyBIhNhNbnslEkpO
	 wXpx6nKL5NZ8z66GYiY79ETEU65yLsTlHENGmsAk4Y8J9vRgCbSejO0NGk5OJkrEqav0V
	 eIrKQ+xHu2UbvyDOG0vr2XzREzxGwY9WRO+eYGO6hUAIs8lVc0ChKQ81yzhqcmOUmcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=De5MZIVM;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4424606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4424606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=De5MZIVM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797574991; x=1829110991;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=ON81qc/fo6mujLsjqCY3S1MR68MaGQOBL3d4fEIq5MM=;
  b=De5MZIVMGOSargL9fgRQXsfJ3NntCeoMKsfbE9DzFZQiAb74Xz0zbdzD
   oHniWatDczmOhuOX7RR70c0p9gZsa9hMp8Jm3XtEbeYRe9TvQB2lVc264
   34PQsevi7PMIZE28w8vRDVlaJ2b6RsQ4pfQsDfauZBrrpju7UmowBdmVA
   EJMMXL/8w8ayUmXL0WMvilfZV3X8t0IHpwa2yl/8DCB47bvYPsbQBKTQ6
   oCzsdB1r4qAHh+nur8JWp+Wo617/5MXsC+82YMTDikqNEp97XxA3LHJW3
   8+zB+4XVMVlE8UKv+bedi0TdjNoMdga+cGr+dgKbIx1Lc63NPdDldPvxd
   A==;
X-CSE-ConnectionGUID: wDc8O9avQ9+oYR3VBor/Hw==
X-CSE-MsgGUID: BPdgZC2MTIC6p19sfA0zHA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6629355"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6629355"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 22:23:10 -0800
X-CSE-ConnectionGUID: zQZrPCieTJmkM8T8DaORlw==
X-CSE-MsgGUID: kWRsMPrlTbWYMqMPSDR4Mg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18066728"
Received: from emr-371.sh.intel.com ([10.112.106.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 22:23:06 -0800
From: Baoli Zhang <baoli.zhang@linux.intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	matthew.brost@intel.com,
	thomas.hellstrom@linux.intel.com,
	matthew.auld@intel.com,
	rodrigo.vivi@intel.com,
	himal.prasad.ghimiray@intel.com,
	honghuan@amd.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	baoli.zhang@linux.intel.com
Subject: [PATCH v2 4/5] drm/xe: Fix notifier_lock assert when unbinding a never bound userptr
Date: Fri, 18 Dec 2026 14:22:42 +0800
Message-ID: <20261218062243.106482-5-baoli.zhang@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218062243.106482-1-baoli.zhang@linux.intel.com>
References: <20261218062243.106482-1-baoli.zhang@linux.intel.com>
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

Syzkaller hit a lockdep assertion on a kernel with CONFIG_PROVE_LOCKING:

  WARNING: drivers/gpu/drm/xe/xe_pt.c:2570 at unbind_op_commit+0x5bc/0x6d0 drivers/gpu/drm/xe/xe_pt.c:2570 [xe], CPU#8: syz.3.6/2788
  ...
   op_commit+0x796/0xa30 drivers/gpu/drm/xe/xe_pt.c:2630 [xe]
   xe_pt_update_ops_run+0xfcf/0x1de0 drivers/gpu/drm/xe/xe_pt.c:2841 [xe]
   ...
   xe_vm_bind_ioctl+0x1e81/0x2440 drivers/gpu/drm/xe/xe_vm.c:4105 [xe]

unbind_op_prepare() skips a VMA that isn't bound on the tile, so for a
userptr it doesn't set needs_svm_lock, and the svm notifier_lock may not
be taken. But op_commit() calls unbind_op_commit() for the VMA anyway.
tile_present is already zero there, so it goes on to remove the userptr
from the invalidated list and asserts that the notifier_lock is held.
This can happen, for example, when a userptr in a fault mode VM is
bound without DRM_XE_VM_BIND_FLAG_IMMEDIATE and then unbound, before the
GPU faults it in, in the same bind ioctl as an operation that does
update the page tables.

Fix this by touching the userptr state only if the VMA was bound on one
of the tiles being unbound, which is when unbind_op_prepare() asked for
the lock. A userptr is only put on the invalidated list in non-fault
mode, where it is always bound, and xe_userptr_destroy() removes it from
that list anyway.

Fixes: e8babb280b5e ("drm/xe: Convert multiple bind ops into single job")
Signed-off-by: Baoli Zhang <baoli.zhang@linux.intel.com>
Reviewed-by: Matthew Brost <matthew.brost@intel.com>
---
 drivers/gpu/drm/xe/xe_pt.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_pt.c b/drivers/gpu/drm/xe/xe_pt.c
index 0e0bf428df0f7..b35c4901d77e0 100644
--- a/drivers/gpu/drm/xe/xe_pt.c
+++ b/drivers/gpu/drm/xe/xe_pt.c
@@ -2625,6 +2625,8 @@ static void unbind_op_commit(struct xe_vm *vm, struct xe_vma *vma,
 			     struct dma_fence **fences, int fence_count,
 			     enum dma_resv_usage usage, u8 tile_mask)
 {
+	bool was_present = vma->tile_present & tile_mask;
+
 	xe_assert(vm->xe, !xe_vma_is_cpu_addr_mirror(vma));
 
 	vma_add_fences(vma, fences, fence_count, usage);
@@ -2632,7 +2634,13 @@ static void unbind_op_commit(struct xe_vm *vm, struct xe_vma *vma,
 	vma->tile_present &= ~tile_mask;
 	if (!vma->tile_present) {
 		list_del_init(&vma->combined_links.rebind);
-		if (xe_vma_is_userptr(vma)) {
+		/*
+		 * If the VMA wasn't bound on any of these tiles,
+		 * unbind_op_prepare() skipped it and the svm notifier_lock may
+		 * not be held. A userptr that isn't bound has nothing to
+		 * remove here.
+		 */
+		if (was_present && xe_vma_is_userptr(vma)) {
 			xe_svm_assert_held_read_or_inject_write(vm);
 
 			spin_lock(&vm->userptr.invalidated_lock);
-- 
2.43.0

