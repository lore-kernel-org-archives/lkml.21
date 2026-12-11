Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959556;
	b=nPPJjhFGl1oeuhQ9QZSjWJORZhHXxwj3R6UXw2h5K0pu+NVUJCDz4Ih1+fxGbwfgVg7D
	 hx+vaGL6MQshI51Jl8k1VrHXx/mNJ4w6sKmkXoc+EMrULzvAv7S3E5h8eeVl8bcE8MrNh
	 Yn7U5fVhLwa2+wCg80PENCsanaq/+L5wUZKMOibnciVS9pRiacxnF0rn0wLZGAQLzDFwW
	 PFWKGKhaw0Pk3cVuIMEa4PYl55eEj2FMKnJi2sCaSOrvcJcGotx1bvqlCAKiAi55OtYNZ
	 RV2ETRbhew5CU2JZUMmQqJ271EscLjCaLIyVsFWQyFvXWq+DF5fGwdAsRypY1iVAz9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959556;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Cy0r87qqHzXm/jmTbFIkPuSWsqH3y63aCsgIpTs8cY0=;
	b=HNPQWMf2w3VkyEBIsk6qcolTy4LWyBkPqWvtaajDX7TFm5gyPCjOfUpt8HkP5KYx+PC+
	 CnEl0Q6RfqIVGiUONBy2zffKv5v7kFhXJOM+zo6jAzZVZrVGv/m+dj4MrDlBfFEH5etzO
	 Vl0yCcvXTDpreo0UI8/pYMziM0kQMT9n+7bqa5sxc8jJ+PaYJW94fWrmOXorD+idqSj2f
	 YOu+EFtsXvM0bMRiDh9ZS3t/0PMqApQfv40zpFhsGUOzxOMD5xBjU/6DSAuqYG2sTrsV+
	 EubfaUzk7dYKMJgeUDycW1nEax7UaJOAp/krtjNdB4nyGmUQPG5trcxmWqpKIUOHmtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mKlxXGDB;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D78E4606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:25:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D78E4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mKlxXGDB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796959556; x=1828495556;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=KpAWwFIU3D9t2yNRZZdIgNGV6hyMnXGy2QhuhlkefPk=;
  b=mKlxXGDBaA3a1yLjiHkxlY9HQ0hh2pYQuOY2T6DieOXCjIF8WVR5u/uw
   t3lg3ELapL9DIAkCFCqnOHl6ZmzVIOuJF08LoCqwBIS0NxVfsarp8PyH4
   j65O+fAUQ9zC9EKAhb95LnuYECg/UzRgbo7oM83BSORurT+2In3t1Dq7X
   WgCSYNj0lrrwNp6j2WjklXv8+PxEnJZGuU6BgRF4iG2/Z6X8aH7wK/teU
   G1KihM1lqphms0ZXVssGb6GEH3wCAbfyV+JRq1QVczHbDLdceeVpq/11I
   39BxY255YnKTVWZSFeu6tQ9B8pq04EPkrOkgDKwsU3OcCYtcYJp1VKswI
   A==;
X-CSE-ConnectionGUID: g5aR2UpqQci3wtlhL9Aoww==
X-CSE-MsgGUID: okQZHCRpSe+um0xZ1rxNKA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="415162"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="415162"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 19:25:56 -0800
X-CSE-ConnectionGUID: s0Qdr/r5SrOt9XBSPjQ95Q==
X-CSE-MsgGUID: TwYQjU0BQT+6Ibsw4dnyGw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15912983"
Received: from emr-371.sh.intel.com ([10.112.106.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 19:25:52 -0800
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
	Baoli Zhang <baoli.zhang@linux.intel.com>
Subject: [PATCH 2/4] drm/xe/sync: Do not WARN when a user fence address is not writable
Date: Fri, 11 Dec 2026 11:25:34 +0800
Message-ID: <20261211032536.115470-3-baoli.zhang@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211032536.115470-1-baoli.zhang@linux.intel.com>
References: <20261211032536.115470-1-baoli.zhang@linux.intel.com>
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

