Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797482615;
	b=kswG8vKMqhuUBDedHIuQWAaiyarFVy2JmEdBdwHiuOROuTKzGegqCDgN5CHrgc/ZN8qS
	 W9Whjcb9I4ufsPPeFe1wNMVp11PfSutFOww7SEdf9P2qGPQhRWfPl+MZZeBE+vhWHIq5V
	 xEdkmjQDniFvuc8x9SPYShBdH/QM/edRmequ74M6IF/5/q2R3hOFE9HkWA2mr8/Uvp9ge
	 X2ilC7BSkiF1uZIhYNv58wnlCitHHVeekyUZg4FLFUIL4vRgplcsEoIl6Uy5ZbHbDkHP5
	 ORkB6zMjUx5Z7j5IsYAzntjqNFgzfXtoMGAZ5EtRv3+WCXrwo5+y/zeP/tUSLUb2O9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482615;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EW/9q2wW2rdoHLhO9tqED6JZGNpSnOiM+dz02yroTsU=;
	b=nFPZdgzRzYn9/6cweIQD8OWoFbOhQs7NEtgNQAWskDPdIJS/CgRq2wgTACIjrfToaAcM
	 Bs2NjPCvtl46PpbpR+GW5LS2efG/rZnRwcnlHGP2FllINDTcQK6blL4plt4rH8mY4a5wN
	 UMkS24AkVQSmOh0nYLqI/ZTFz1M8B2yzsJ0xBdhSN2CI9EAvpQwLnFlScO/4TDYEyQHch
	 QhIehA8a/JufWZ34rhbvBizAxOsnGK4EHSCRcbWsBDNM+/X01PGWlOVIlXuvVlzkVbL8c
	 wjEuNz5rraxv9c2QW+YzOr3raPO2KhgXHRY2QfFLlO8i8CqqCaLwMtt9TLf3z9EZA/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BMv3lgu9;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JM3q3crj;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91F07606A326
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:43:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91F07606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BMv3lgu9;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JM3q3crj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797482613;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EW/9q2wW2rdoHLhO9tqED6JZGNpSnOiM+dz02yroTsU=;
	b=BMv3lgu9aLB3s582pFSgOKRldxClGaN5O9+mExYrDr7i4G2C9hqKsPgsN0vQofi+1mom7U
	RWpxPPEGFtMfPRhU1FtEmMJ+cFLS5763HZjBF7K3CLgNZTGdSpp0XH8HHIAqlIKRrUmOfO
	Cwrc/YNow3Aw46izeUquJN7LWbM8RP4=
