Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143778;
	b=02k4MM2OR2EPsnDIkyL72e9tezV1u0eL9/BWG+dbRibV8OnjcNOX+px2P8chtYpGe4f1
	 SVIMlEe/CQ46dSvmoMUYSU3JPM9+ADoFNV38u6TSzQR8ZgGSUtpGWrshKtmgv0D3zaBll
	 FKlCRdOLDeZLcG5rhkzixNfNElQTqIVLlMT1fD4gwK59N0xuAryljJ4cHzTr0Nswv12zr
	 xF43CW1f9Zt7pi4mtlSyQ7e0xXFU10CXSelFPH1m+PPh3xDzmuLwhuP6Ewjqz28Ycm2Hx
	 WQobK6ZDzwL+A70OdvWZIKrxwXQ4lGcG/w60AyO+fyfxx0dVAShyZQT1uwMspX/uhHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xKMzvTgMqXdTV3FFOR+sI86hyAqdfZPtxgko+EV+gyQ=;
	b=kgBtfnxDRspNvOYlBraAAjddSkQ66yopktgb5M/RbzFww594czWo04jFZ35NVEPc9pUB
	 5uUCN5zWxdrm2bo7PXNEDfs8PxlwYFF7L2yXsyHGdNpNWjPJ8gvlv3yR1+WwTE5B9YeC5
	 BCixLupz0aPpP3jIRKnUPO9uoycLlP6+CwrDetmcisieVW0gj3HLtV9AaROY/HwsjiBJV
	 gOeBuRtI7CPuuBcy7Xt69wNziDugeShbqJNYNRWiPGsj3utWagIqMZYTfjijslvHvfU6Y
	 pKsuhdtCuvKexrIzfWJgXsyVs6C3gmq9kheT8bo7kh+4uQn0x+IwgsTG29oLd8RLbxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uPWBWhdb;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F26606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:36:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7F26606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uPWBWhdb
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-4d3dc583029so1290122fac.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:36:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797143776; x=1797748576; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xKMzvTgMqXdTV3FFOR+sI86hyAqdfZPtxgko+EV+gyQ=;
        b=uPWBWhdbAJpP9vOTp0ciQ84Grv2O70ae8iiX42jKErTf7FgBTRyZaQHOzvQNm35LGp
         gEByffqygH7Ibl8Fh+aAuOaVWjYN2K5XFSexIndgNeSk0sm6eQHkgP07U5X2Bbrg0cLm
         VOPKu5LbGweY99gGJTm8ej4VYoaLDk6zsdeDCEEJaibLHiuJHeFq49PCmhuN5QNzkXfE
         cXJU6dVJv9lZaVUHsmbucQVdBcupF0ZTRrklfMY2bhqB7TpTmEzAtLhJrttb4bMTnvle
         Yhg9vUzsw47MaCG5SKgrx1EwZ2yzUKiOBqIxhvUT1VDqf5RbzELbKkSsl05YfLa/3fTt
         6nbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797143776; x=1797748576;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xKMzvTgMqXdTV3FFOR+sI86hyAqdfZPtxgko+EV+gyQ=;
        b=meJ8WYLOLd4r4huGYplvnLvDrVsgFtr89odw/C9foIa1rAWA/Bep214HZyeiV6ZWMk
         z/fK3E3gevVtXtLN7WyccGLAH+IUGxSF6hXYsSBKE4niG9YiSsXl3WfUhSRFd1ucT0Pb
         cf9fVB7OHowfuMgC4ugA2WOLK1KZrLeGUGc4hfDeV0+WGmwdRcsvT5lzUEIohFwqRFt/
         BH0OMkU3xFLeR1hmSF+T6jBzrFFD60AzpTy8Ttei+sbUwphUHbZuCCV5+o/pUrk4D5iK
         Pv4jGMKxZNCDr7TS/LXuGKe/RzWOZT6SgNTIf2x0xpYx98n9eFkgAb0ac1D4iQnh9o+p
         Tgng==
X-Forwarded-Encrypted: i=1; AL+hErE5Fr+OIi593/LONhdvWuppCghD5wMwK2X+RsJwCguGRYOVN90kb8gu0NGXiBCCjlVHIPVEfyhiWfITTzg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaibp0HsQyKWGVNRu10y8gYgF9Qn9g2JcUBvFYmePvBmIiaAPL
	/VY1X5fEAgZZyrNX9HCkLYWedTkLCsp0NdR1cAY/YW0dOiw/PD3gvvZN
