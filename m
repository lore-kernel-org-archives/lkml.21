Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873146;
	b=tONP8LuWPTfRez7kJINC3+lKKRB9HR78p6OorerQjtf23i+TpuV81EFWSr9IdGQun5bN
	 Miiyh5AYtpNPmqieBBkXzr2ZQbp0aVuvovRfAdYOMX4MnF9J/nGI61xx00qexhMO65GIX
	 6pyWTkQ5ykqEKlPIDZG5jyGjAcohDWmPbtJTCtCFGA9h6cN1hTgzk9esr+kHYOGRwE8T5
	 /ydK5macVHFec+cLemkcwcGORc+E1ODOqfqOur4fElJVk8y8l5E5idw0t2cSnSJtMuQz8
	 aATGSaFm3mtmqt/C992kzRw971r34q2g8YXjecQyahhfuq4qDScdSoACkQVx4iojcew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873146;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IUgnaWeQetmu4i/8xB/mm+ymSpc//qD4VKYm/bppRw0=;
	b=zH2bPmZfeNlyLru1MUPZ3mnT2JCaioM23pdmkievZmfHYotv1h4Gj90wTCVk0RMD0XF/
	 hPdDZJJa59LAM1uEfVp3D5wR/EeKuecOME5/YyUxHoZO6wm5rRGocHAOpIutntkYCpscW
	 VuaoSzlel0R8oQjV05hING0lCvatPRfaGXFSAEsOYo+MGJO8VzeVYFMFrv3JsB6lLJyO1
	 dYrN1KXzyWFhwpjRp/qxkURkGNmVoO14aHMeOXNYQaf/Elk8J2wg3QQeUxWXGdqfSvRWt
	 R/fdAVNg8YGGpKZpPXxWQ/oPeMGhpv/WKuYMgCNMAQBymQU0oVV3X2EK08GBpMEdjUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=XZEhknWv;
	arc=none smtp.remote-ip=115.124.30.119