Received: from mail-lf1-f71.google.com (mail-lf1-f71.google.com
 [209.85.167.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-596-MQ4zU25zNIWcLYy7cWUswQ-1; Thu, 17 Dec 2026 04:43:31 +0000
X-MC-Unique: MQ4zU25zNIWcLYy7cWUswQ-1
X-Mimecast-MFC-AGG-ID: MQ4zU25zNIWcLYy7cWUswQ_1797482610
Received: by mail-lf1-f71.google.com with SMTP id 2adb3069b0e04-5c54c60d642so118898e87.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797482610; x=1798087410; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EW/9q2wW2rdoHLhO9tqED6JZGNpSnOiM+dz02yroTsU=;
        b=JM3q3crjcHzb/WUm4HBiocjBEi8V93vf022Q7D26SqS23qymSpD34dV64gLlON7H0/
         AsAzbgPbrgWlOLHxULX3+mVtRR2Cj3azuiujd3BIGtBSj9xi+3OeFwWr+/zzs/fSviNd
         Dt3N57iybZHrpMdKL1jnlyIYG/t4xMgzlvpEaH8u26mUmYPW+8ZRq4AtfjEQFPm3p8eA
         0WpF1u+kAJ805C2yzkJ+/tzniYl5LDZ534d+GrfYlCOndWvMEYt/o8XoJcqOA7jBjmIS
         OWyXZayFJ0hhAV7Yjcg01E9M/GQ0jDrB4Rd/hCidbzliBN4timM84zZKhoCtkHA1tEfF
         5Mdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482610; x=1798087410;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EW/9q2wW2rdoHLhO9tqED6JZGNpSnOiM+dz02yroTsU=;
        b=TtJLgE2EV2st5J2DuS9z2XZZMklwvQuDqzuKyeISdexTiLiokmhf6uy6pIAKn/TuUj
         uGzR/4rLcdviGwCU6fek7IHp28WAUTgXU5vBN7pwSWRtn2fXr8CSTLEMTz02LBVPZGgp
         jajplkM79/b5Spaa3L7LSoLNyjFDernXbEQgINSGBNDitGok8WKtvsNU49g+vQjfukFv
         Vwp0oTxcmqZmDVHXWl0wlqePWUIMWHIiBre+7nkP47w+OjkwD4tIe5W3knxO9kDWQS3C
         hcOwd2Mm1LrUoy86CXArYybBygFHe+JTPsRAzRGk6Sdyt7X+Iw2RLYUORLF5P5jrbKe0
         aH+A==
X-Forwarded-Encrypted: i=1; AL+hErGnm4s+xjYE8LZPABCsScQwL1n9w2qcQwR7HIEczHe66cMaIFNvHIcpVWe2EfXJsblc+7Cwm/f+ycE9lbY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHe6T4Qt9NadYxqxXASZt8Gt/hFgsiF1ieIYS/XvPsrorJR5QNv
	fLhwJ0dKGW/KveAiNYkBdoEpxJ7/Z8ZNWInWAJcjurbipPYBs045IRB99xIra/6dYOu5ldK6Ynw
	QIQBChszHPG1Dztfd6KJuKNU4NNJlrTSG2txvBLQTo06qXA64s64neCliaOv1CwLH
X-Gm-Gg: AZFdTZdvVZQR1z3bU4kjoHBnK3tI/rNya4Aht4bfRkok4Usk8ajXO8PStg+4mSt2Rmk
	MtGo40BRqUsy7bSvJJxhwa/N1pA6qXDEM/PZo/raHwSipcOKl/hzG+YgB7nHS2DCVFB2TTwtzUM
	VQaO1VIr+TxlYgO3hLiy8R6ogPrMNCTEpo8tEi+mw2PuDL7rnSjI35IEsyCf5c5mtqfCiQdhlLm
	FdMkdxrfvhGVFHhIa7MKXMIrLOQMkJYkdvexW98C5VQ/X9ttK2wuE5vj5UMRjtlEp4/8OyvNqL3
	0AfH6FAX9BGComBw60aeLERhyBdlktrlja18MVKWEBFxM6BATRqJsuyfxyIVuFETJU8+SvhFE52
	DFn2cfAsEyOOR7tb9N7zh6AHpqDkmTk+sLIJagUh8V0ZwnIvl0a7Nml2NCyYJHNXXhcRU7lWYSb
	vy27Sz
X-Received: by 2002:a05:6512:2513:b0:5c5:4dd7:9433 with SMTP id 2adb3069b0e04-5c55af2da6emr149254e87.59.1797482609953;
        Wed, 16 Dec 2026 20:43:29 -0800 (PST)
X-Received: by 2002:a05:6512:2513:b0:5c5:4dd7:9433 with SMTP id 2adb3069b0e04-5c55af2da6emr149236e87.59.1797482609414;
        Wed, 16 Dec 2026 20:43:29 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.43.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:43:28 -0800 (PST)
From: mpenttil@redhat.com
To: linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Mika=20Penttil=C3=A4?= <mpenttil@redhat.com>,
	David Hildenbrand <david@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Leon Romanovsky <leonro@nvidia.com>,
	Alistair Popple <apopple@nvidia.com>,
	Balbir Singh <balbirs@nvidia.com>,
	Zi Yan <ziy@nvidia.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <shuah@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH v19 17/19] drm/nouveau/dmem: commit migrate_to_ram() only after the copy is confirmed
Date: Thu, 17 Dec 2026 06:42:06 +0200
Message-ID: <20261217044208.3464597-18-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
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

From: Mika Penttilä <mpenttil@redhat.com>

nouveau_dmem_migrate_to_ram() ignores the nouveau_fence_new() result,
commits the migration with migrate_vma_pages() before the copy has
completed, and then waits for the fence, ignoring a timeout. A failed
fence allocation leaves the fence uninitialized, and a copy that doesn't
complete in time leaves the process with a page that wasn't fully
copied. And when the copy can't be queued, finalize maps the unwritten
destination in place of the device private page, losing its data.

Allocate the fence before queuing the copy, so that no allocation can
fail once it runs, and don't queue a copy on a dead channel. If the copy
can't be queued, free the destination, so that finalize restores the
device private pte. Wait for the fence, up to its own timeout, and
commit the migration only once the copy is confirmed: a fence signaled
with an error, as a channel kill does, doesn't count. Otherwise abort
it: finalize restores the device private pte with the data intact, and
the fault returns SIGBUS. The destination page and its DMA mapping may
still be in use by the copy engine, so they are leaked rather than
freed: no completion signal can be relied on to free them, as a channel
teardown signals pending fences without an error. The copy and its fence
are queued under one hold of the channel lock, as TTM does, so nothing
is pushed in between, and a killed channel is checked again under it;
the destination is locked and DMA-mapped before. A fence that can't be
emitted (a killed channel, or no ring space for a second) leaves the
copy unconfirmed too. A copy that times out can be aborted again on a
later fault, each time leaking its page; a GPU in that state needs a
reset anyway. The early returns after allocating the src/dst arrays now
free them too.

In testing on a GTX 1080 Ti (over 50 OpenCL runs with migrate on fault,
and runs without), every copy completed within the wait; the abort path
was never taken.

The leak is just a safety net in experimental code not meant for
production. Even as such, with lots of testing, it has never been hit.
If it ever becomes a problem, a later fix will be made, if feasible on
this hardware.

Fixes: c32287471077 ("gpu/drm/nouveau: enable THP support for GPU memory migration")
Fixes: bfe69ef94aee ("nouveau: simplify nouveau_dmem_migrate_to_ram")
Fixes: d9b719394a11 ("nouveau/dmem: refactor nouveau_dmem_fault_copy_one()")
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 drivers/gpu/drm/nouveau/nouveau_dmem.c | 175 +++++++++++++++++++++----
 1 file changed, 149 insertions(+), 26 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_dmem.c b/drivers/gpu/drm/nouveau/nouveau_dmem.c
index ec6332d7d5b3..218e016475f0 100644
--- a/drivers/gpu/drm/nouveau/nouveau_dmem.c
+++ b/drivers/gpu/drm/nouveau/nouveau_dmem.c
@@ -95,8 +95,8 @@ struct nouveau_dmem_dma_info {
 };
 
 /*
- * The fence for the copy is emitted after the lock is dropped, by
- * nouveau_fence_new(): a TTM move queued in between only delays it.
+ * Queues a copy under the lock. migrate_to_ram() holds the lock across its
+ * copy and the fence emit instead, as TTM does (nouveau_dmem_copy_folio()).
  */
 static int nouveau_dmem_copy(struct nouveau_drm *drm, u64 npages,
 			     enum nouveau_aper dst_aper, u64 dst_addr,
@@ -181,13 +181,73 @@ static void nouveau_dmem_fence_done(struct nouveau_fence **fence)
 	}
 }
 
