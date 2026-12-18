Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574980;
	b=c9y80ut8D32lqD1gP9yCnGodKGRkibR4UIi/mcSV1qqLlxBR+AjP4WClkJexK+p4kpMV
	 igyO1YzzJaZo+e5AuGXNQrlBhDC3YluPeAmMP+lYtW5OptQZ3sjCSOZ/fmXPSH55huiCD
	 uX1aIsn2tZg3SjeRrtjU+xkT2ehJFa//dRP3fJ1f4oDwFCos5q3xqenB2sEXRO4gCg6e7
	 mekjBuPWLK6u9XfEss7/uTmiT9q0uIBzk3CLZhy38tYC30ut0yfhtR6X8BG763tZldsvX
	 rSnpz8KbkLYu4Pj0K8zfP//HZ0QFk7PRCkEEB0kVQGQ5oC6/7ac4ZsVpoamYDp81FRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574980;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UgbQXdl6GoHI4UEZ4Q8DqwKypVEZ7J7l/IVuT1dxDQg=;
	b=cP6w+VjQQ8tp1kVCoL8frvDV3Lw87c2ONr825vQ2JcsoE3859wkiNED1o472woKvYRHl
	 XwhkidqIzL5f7IvluNyGiY2sTATJTfvs2vYh4gXiMhV+tZABy9ugYcHf0hInVJD1SlH4L
	 PWQGoVFX4e66xuAeMIlSt4bkPJ9Ce31SWphweijwc2aQtvXseB/u63xRXoFf0omsGraWH
	 vZpOA8ThVz2UOIBJ8uk4AIdjXPs6GF7qTGByP2LJHYhjEXu0XJ6bxVfhl9b09UU0VCeuR
	 RcgCWQMcB7Ah1a7nsyh08iiV+44+HnNV9zUNUNN3wmge8+k5T17rxsoObVx3oIw2spw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L+WWcff2;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7716B606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7716B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L+WWcff2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797574981; x=1829110981;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=UgbQXdl6GoHI4UEZ4Q8DqwKypVEZ7J7l/IVuT1dxDQg=;
  b=L+WWcff2c5jCDb4WaBoYg0+flPXknLwBxwHWYsefWQcAVBCcqgmPaKB3
   xi+Nb/R3FLX7aiY+U6Dezai5lYL8p5t4LnjD0sK01QwfVNqNmfYtXBwvn
   k2hJ7GslfXlCH2bgIYDRW53NYc1lyKg83xncrhPbi8MIbxouSVu1GOrI3
   Jl+bo4LlfRi1cdWgZz6OpV10hoFdAFDWuwHmhwWDMq8OaCMGRDe2Hduta
   BXZn+CHsxbJft3ohN4Htk0DYMJdTV+Qm8uu64U8/TdhEhLBKM9SrMGa6A
   DudLB4/KlLWsh1eFxOkzyIzZbu6gU55yLgliCBHIGhz26fcoUfu2MakEf
   Q==;
X-CSE-ConnectionGUID: hy2CR7bdQLKZ3DQ63kB0OQ==
X-CSE-MsgGUID: 3fAJRKBHSruY36zK62DcDA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6629328"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6629328"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 22:23:01 -0800
X-CSE-ConnectionGUID: ogvJ87aiTlGYi/+pSzowBg==
X-CSE-MsgGUID: ha+S2NHpTcKmFhMcXVYBbw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18066638"
Received: from emr-371.sh.intel.com ([10.112.106.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 22:22:57 -0800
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
Subject: [PATCH v2 2/5] drm/xe/sync: Do not WARN when a user fence address is not writable
Date: Fri, 18 Dec 2026 14:22:40 +0800
Message-ID: <20261218062243.106482-3-baoli.zhang@linux.intel.com>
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

Syzkaller hit a warning in user_fence_worker():

  WARNING: drivers/gpu/drm/xe/xe_sync.c:84 at user_fence_worker+0x347/0x3f0 drivers/gpu/drm/xe/xe_sync.c:84 [xe], CPU#7: kworker/u56:1/14
  Workqueue: xe-ordered-wq user_fence_worker [xe]

A user fence carries an address in the memory of the process that
submitted it. When the fence signals, user_fence_worker() writes the
fence value there with copy_to_user(), and warns if that fails. But the
address is only checked with get_user() when the fence is created. It
may not be writable at all, or the process may unmap or write-protect it
before the fence signals. So any process that can open the render node
can trigger the warning, but WARN*() must not be used for conditions
that user space can trigger (see Documentation/process/coding-style.rst).

Fix this by printing a debug message instead, as is already done when
mmget_not_zero() fails.

Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Signed-off-by: Baoli Zhang <baoli.zhang@linux.intel.com>
Reviewed-by: Matthew Brost <matthew.brost@intel.com>
---
 drivers/gpu/drm/xe/xe_sync.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_sync.c b/drivers/gpu/drm/xe/xe_sync.c
index 48a38d64a42ac..211539e7cbbe0 100644
--- a/drivers/gpu/drm/xe/xe_sync.c
+++ b/drivers/gpu/drm/xe/xe_sync.c
@@ -83,7 +83,7 @@ static void user_fence_worker(struct work_struct *w)
 	if (mmget_not_zero(ufence->mm)) {
 		kthread_use_mm(ufence->mm);
 		if (copy_to_user(ufence->addr, &ufence->value, sizeof(ufence->value)))
-			XE_WARN_ON("Copy to user failed");
+			drm_dbg(&ufence->xe->drm, "copy_to_user() failed, ufence wasn't signaled\n");
 		kthread_unuse_mm(ufence->mm);
 		mmput(ufence->mm);
 	} else {
-- 
2.43.0