Received: from out30-119.freemail.mail.aliyun.com (out30-119.freemail.mail.aliyun.com [115.124.30.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 625EC606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:25:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 625EC606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=XZEhknWv
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796873142; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=IUgnaWeQetmu4i/8xB/mm+ymSpc//qD4VKYm/bppRw0=;
	b=XZEhknWv+7Q2F6X1dx2w0n+56jg+C+9uuD/5iLHFOWLI7mTF6y6bS+TGO4N/lQ6pVicMWUcNRoR2VxMSERuZX6gdWvJnr3dlBUEv6M2wKmLwIRlZSBvaT9UHO0kN2it203hImyY2JD/MYR04hI15aH9jH6VvwhB5zx0mHGXi5nM=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R151e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=shijing.wuqi@linux.alibaba.com;NM=1;PH=DS;RN=6;SR=0;TI=SMTPD_---0XGvFT65_1796873125;
Received: from localhost.localdomain(mailfrom:shijing.wuqi@linux.alibaba.com fp:SMTPD_---0XGvFT65_1796873125 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 11:25:41 +0800
From: Qi Wu <shijing.wuqi@linux.alibaba.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>,
	linux-mm@kvack.org
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH] mm/secretmem: avoid spurious SIGBUS on concurrent faults
Date: Thu, 10 Dec 2026 11:25:22 +0800
Message-ID: <20261210032522.27628-1-shijing.wuqi@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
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

secretmem_fault() charges a folio against the user's RLIMIT_MEMLOCK
allowance before adding it to the page cache.  The page cache only
serialises the insertion itself, and filemap_invalidate_lock_shared() is
a shared lock, so two faults on the same pgoff of the same inode can
both find the offset empty and both try to charge.

When the remaining allowance covers one page but not two, the second
fault fails at secretmem_account_folio() and returns VM_FAULT_SIGBUS
while the first fault goes on to insert its folio.  Both faults only
ever need a single page, so the second one is rejected spuriously; a
retry afterwards succeeds, because the folio is in the cache by then
and needs no further allowance.

Add a per-inode mutex covering allocation, charging and insertion, and
re-check the page cache under it.  A fault that waited for the lock
then finds the winner's folio and reuses it instead of charging again.
Faults that find a folio already cached never take the lock, so
re-faulting an existing offset stays parallel.

Accounting is unchanged: the allowance is still charged once per folio
inserted and every error path still refunds.

A reproducer maps one memfd_secret fd MAP_SHARED into several
processes, leaves room for a single page of RLIMIT_MEMLOCK allowance
and faults on the same offset simultaneously.  A control run faults
distinct offsets, where no folio can be shared and a SIGBUS is a
genuine over-limit failure.  64 children over 50 rounds for the shared
case, 8 children over 5 rounds for the control:

                              faults   SIGBUS  retry_ok  retry_fail
  before, shared pgoff          3200      939       939           0
  before, distinct pgoff          40       35         0          35
  after,  shared pgoff          3200        0         0           0
  after,  distinct pgoff          40       35         0          35

All 939 SIGBUS in the "before, shared pgoff" row succeeded on retry,
which shows the folio was available and no extra allowance was needed.
All 35 in the control rows failed on retry, which is what an over-limit
fault looks like.

Disclosure: an AI coding assistant helped analyse the race, write the
reproducer and draft this changelog.  The fix and all measurements were
reviewed and run by the author.

Fixes: 97d34aa65c29 ("mm/secretmem: properly account locked pages")
Signed-off-by: Qi Wu <shijing.wuqi@linux.alibaba.com>
---
This is an RFC because the mutex serialises first-time allocation across
all offsets of an inode rather than only the same offset.  A per-offset
wait would be finer but needs more machinery, so feedback on whether the
coarser scope is acceptable would be welcome.

Note: the reproducer measurements above were run on 7.3.7 with the
equivalent patch; this patch is compile-tested on mainline b83b037f934e.

 mm/secretmem.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/mm/secretmem.c b/mm/secretmem.c
index b3f79ad56790..d977db890ba7 100644
--- a/mm/secretmem.c
+++ b/mm/secretmem.c
@@ -11,6 +11,7 @@
 #include <linux/mount.h>
 #include <linux/memfd.h>
 #include <linux/bitops.h>
+#include <linux/mutex.h>
 #include <linux/printk.h>
 #include <linux/pagemap.h>
 #include <linux/syscalls.h>
@@ -52,6 +53,8 @@ bool secretmem_active(void)
 struct secretmem_inode_state {
 	struct user_struct	*user;
 	atomic_long_t		nr_pages_accounted;
+	/* Serialises allocation, charging and insertion in secretmem_fault(). */
+	struct mutex		alloc_lock;
 };
 
 static bool __secretmem_account_pages(struct user_struct *user,
@@ -127,14 +130,41 @@ static vm_fault_t secretmem_fault(struct vm_fault *vmf)
 retry:
 	folio = filemap_lock_folio(mapping, offset);
 	if (IS_ERR(folio)) {
+		/*
+		 * Serialise allocation, charging and insertion against other
+		 * faults on this inode.  The page cache only serialises the
+		 * insertion itself, so without this a fault that looks up the
+		 * cache while another fault sits between charging the
+		 * allowance and adding its folio finds nothing, charges a
+		 * folio of its own, fails and reports SIGBUS, even though both
+		 * faults only ever need a single page of allowance.
+		 *
+		 * Faults that find a folio already in the page cache never
+		 * take this lock, so re-faulting an existing offset stays
+		 * parallel.
+		 */
+		mutex_lock(&state->alloc_lock);
+
+		/*
+		 * Another fault may have inserted a folio while we waited,
+		 * in which case it charged the allowance already.
+		 */
+		folio = filemap_lock_folio(mapping, offset);
+		if (!IS_ERR(folio)) {
+			mutex_unlock(&state->alloc_lock);
+			goto mapped;
+		}
+
 		folio = folio_alloc(gfp | __GFP_ZERO, 0);
 		if (!folio) {
+			mutex_unlock(&state->alloc_lock);
 			ret = VM_FAULT_OOM;
 			goto out;
 		}
 
 		if (!secretmem_account_folio(state, folio)) {
 			folio_put(folio);
+			mutex_unlock(&state->alloc_lock);
 			ret = VM_FAULT_SIGBUS;
 			goto out;
 		}
@@ -143,6 +173,7 @@ static vm_fault_t secretmem_fault(struct vm_fault *vmf)
 		if (err) {
 			secretmem_unaccount_folio(state, folio);
 			folio_put(folio);
+			mutex_unlock(&state->alloc_lock);
 			ret = vmf_error(err);
 			goto out;
 		}
@@ -158,6 +189,7 @@ static vm_fault_t secretmem_fault(struct vm_fault *vmf)
 			 */
 			set_direct_map_default_noflush(folio_page(folio, 0), 1);
 			folio_put(folio);
+			mutex_unlock(&state->alloc_lock);
 			if (err == -EEXIST)
 				goto retry;
 
@@ -167,8 +199,10 @@ static vm_fault_t secretmem_fault(struct vm_fault *vmf)
 
 		addr = (unsigned long)folio_address(folio);
 		flush_tlb_kernel_range(addr, addr + PAGE_SIZE);
+		mutex_unlock(&state->alloc_lock);
 	}
 
+mapped:
 	vmf->page = folio_file_page(folio, vmf->pgoff);
 	ret = VM_FAULT_LOCKED;
 
@@ -273,6 +307,7 @@ static int secretmem_init_inode_priv(struct inode *inode)
 		return -ENOMEM;
 
 	state->user = get_uid(current_user());
+	mutex_init(&state->alloc_lock);
 	inode->i_private = state;
 	return 0;
 }
-- 
2.47.3