-static int nouveau_dmem_copy_folio(struct nouveau_drm *drm,
-				   struct folio *sfolio, struct folio *dfolio,
-				   struct nouveau_dmem_dma_info *dma_info)
+/*
+ * Wait for the copy fence, interrupt driven, up to the fence's own timeout,
+ * and confirm the copy: a fence signaled with an error, as a channel kill
+ * does to its pending fences, doesn't confirm it.
+ *
+ * Returns 0 on completion, -EBUSY on timeout, -EIO if the fence signaled
+ * with an error. Consumes the fence reference.
+ */
+static int nouveau_dmem_fence_confirm(struct nouveau_fence **fence)
+{
+	int ret = nouveau_fence_wait(*fence, true, false);
+
+	if (!ret && dma_fence_get_status(&(*fence)->base) < 0)
+		ret = -EIO;
+	nouveau_fence_unref(fence);
+
+	return ret;
+}
+
+/*
+ * The copy could not be confirmed (no fence, timeout, or a fence signaled with
+ * an error): don't migrate, so finalize restores the original ptes and the
+ * source stays valid. The copy engine may still be writing the destination,
+ * and there is no telling when it stops, so keep the destination folios: take
+ * them out of dst[], so that migrate_vma_pages() doesn't migrate those entries
+ * and finalize doesn't free them, and keep their allocation reference. The
+ * caller skips the DMA unmap. Only the destination is written by the copy;
+ * the source is restored and stays in use.
+ *
+ * This is rare: the copy didn't complete within the deadline. Leaking is the
+ * safe choice then: the engine may still write the destination, and no
+ * completion signal can be relied on to free it (a channel teardown signals
+ * pending fences without an error, so a fence callback can't tell a completed
+ * copy). The leaked destination stays allocated with its DMA mapping. A fence
+ * that can't be emitted (a killed channel, or no ring space for a second)
+ * leaves the copy unconfirmed too. A copy that times out, or whose fence
+ * can't be emitted, can be aborted again on a later fault, each time leaking
+ * its destination; a GPU in that state needs a reset anyway.
+ *
+ * The leak is just a safety net in experimental code not meant for
+ * production. Even as such, with lots of testing, it has never been hit. If
+ * it ever becomes a problem, a later fix will be made, if feasible on this
+ * hardware.
+ */
+static void nouveau_dmem_migrate_abort(struct nouveau_drm *drm,
+				       struct migrate_vma *args)
+{
+	unsigned long i;
+
+	for (i = 0; i < args->npages; i++) {
+		struct page *dpage = migrate_pfn_to_page(args->dst[i]);
+
+		if (dpage) {
+			folio_unlock(page_folio(dpage));
+			args->dst[i] = 0;
+		}
+	}
+	NV_ERROR_ONCE(drm, "svm: copy not confirmed, migration aborted\n");
+}
+
+
+/* Locks the destination and maps it for the copy, before the copy lock */
+static int nouveau_dmem_map_folio(struct nouveau_drm *drm, struct folio *dfolio,
+				  struct nouveau_dmem_dma_info *dma_info)
 {
 	struct device *dev = drm->dev->dev;
 	struct page *dpage = folio_page(dfolio, 0);
-	struct page *spage = folio_page(sfolio, 0);
 
 	folio_lock(dfolio);
 
@@ -196,28 +256,37 @@ static int nouveau_dmem_copy_folio(struct nouveau_drm *drm,
 	dma_info->size = page_size(dpage);
 	if (dma_mapping_error(dev, dma_info->dma_addr))
 		return -EIO;
+	return 0;
+}
 
-	if (nouveau_dmem_copy(drm, folio_nr_pages(sfolio),
-			      NOUVEAU_APER_HOST, dma_info->dma_addr,
-			      NOUVEAU_APER_VRAM,
-			      nouveau_dmem_page_addr(spage))) {
-		dma_unmap_page(dev, dma_info->dma_addr, page_size(dpage),
-					DMA_BIDIRECTIONAL);
-		return -EIO;
-	}
+/*
+ * Queues the copy into a destination mapped by nouveau_dmem_map_folio(), with
+ * drm->ttm.chan_lock held. migrate_to_ram() keeps the lock across the copy and
+ * its fence, and unmaps the destination if this fails; teardown eviction
+ * emits its fence later, as before.
+ */
+static int nouveau_dmem_copy_folio(struct nouveau_drm *drm,
+				   struct folio *sfolio,
+				   struct nouveau_dmem_dma_info *dma_info)
+{
+	struct page *spage = folio_page(sfolio, 0);
 
-	return 0;
+	return drm->dmem->migrate.copy_func(drm, folio_nr_pages(sfolio),
+					    NOUVEAU_APER_HOST,
+					    dma_info->dma_addr,
+					    NOUVEAU_APER_VRAM,
+					    nouveau_dmem_page_addr(spage));
 }
 
 static vm_fault_t nouveau_dmem_migrate_to_ram(struct vm_fault *vmf)
 {
 	struct nouveau_drm *drm = page_to_drm(vmf->page);
 	struct nouveau_dmem *dmem = drm->dmem;
-	struct nouveau_fence *fence;
+	struct nouveau_fence *fence = NULL;
 	struct nouveau_svmm *svmm;
 	struct page *dpage;
 	vm_fault_t ret = 0;
-	int err;
+	int err, fret = 0;
 	struct migrate_vma args = {
 		.vma		= vmf->vma,
 		.pgmap_owner	= drm->dev,
@@ -262,10 +331,24 @@ static vm_fault_t nouveau_dmem_migrate_to_ram(struct vm_fault *vmf)
 	 * than just one page on CPU fault. When such fault happens it is very
 	 * likely that more surrounding page will CPU fault too.
 	 */
-	if (migrate_vma_setup(&args) < 0)
-		return VM_FAULT_SIGBUS;
+	if (migrate_vma_setup(&args) < 0) {
+		ret = VM_FAULT_SIGBUS;
+		goto err;
+	}
 	if (!args.cpages)
-		return 0;
+		goto done;
+
+	/* Don't queue a copy on a dead channel: it could only be aborted */
+	if (atomic_read(&dmem->migrate.chan->killed)) {
+		ret = VM_FAULT_SIGBUS;
+		goto done;
+	}
+
+	/* Allocated before the copy is queued: no allocation can fail after */
+	if (nouveau_fence_create(&fence, dmem->migrate.chan)) {
+		ret = VM_FAULT_OOM;
+		goto done;
+	}
 
 	if (order)
 		dpage = folio_page(vma_alloc_folio(GFP_HIGHUSER | __GFP_ZERO,
@@ -274,6 +357,7 @@ static vm_fault_t nouveau_dmem_migrate_to_ram(struct vm_fault *vmf)
 		dpage = alloc_page_vma(GFP_HIGHUSER | __GFP_ZERO, vmf->vma,
 					vmf->address);
 	if (!dpage) {
+		kfree(fence);	/* not emitted: not yet a dma_fence */
 		ret = VM_FAULT_OOM;
 		goto done;
 	}
@@ -286,18 +370,52 @@ static vm_fault_t nouveau_dmem_migrate_to_ram(struct vm_fault *vmf)
 	svmm = folio_zone_device_data(sfolio);
 	mutex_lock(&svmm->mutex);
 	nouveau_svmm_invalidate(svmm, args.start, args.end);
-	err = nouveau_dmem_copy_folio(drm, sfolio, dfolio, &dma_info);
+	err = nouveau_dmem_map_folio(drm, dfolio, &dma_info);
+	if (!err) {
+		/* Held across copy and fence: nothing is pushed in between */
+		mutex_lock(&drm->ttm.chan_lock);
+		/* Killed meanwhile: checked again under the lock */
+		err = atomic_read(&dmem->migrate.chan->killed) ? -EIO :
+		      nouveau_dmem_copy_folio(drm, sfolio, &dma_info);
+		if (err) {
+			mutex_unlock(&drm->ttm.chan_lock);
+			dma_unmap_page(drm->dev->dev, dma_info.dma_addr,
+				       dma_info.size, DMA_BIDIRECTIONAL);
+		}
+	}
 	mutex_unlock(&svmm->mutex);
 	if (err) {
+		kfree(fence);	/* not emitted */
+		/*
+		 * Nothing was copied: free the destination, so that finalize
+		 * restores the device private pte instead of mapping it.
+		 */
+		folio_unlock(dfolio);
+		args.dst[0] = 0;
+		folio_put(dfolio);
 		ret = VM_FAULT_SIGBUS;
 		goto done;
 	}
 
-	nouveau_fence_new(&fence, dmem->migrate.chan);
+	/*
+	 * Commit the migration only once the copy is confirmed. Without a
+	 * fence the copy can't be confirmed: treat it as failed.
+	 */
+	fret = nouveau_fence_emit(fence);
+	mutex_unlock(&drm->ttm.chan_lock);
+	if (fret)
+		nouveau_fence_unref(&fence);
+	if (!fret)
+		fret = nouveau_dmem_fence_confirm(&fence);
+	if (fret) {
+		/* finalize restores the device private pte, data intact */
+		nouveau_dmem_migrate_abort(drm, &args);
+		ret = VM_FAULT_SIGBUS;
+	} else {
+		dma_unmap_page(drm->dev->dev, dma_info.dma_addr, dma_info.size,
+			       DMA_BIDIRECTIONAL);
+	}
 	migrate_vma_pages(&args);
-	nouveau_dmem_fence_done(&fence);
-	dma_unmap_page(drm->dev->dev, dma_info.dma_addr, dma_info.size,
-				DMA_BIDIRECTIONAL);
 done:
 	migrate_vma_finalize(&args);
 err:
@@ -550,10 +668,15 @@ nouveau_dmem_evict_chunk(struct nouveau_dmem_chunk *chunk)
 			}
 
 			dst_pfns[i] = migrate_pfn(page_to_pfn(dpage));
+			if (nouveau_dmem_map_folio(chunk->drm,
+						   page_folio(dpage),
+						   &dma_info[i]))
+				continue;
+			mutex_lock(&chunk->drm->ttm.chan_lock);
 			nouveau_dmem_copy_folio(chunk->drm,
 				page_folio(migrate_pfn_to_page(src_pfns[i])),
-				page_folio(dpage),
 				&dma_info[i]);
+			mutex_unlock(&chunk->drm->ttm.chan_lock);
 		}
 	}
 
-- 
2.55.0

