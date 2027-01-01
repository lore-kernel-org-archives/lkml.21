Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798808481;
	b=FUPazqYvxumrxv2uSVYR0VJwnHzpl1gJ51zypzKFT5kSG2XrUSky95t/ygnE3QDeJpkU
	 eBlc7IzQ+BcWBlpQUBpKbPvcrm7ynIUHIk0OqcXkQcURUu14zBM1kPhwlt63hceFtc0zj
	 cmHJztcutLQbo4Um1zoAvbqvOPPluhCjo3ru7xgXCdbFd6sZC+U/KgMUiRIwNdKOCqagu
	 g/59y5Gsu9CpC7AZqqEt7EVRHPOChMjckzY/BbAro69Dz3uglLpzXZTodCxsuZgTy0iyO
	 1h6j3wfWrh0iL9Y3J2qijMy6G7H9ohtAt/67tYlgnRC8ie73chic0AHcqu3ca+2fssA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798808481;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=7kpncvRw9IRiZXaqDKHM6ewOl4pGiC0KCd8Kt91Nr7s=;
	b=kiF991Bbpin7+HcWBGGFnlue+6gPr37IRSEtxj8W+LgGv5gSW2Nai1dCeVzBP7OUw+ey
	 2NBACszetLU6d5s9LmytYRk+vKrSZs3QI6G1xpuS2hQ7PvRIoixv8P0B7TCfVn6Y3MbEx
	 sJgx1nakBFEqRP93QI2w0t30IqvtRFkSS1E3F66rMvvfSKdMpb77fJ6/zYOZG9rzXi7io
	 yrS3TJtRsMs9OmwOaIDOtNShlDDbJcxE/neSYk7qFbXih2WOYSoFd1L9j1G6TuEYFXtA1
	 r9QG/PkvtnjBSsvjNHFJKnlsl95rRE24N+lrAxJILydypl2F5Q7zgTIXvZDavNW1eYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cuc.edu.cn;
	spf=pass smtp.mailfrom=cuc.edu.cn;
	dkim=pass header.d=cuc.edu.cn header.i=@cuc.edu.cn header.a=rsa-sha256 header.s=default header.b=I50WYP5K;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C005606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 13:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C005606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cuc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cuc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cuc.edu.cn header.i=@cuc.edu.cn header.a=rsa-sha256 header.s=default header.b=I50WYP5K
Received: from zyh-syzfuzzing.b903.lab (unknown [36.112.162.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72f39d8e5;
	Fri, 1 Jan 2027 21:01:17 +0800 (GMT+08:00)
From: Yihuai Zhang <ptilopsis@cuc.edu.cn>
To: Alexander Aring <aahringo@redhat.com>,
	David Teigland <teigland@redhat.com>
Cc: gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yihuai Zhang <ptilopsis@cuc.edu.cn>
Subject: [PATCH] dlm: drop WARN_ON_ONCE on callback allocation failure in dlm_get_cb
Date: Fri,  1 Jan 2027 13:01:16 +0000
Message-Id: <20270101130116.904206-1-ptilopsis@cuc.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa2d1571e0603a2kunm1db9b8fbaf168
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSxoeVhlCGBlPGB9CTUgdTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlITVVKSklVSk1JVUlJTllXWRYaDxIVHRRZQVlPS0hVSktISk
	5MTlVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=I50WYP5KF/lQZ2lgYdK3T1EuqyoC0bfpaRwDfFO+EPuFlRVol7JoBcZdgn5L0NYOwdgIiKATaC6vAZnnRGdyNtkYBv7sssKOzNBan1h2tQ0HahN3Er85yw7eO4wTw2d9CumdSCy367koxJtuthpZKDakNxmCYn9qPIEz3UrkTuQ=; s=default; c=relaxed/relaxed; d=cuc.edu.cn; v=1;
	bh=7kpncvRw9IRiZXaqDKHM6ewOl4pGiC0KCd8Kt91Nr7s=;
	h=date:mime-version:subject:message-id:from;

dlm_get_cb() allocates a dlm_callback object via dlm_allocate_cb(),
which calls kmem_cache_alloc(cb_cache, GFP_ATOMIC) because callers hold
spinlocks (such as proc->asts_spin or ls->ls_cb_lock).

Under transient atomic memory pressure or failslab fault injection,
kmem_cache_alloc(..., GFP_ATOMIC) can legitimately return NULL. All
other GFP_ATOMIC slab allocators in fs/dlm propagate allocation failure
without triggering kernel warnings, and the callers of dlm_get_cb()
already handle -ENOMEM. Using WARN_ON_ONCE(!*cb) on an allocation
failure violates kernel conventions and panics systems running with
panic_on_warn=1.

Drop WARN_ON_ONCE() in dlm_get_cb() and simply return -ENOMEM when
dlm_allocate_cb() returns NULL.

Fixes: 68bde2a67a6d ("dlm: implement LSFL_SOFTIRQ_SAFE")
Cc: stable@vger.kernel.org
Signed-off-by: Yihuai Zhang <ptilopsis@cuc.edu.cn>
---
Discovered with a customized syzkaller instance (failslab) on mainline
72b3a0e6557f. An LLM assistant was used to help minimize the standalone
C reproducer and draft the fix/changelog; all changes were manually
reviewed and verified in QEMU/KVM by the author (reproducer available
upon request):

  WARNING: fs/dlm/ast.c:129 at dlm_get_cb+0x3b7/0x4a0
  Call Trace:
   <TASK>
   dlm_user_add_ast+0x3a1/0xb30
   dlm_add_cb+0x244/0xb60
   queue_cast.constprop.0+0x148/0x2e0
   grant_lock_pending+0x17a/0x230
   grant_pending_locks+0x22f/0x6c0
   _unlock_lock+0x287/0x370
   dlm_clear_proc_locks+0x659/0xd50
   device_close+0x84/0x100
   </TASK>

 fs/dlm/ast.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/dlm/ast.c b/fs/dlm/ast.c
index 7dd38e15bd25..3d5c28e46c18 100644
--- a/fs/dlm/ast.c
+++ b/fs/dlm/ast.c
@@ -126,7 +126,7 @@ int dlm_get_cb(struct dlm_lkb *lkb, uint32_t flags, int mode,
 	struct dlm_ls *ls = rsb->res_ls;
 
 	*cb = dlm_allocate_cb();
-	if (WARN_ON_ONCE(!*cb))
+	if (!*cb)
 		return -ENOMEM;
 
 	/* for tracing */
-- 
2.34.1