X-Gm-Gg: AZFdTZei8PWRROJWmEgJAWuDqgae3Legd/sDnld43UIMIf1rT/Gn0KcSu1ZBOES0Lh4
	hNpipe6GfypkYKnu5nV5cBNWGQHMurYAf2l+UzrDSruCu//z9vp9udtW+EYLMKZXxT9IV4CW4Ik
	tCSd6OFSb4e0GZaCEBmGf9uz3/YzlrJG8sUhya7zkqMbVNSfbv314cBsf2iE1GyVYAJNSEboaeJ
	9Fl8ie3Mf5qlxkkf9hhykJLsll5EZiL7h3XDuLXULjDy/mMqVEuEXN4pjs/OMny+6zdufgv1779
	HIon/4YAJpWA8P4ezEpuImwWSqhvl4BWaRbexscW/VYPezINdOvQLVVFRG8MFByMVZLXkHGyVok
	7sfyRB0Pej6SRvtsw+GVJBMXHXFCUeDMiG3pr1/H1n76UW1hYlrAswPvQbI67cu8ge/mLFS9gSQ
	9li0XSxLuF8fswfyf5PPhpqwT/JEBAluMjT9rmUpjS7p5XXUFmAu3eq72W7QdHjtXPPFQ57nBbI
	qj8gGA3PpK6EJIMN/D5zRfAAwhFw4dOYHDYmThaKz98GrThmwvxH+spna06acJItf/LYrkSjQPf
	CEAbJL+k/dqsb6r/h/+KyGeiI92/PTHxY50vGdtD62zo8jdjQJtcTLnjt4xi9gV8istiUtToo+f
	SN9pm5HmKMHq/MYJawVeMaK46OfOI3Ax1oyz0ILj4LMvW2xKFkmD82Umi4tgUlOar7yU=
X-Received: by 2002:a05:6871:72c:b0:4ad:8d9f:98a3 with SMTP id 586e51a60fabf-4fef48b0f8bmr2796013fac.35.1797143776629;
        Sat, 12 Dec 2026 22:36:16 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5c26ffebsm2041304fac.17.2026.12.12.22.36.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:36:15 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Eric Van Hensbergen <ericvh@kernel.org>,
	Latchesar Ionkov <lucho@ionkov.net>,
	Dominique Martinet <asmadeus@codewreck.org>
Cc: Christian Schoenebeck <linux_oss@crudebyte.com>,
	v9fs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] 9p/xen: don't trust the ring order and data grant refs from the backend
Date: Sun, 13 Dec 2026 06:36:11 +0000
Message-ID: <20261213063613.1523581-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The data interface page is granted to the backend writable, and the
frontend keeps the ring order and the data grant refs only in that page.
The data path sizes the rings from intf->ring_order, and teardown reads
both back to end the data grants and to free the data pages.  A
malicious backend can rewrite them, so the frontend copies past the data
rings, ends other grants, or frees pages the backend can still map.

Keep private copies of the order and the refs, and use those instead.

Fixes: 71ebd71921e4 ("xen/9pfs: connect to the backend")
Fixes: 36f9967531da ("9p/xen: increase XEN_9PFS_RING_ORDER")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped me write this patch and the reproduction test, and run the test.

Tested on 09a36f3815fa (v7.4-rc6), as an HVM guest under QEMU's KVM Xen
emulation, with a local test-only 9pfs backend. Right after connecting,
it rewrites the data interface pages. When the frontend has closed, it
maps the original data grants that still map and writes a marker
("XEN9PFS-TEST-STALE-WRITE") into them. Unbinding 9pfs-0 without this
patch, with ref[] rewritten (3/3): all 32 data grants could still be
mapped after the frontend freed the pages, and the marker landed in a
page that had been reused as a page table:

  bad pud 2d534650394e4558.
  Oops: general protection fault, probably for non-canonical address 0xe8aa852a4ae5a8b8
  RIP: 0010:__zap_vma_range+0x32f/0x2f50

