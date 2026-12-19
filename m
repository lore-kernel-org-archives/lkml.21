Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797718683;
	b=hPI0L1usXGFoci5TYX9KP8Q2H+HvwB1bSvWseSZrQwCfWA9dqzfJtbt6kNmixZ8Huwdw
	 8pEk2PhAaRoG0/tj3L06v+kxI7fmNL6wN7xG0c8tm55X19G0MPnL0ipJg+1c+SqXh+GI4
	 0iQ2M7ey+gpj995bvhQ7E6oGjB21S7rgVUtTIE+45P5j01i2opbarqLxwP2kNs5zWkMGc
	 dMuUFU1uVa6dQvVK5JZnaeg1FLZy0TAEwTO5j4sbPYTdZPQbdAmZaH32trK6jz7gUA58u
	 oJJwWfAt3NJbWIql49hKAlkgLd8JSpfLsD2BF1Cwne4NgGDJte6C68Wz7CnTe/BhO9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797718683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+DVYnMwbAqEFOjchtkQSYyuIIp/nKynjY4H4yiO+Fzc=;
	b=jFSmqBRLJGjGAL5MdwcR5erpw+9zrHMw6gUsXI+4LZZ4ZdTug7V0+LZa3BKbKCR06ony
	 nVQsNviNuAOtmYuh+6vSnBAyPnnIZf9c7fCgN/MC2TZkbXt90VhujK8JLbX2RzPwgcq3t
	 B97pCpbJuH3NMY6+41RUlbFB7V0vSmsv4NDKsYoSgCPitoAppminb9SPyoh4VBPquhXCR
	 xU26Bi4LH9xeHjeYybsNXRugWjRf8pDLryzAz6XNJtHJ9f0Vly+0Wv35HTFjfxfxz2E9C
	 G/JGn5rYV041IUKX6gewrjVIWLkD4hI5cQWGnGgNhUN66LBoZkdmQTFyXK0QbMLOsJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EH9Z5gKf;
	arc=none smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 412B0606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:18:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 412B0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EH9Z5gKf
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-990703f817fso1637025241.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:18:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797718682; x=1798323482; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+DVYnMwbAqEFOjchtkQSYyuIIp/nKynjY4H4yiO+Fzc=;
        b=EH9Z5gKfbQRYsrI07F5BM+PZBg25U3XkPGKpHMLycW9EmkuSnTJGpJESvkmzuR5EHS
         TLcdrWAhlE+Ybs1JKVMg4mCVl3BSYYAthuvVa+Nh/yW+QXRDfW6N0N0mRZGfIQZSm5SR
         GubaUivef6wWqEzLFU1Nx9DGywdQkymxA4mzY76z02q3nfHXHOkkjWgnO9vJEZS0lStA
         eI15H7F9WJe8G0lj0JIZornZZLjynFGw652ogqu66MuNhVdJ4ahjJrsm0GMPhRILJ9O7
         MnIPltdmgoxQMwvyNWbqytC4bFfazsGWAz4/NLdoo6asmlxlVZkHhOqBkPnhoobhr+xK
         PRbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797718682; x=1798323482;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+DVYnMwbAqEFOjchtkQSYyuIIp/nKynjY4H4yiO+Fzc=;
        b=RUtlOZnnKJNYU6ji8E+RBoJUJFbyBuZVdHVzXa2+cBxIV1TZU7jt6b0wsHMs1kA5nj
         KJB9Fr7Xle3BzlHDTQSBXINWdrDzEZlipb/zPN4YlZrQb3IdwdX9XerriuMHgkVOLsPi
         ZIr1xr2PZ5GvD2qOB31/SdZX7mBOUvvanPTC33O7CSUIy2OKmwXxksByby+YEMRU5SVa
         VPaoQhctahTrokkh28hoOzPEGnwA7mAWQvVSNagzm39uwUZFk8klVPsDV5w4hXDsYTrr
         Mrv/99EZYb/kqxTLM3eUFXh2nrE2uXLejy3x88I5f7oFkY+qyDpk5Kgg4jluHW8yYFCv
         nQmA==
X-Forwarded-Encrypted: i=1; AL+hErFOSA9HrN6Uno7Lf1/TvdAyI6ngXPCSFRFlTjpV67zz0nmnLJ7M4CjRNyL5hyUi5+IGeR72N7m6kANunqo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqfrgjVsNJeQa/HjioblPDDY4L2CRzOjODaKqXMKYZo89JOEnw
	Vxq2nFW4cktE4ePN1kmnnt0XIA1abqzQQlVFaOhRJQXTIJjgCSzIRgqm