(0x2d534650394e4558 is "XEN9PFS-"). With ring_order + 1 and DEBUG_VM (3/3):

  page dumped because: VM_BUG_ON_PAGE(page_ref_count(page) == 0)
  kernel BUG at include/linux/mm.h:1990!
   free_pages_exact+0xd8/0x150
   xen_9pfs_front_free+0x2bc/0x440

With it, no grant could be mapped and nothing was reported (3/3 each).
I did not test the data path. pvcalls-front had the same problem; I sent
"xen/pvcalls: don't trust data grant refs and ring order from the
backend" for it. This only matters if the backend is not trusted.

 net/9p/trans_xen.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/net/9p/trans_xen.c b/net/9p/trans_xen.c
index 690d941236b6..11e96f620c17 100644
--- a/net/9p/trans_xen.c
+++ b/net/9p/trans_xen.c
@@ -22,7 +22,7 @@
 
 #define XEN_9PFS_NUM_RINGS 2
 #define XEN_9PFS_RING_ORDER 9
-#define XEN_9PFS_RING_SIZE(ring)  XEN_FLEX_RING_SIZE(ring->intf->ring_order)
+#define XEN_9PFS_RING_SIZE(ring)  XEN_FLEX_RING_SIZE((ring)->order)
 
 struct xen_9pfs_header {
 	uint32_t size;
@@ -38,6 +38,9 @@ struct xen_9pfs_dataring {
 
 	struct xen_9pfs_data_intf *intf;
 	grant_ref_t ref;
+	/* The backend can write intf->ring_order and intf->ref[]: keep copies */
+	unsigned int order;
+	grant_ref_t data_refs[1 << XEN_9PFS_RING_ORDER];
 	int evtchn;
 	int irq;
 	/* protect a ring from concurrent accesses */
@@ -299,16 +302,15 @@ static void xen_9pfs_front_free(struct xen_9pfs_front_priv *priv)
 		cancel_work_sync(&ring->work);
 
 		if (ring->data.in) {
-			for (j = 0; j < (1 << ring->intf->ring_order); j++) {
+			for (j = 0; j < (1 << ring->order); j++) {
 				grant_ref_t ref;
 
-				ref = ring->intf->ref[j];
+				ref = ring->data_refs[j];
 				gnttab_end_foreign_access(ref, NULL);
 				ring->intf->ref[j] = INVALID_GRANT_REF;
 			}
 			free_pages_exact(ring->data.in,
-					 1UL << (ring->intf->ring_order +
-						 XEN_PAGE_SHIFT));
+					 1UL << (ring->order + XEN_PAGE_SHIFT));
 			ring->data.in = NULL;
 			ring->data.out = NULL;
 		}
@@ -377,8 +379,10 @@ static int xen_9pfs_front_alloc_dataring(struct xenbus_device *dev,
 				dev->otherend_id, virt_to_gfn(bytes) + i, 0);
 		if (ret < 0)
 			goto out;
+		ring->data_refs[i] = ret;
 		ring->intf->ref[i] = ret;
 	}
+	ring->order = order;
 	ring->intf->ring_order = order;
 	ring->data.in = bytes;
 	ring->data.out = bytes + XEN_FLEX_RING_SIZE(order);
@@ -397,7 +401,7 @@ static int xen_9pfs_front_alloc_dataring(struct xenbus_device *dev,
 out:
 	if (bytes) {
 		for (i--; i >= 0; i--)
-			gnttab_end_foreign_access(ring->intf->ref[i], NULL);
+			gnttab_end_foreign_access(ring->data_refs[i], NULL);
 		free_pages_exact(bytes, 1UL << (order + XEN_PAGE_SHIFT));
 		ring->data.in = NULL;
 		ring->data.out = NULL;

base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
prerequisite-patch-id: 640a8ecb80e9f0b97e932e872245fe9c16bbfc40
prerequisite-patch-id: 016f14204e4b6b3f4aaa0d3f4085e271ad7c133d
prerequisite-patch-id: 139db41572727219f1a4125ee6e454da0865b04a
prerequisite-patch-id: 065a07a3e95732911c550f9ab6c82c5311d70c59
prerequisite-patch-id: 63286b55245224b98eaddbda1b200ffb0fa7c491
-- 
2.56.1