X-Gm-Gg: AZFdTZessCZ7C8VErUR7l7O6TzaDOXVSo6cuJ/MPVbeGmHILVEV1UZ+0//nEUN/ryxC
	zBVJa9SmhOgsDEFpDIiWsi7fyew3PffWE1/XDw1+zaAmw5gB1TKp0NLWC3QQzQFpacQr6Cu8VLW
	pG02Ca6Ep+ymYfWZ1TYOAicX27NdwzkpvCHfKNXC9YPod3T4ro49mrnococVXQGPR/mNe7xDBlE
	qPIxN2H9GZ3tGe5POs6M3RitzaRj8We82zt63CS+jK6AGBHAaoY/sLZ5Ox5Bwh6seMx9DjcbjT2
	/oZJAjeKNwaTETuYVyGND5dX96RtzZAH/L2Cb9anjGtl93DDTheR6lHfhLxxnRervPk49SE5eJ9
	yw2ocps6ES6Fmdc5xWSaSQL2brUyivNg/MJuwAdU36KZCnK7HXtsPEFnpjr7xF82gejnH+QrkT/
	ahHrBEG6TW2htgS6qBmDQNq4MxfdytvylW/RkaGvQnL1ZEKsN2eBAl4ayRubZFPkxt3g9mEryAt
	7J7mLvNW9Yk/a/gNMFWvZ1xU1J8GrArfg9+boM+cqVg48t/BeWxfgYitzHPDB7SVz/s9YZQ6Y0d
	YxffPb3VHV+XlLnwLVfXjAcHCk1eszUx+R3Q3kOBSiybhbTwlAwaMEs9Am+AhgHUzpWjYJtxwBQ
	Kt/Xc0WdHNEa0vIYkorJ5O9Hc5t3ifmYjVYnRvQF1iNZ0cCxQ3jjSFY7yTCL7MVfz2/VYj1mJ3c
	kBJA==
X-Received: by 2002:a05:6122:f1b:b0:5f0:3964:5bf6 with SMTP id 71dfb90a1353d-5f1d8975a75mr896661e0c.14.1797718681988;
        Sat, 19 Dec 2026 14:18:01 -0800 (PST)
Received: from instance-20261219-201330.us-east1-c.c.kerneles-bugger.internal (12.7.24.34.bc.googleusercontent.com. [34.24.7.12])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d902913esm662317e0c.10.2026.12.19.14.18.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:18:01 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v3] usb: xhci: sideband: build sg_table per segment and check dma_get_sgtable()
Date: Sat, 19 Dec 2026 22:17:42 +0000
Message-ID: <20261219221742.25540-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219215059.23525-1-davemadmaxxx@gmail.com>
References: <20261219215059.23525-1-davemadmaxxx@gmail.com>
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

In xhci_ring_to_sgtable(), the pages array is sized to
PAGE_ALIGN(ring->num_segs * TRB_SEGMENT_SIZE) >> PAGE_SHIFT entries,
where TRB_SEGMENT_SIZE is 4096 bytes. On kernels configured with a
larger PAGE_SIZE (e.g., 16K or 64K) and rings with multiple segments,
n_pages is smaller than ring->num_segs, causing the loop writing
pages[i] = sg_page(sgt->sgl) to overflow the allocated pages array.
Even if pages[] were enlarged, passing an inflated n_pages with a
smaller byte size to sg_alloc_table_from_pages() can underflow the
remaining size and lose per-segment page offsets within a larger page.

In addition, the return value of dma_get_sgtable() is ignored. If it
fails, sgt->sgl may be NULL and sg_page(sgt->sgl) will dereference it.

Allocate the scatterlist table directly with sg_alloc_table() for
ring->num_segs entries, check dma_get_sgtable() and seg_sgt.sgl for
each segment, and populate each entry via sg_set_page() with the
segment's page, offset_in_page(seg->trbs), and TRB_SEGMENT_SIZE length.

Fixes: de66754e9f80 ("xhci: sideband: add initial api to register a secondary interrupter entity")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
Changes in v3:
- Pass offset_in_page(seg->trbs) instead of seg_sgt.sgl->offset to
  sg_set_page(), since dma_get_sgtable() backends hardcode offset to 0
  and would drop sub-page dma_pool offsets on non-4K PAGE_SIZE kernels
  (reported by Sashiko AI review).

Changes in v2:
- Replace pages[] + sg_alloc_table_from_pages() with per-segment
  sg_alloc_table() + sg_set_page() to avoid an unsigned size underflow
  when PAGE_SIZE > TRB_SEGMENT_SIZE (reported by Sashiko AI review).
- Add Fixes tag.

Found by static analysis; compile-tested only.

 drivers/usb/host/xhci-sideband.c | 60 ++++++++++++++++++++--------------------
 1 file changed, 30 insertions(+), 30 deletions(-)

diff --git a/drivers/usb/host/xhci-sideband.c b/drivers/usb/host/xhci-sideband.c
index 6f7712f9..58f21f7e 100644
--- a/drivers/usb/host/xhci-sideband.c
+++ b/drivers/usb/host/xhci-sideband.c
@@ -18,48 +18,48 @@ static struct sg_table *
 xhci_ring_to_sgtable(struct xhci_sideband *sb, struct xhci_ring *ring)
 {
 	struct xhci_segment *seg;
-	struct sg_table	*sgt;
-	unsigned int n_pages;
-	struct page **pages;
+	struct scatterlist *sg;
+	struct sg_table *sgt;
 	struct device *dev;
-	size_t sz;
-	int i;
+	unsigned int i;
 
-	dev = xhci_to_hcd(sb->xhci)->self.sysdev;
-	sz = ring->num_segs * TRB_SEGMENT_SIZE;
-	n_pages = PAGE_ALIGN(sz) >> PAGE_SHIFT;
-	pages = kvmalloc_objs(struct page *, n_pages);
-	if (!pages)
+	seg = ring->first_seg;
+	if (!seg || !ring->num_segs)
 		return NULL;
 
+	dev = xhci_to_hcd(sb->xhci)->self.sysdev;
 	sgt = kzalloc_obj(*sgt);
-	if (!sgt) {
-		kvfree(pages);
+	if (!sgt)
+		return NULL;
+
+	if (sg_alloc_table(sgt, ring->num_segs, GFP_KERNEL)) {
+		kfree(sgt);
 		return NULL;
 	}
 
-	seg = ring->first_seg;
-	if (!seg)
-		goto err;
 	/*
-	 * Rings can potentially have multiple segments, create an array that
-	 * carries page references to allocated segments.  Utilize the
-	 * sg_alloc_table_from_pages() to create the sg table, and to ensure
-	 * that page links are created.
+	 * Rings can potentially have multiple segments. Populate one
+	 * scatterlist entry per segment with its page, sub-page offset, and
+	 * TRB_SEGMENT_SIZE length so non-4K PAGE_SIZE kernels preserve
+	 * exact segment boundaries.
 	 */
-	for (i = 0; i < ring->num_segs; i++) {
-		dma_get_sgtable(dev, sgt, seg->trbs, seg->dma,
-				TRB_SEGMENT_SIZE);
-		pages[i] = sg_page(sgt->sgl);
-		sg_free_table(sgt);
+	for_each_sgtable_sg(sgt, sg, i) {
+		struct sg_table seg_sgt = {};
+		int ret;
+
+		ret = dma_get_sgtable(dev, &seg_sgt, seg->trbs, seg->dma,
+				      TRB_SEGMENT_SIZE);
+		if (ret || !seg_sgt.sgl) {
+			if (!ret)
+				sg_free_table(&seg_sgt);
+			goto err;
+		}
+		sg_set_page(sg, sg_page(seg_sgt.sgl), TRB_SEGMENT_SIZE,
+			    offset_in_page(seg->trbs));
+		sg_free_table(&seg_sgt);
 		seg = seg->next;
 	}
 
-	if (sg_alloc_table_from_pages(sgt, pages, n_pages, 0, sz, GFP_KERNEL))
-		goto err;
-
-	kvfree(pages);
-
 	/*
 	 * Save first segment dma address to sg dma_address field for the sideband
 	 * client to have access to the IOVA of the ring.
@@ -69,7 +69,7 @@ xhci_ring_to_sgtable(struct xhci_sideband *sb, struct xhci_ring *ring)
 	return sgt;
 
 err:
-	kvfree(pages);
+	sg_free_table(sgt);
 	kfree(sgt);
 
 	return NULL;
-- 
2.43.0
