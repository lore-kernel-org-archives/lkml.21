Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542694;
	b=ZsatVvMgaoVn4vUqCRZ2O6HTm1uV4Z881SCFM4bUBFQkBOMxE9+1RCODM717XDUN+RQE
	 pbRlPkAQ4pQ/J+Qawir1fQboHOMMmDX39yjbIsjNRFqywN7sNG+932bVHzoMseeTCFHry
	 Xa+2BFfGp+E3YXeTL0g/DtVo3Sy9OfUPuziyKs+LH6mNE8vVo5QYjw/ueXBfxkHBpMhpX
	 yuqWLr93diMKPd243TIZ7PUra9fZd9+cJnDXVFA8gBPS6UMom11bz2eC1Qhau2azJpxdU
	 sxD34Ogl9V43p6ws5lOH096eO2pGy2SzLc3DJKuYxs4a8aSZrg31Z7KkC1TyUnAx7Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x0vNHaQwc5k2baOc5whgZJUfPt9RcNRr8ZtW9SMbAXE=;
	b=FbrxrigBPdvW3guBPri1wL3fGDwKmbVFdiT7JP2dmOKNL807EafADjD4SntBxb7aT3fj
	 CKQ8Ijt1GwzQwdi52xOQOiMU2xcc0npwcthkrkX/Kew2YVF51RewR/GQ024ZTzhR3AXHf
	 AjU2LjdPyTSwumIy8/qlbZJmKWTAIhIAme4n7mY3Ch9ClttPZTB0GAiMa/1XMb/ktRTYW
	 IoHnbpTMFUaCV2ktpU/qoiJbt1T1HS6+s811Cv2uY03OBJ451vB/+JcOuMldTNRA92lnE
	 4qSb4/hA3VHIRg9T1QFFrXjBaj1UIpD8HtVd+d7mjHmDwOfHiu9RWbzPHovMZ5pNRlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CSEX6s0Z;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90443606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:24:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90443606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CSEX6s0Z
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c84abcb549so916575f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:24:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797542692; x=1798147492; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x0vNHaQwc5k2baOc5whgZJUfPt9RcNRr8ZtW9SMbAXE=;
        b=CSEX6s0ZLK0GC3ch7m9wEzG0mC8zZ/ZzNghlB/c4dAe3vqsWMNydtkyzDDTCVSF/4a
         Z/5YNUv0p5EuG5T/0fraMnpNX+1tSCfNqPlXKhtoIM5V6++nPFYWwrlOq64Km6IkvlT6
         ZU+iqYlM6G4U/I7LPram1Ehbl6Hy1hjYBcGMJ0E7RJkMoxjNFyFgQpGshpflcY+pbcB5
         rQI8VWF+b6Z6EpiH78RwTUNzLDtqUKat/dmBu7R3nsyava94UokwoRIzjY2c5LjNAGaZ
         eiDlfqA1MLC45h5s7v5EFmfh8qFROHU2SIxWbUzuVcZnjuUsDAxJOA8fA0yCYyXQSsH1
         KBtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542692; x=1798147492;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x0vNHaQwc5k2baOc5whgZJUfPt9RcNRr8ZtW9SMbAXE=;
        b=USQWl6EW4RBRzp6wbJ9ul1DqU3dK0ATSYTPU5vpqoKor1jYvn9qzJIkMGM65Lravgo
         2P9FfZT0069sX79+XFrOhCQSQN5VF9r/QuaLFOeSut3xhAuHGmRYZpLvVyAdzHOCcGcg
         DCxCrfNRr5Y4ygd+pcoI79EN1hW/Q2kUrAFVpYnNbIsagZ3V1fEYMJ6lP9+DgiMt4Mkp
         mYFoV9kuH9n5mta/JVE9KB81wB4duXOQtd40JWxALqNbUHsaSWFPN/jsqGbysv+wSE44
         CX24EV1vmxrMhrmJUvLeb3F7whc2sxOfFOjTOU6JtDSUMmMdOxIbWvHeksUX3cDy/yxv
         j3XQ==
X-Forwarded-Encrypted: i=1; AL+hErHYWPXnWstc2wYrq0B2lHZrumGauxNkTfMH54jy+X309TFO2wAw3soTIFfbXIb3RLgT5LbMzjOxDHaEMFM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQIBtmFLUVnYos/8WDNf3Q5o71sJBiFfofsYBbNkr0Jpc+qgy3
	yF0LvdyOz+jKmam1o3OdIPoPePG5i0kx6l1MYnIodVy3uFEVTY3UjbJO
X-Gm-Gg: AZFdTZe+6wfHodER0xRzXa1Tvxo8rCdEOWrSDJ6v4bkE6JWnsPNfz1KThQ1x5/brxi5
	hASJmYDScSfwgl7i5GBIAx1im/Rk08dqP3woopImLZ64Qoo0jeTQUYFtJmx8ppPx4lFQVgelYYe
	mkpQG1cQ1Jz8SAS1WTKWTBMADdI6f/VopLSAxJ3sv759yhJtAM8o4E1kwAGdZ57B4Jg7DeVkbJF
	CZipePT7qQna4dSfMYPDtH6o6881WtdDZvmmzIQrdXYwrY7jD8CVzZPYcnze+u8rP7JFken83xl
	o3/JCZWdo1uSROQ4cUmzC1y4sfm0GCq0quN89+lE1djm65NC5AnTeCgW06mLeWpWQoeGAVa/okR
	Kf6x+O+3w69jRiU8lu8FYswFR1xOryncib++srXjrjbXEN6j/Z5Ov9sr0UQSn+EhDZvN9ruu3tP
	+sh26WQvtnXGobvaJfuNVdJ7z9E3F12zrrQKiK+/NlnFwdYfZ0yfEoMWiwrEOUeZs6xe2aWCnQm
	4Y9IpZ/6/1NAohuyIvvOz8pJeltnQWv+l9cMg0ZD/7OBsy8GUNLDpKcpvECffXjkF8lvhQDKTxO
	alIeG9JHWdRt7Pcu2at1dkuPyAmKR05pjHfmKRqsLXbTCCIDpURYs3ChDAvVj0Mh+eoW1LX8vsO
	Q3aEk
X-Received: by 2002:a05:6000:144b:b0:4ed:43d3:56df with SMTP id ffacd0b85a97d-4ed43d357f4mr442288f8f.20.1797542691433;
        Thu, 17 Dec 2026 13:24:51 -0800 (PST)
Received: from roman (213-225-8-27.nat.highway.a1.net. [213.225.8.27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ebec508575sm6981316f8f.5.2026.12.17.13.24.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:24:51 -0800 (PST)
From: Roman Stingler <roman.stingler@gmail.com>
To: Joerg Roedel <joro@8bytes.org>,
	iommu@lists.linux.dev
Cc: Robin Murphy <robin.murphy@arm.com>,
	Will Deacon <will@kernel.org>,
	linux-kernel@vger.kernel.org,
	Roman Stingler <roman.stingler@gmail.com>
Subject: [PATCH] iommu/dma: honor lazy TLB invalidation in dma_iova_destroy()
Date: Thu, 17 Dec 2026 22:24:41 +0100
Message-ID: <20261217212441.12268-1-roman.stingler@gmail.com>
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

The dma_iova_state API always does a synchronous iommu_iotlb_sync() in
dma_iova_unlink(), even when the domain is using DMA-FQ (lazy)
invalidation.  Unlike __iommu_dma_unmap(), which sets
iotlb_gather.queued from cookie->fq_domain and hands the range and its
freelist to queue_iova(), the dma_iova_state path never reaches the
flush queue.

Every dma_iova_destroy() on a DMA-FQ domain therefore still pays a
synchronous TLBI.  On arm-smmu-v3 with a slow CMD_SYNC this is
measurable: a 128 KiB NVMe read at QD1 spent ~170 us per I/O in the
completion handler, in dma_iova_destroy() -> arm_smmu_iotlb_sync() ->
arm_smmu_cmdq_issue_cmdlist(), limiting throughput to ~480 MiB/s while
the same device reaches ~4.4 GiB/s once the invalidation is deferred.

Make dma_iova_destroy() use the same path as __iommu_dma_unmap() when
the domain is DMA-FQ: set iotlb_gather.queued, skip the synchronous
sync, and pass the gather into iommu_dma_free_iova() so queue_iova()
defers the invalidation, the IOVA reuse and the freed page-table pages
together.  Standalone dma_iova_unlink() stays synchronous because the
IOVA remains owned by the caller and cannot be queued there.

Strict-mode behaviour is unchanged.

Tested on a Snapdragon X2 Elite laptop (arm-smmu-v3, PCIe Gen5 NVMe):
128 KiB QD1 read 478 -> 4352 MiB/s, clat median 194 -> 20 us, and a
full kernel compile stays AER-clean in DMA-FQ mode.

Signed-off-by: Roman Stingler <roman.stingler@gmail.com>
---
 drivers/iommu/dma-iommu.c | 51 ++++++++++++++++++++++++++++++---------
 1 file changed, 39 insertions(+), 12 deletions(-)

diff --git a/drivers/iommu/dma-iommu.c b/drivers/iommu/dma-iommu.c
index 78742aeba932..c86d9e7dc79c 100644
--- a/drivers/iommu/dma-iommu.c
+++ b/drivers/iommu/dma-iommu.c
@@ -1869,7 +1869,8 @@ EXPORT_SYMBOL_GPL(dma_iova_try_alloc);
  * which unlinks all ranges and frees the IOVA space in a single efficient
  * operation.
  */
-void dma_iova_free(struct device *dev, struct dma_iova_state *state)
+static void __dma_iova_free(struct device *dev, struct dma_iova_state *state,
+		struct iommu_iotlb_gather *gather)
 {
 	struct iommu_domain *domain = iommu_get_dma_domain(dev);
 	struct iommu_dma_cookie *cookie = domain->iova_cookie;
@@ -1878,7 +1879,12 @@ void dma_iova_free(struct device *dev, struct dma_iova_state *state)
 	size_t size = dma_iova_size(state);
 
 	iommu_dma_free_iova(domain, state->addr - iova_start_pad,
-			iova_align(iovad, size + iova_start_pad), NULL);
+			iova_align(iovad, size + iova_start_pad), gather);
+}
+
+void dma_iova_free(struct device *dev, struct dma_iova_state *state)
+{
+	__dma_iova_free(dev, state, NULL);
 }
 EXPORT_SYMBOL_GPL(dma_iova_free);
 
@@ -2108,16 +2114,16 @@ static void iommu_dma_iova_unlink_range_slow(struct device *dev,
  *
  * Unlink a range of IOVA space for the given IOVA state.
  */
-void dma_iova_unlink(struct device *dev, struct dma_iova_state *state,
+static void __dma_iova_unlink(struct device *dev, struct dma_iova_state *state,
 		size_t offset, size_t size, enum dma_data_direction dir,
-		unsigned long attrs)
+		unsigned long attrs, bool defer,
+		struct iommu_iotlb_gather *iotlb_gather)
 {
 	struct iommu_domain *domain = iommu_get_dma_domain(dev);
 	struct iommu_dma_cookie *cookie = domain->iova_cookie;
 	struct iova_domain *iovad = &cookie->iovad;
 	dma_addr_t addr = state->addr + offset;
 	size_t iova_start_pad = iova_offset(iovad, addr);
-	struct iommu_iotlb_gather iotlb_gather;
 	size_t unmapped;
 
 	if ((state->__size & DMA_IOVA_USE_SWIOTLB) ||
@@ -2125,14 +2131,27 @@ void dma_iova_unlink(struct device *dev, struct dma_iova_state *state,
 	     !(attrs & (DMA_ATTR_SKIP_CPU_SYNC | DMA_ATTR_MMIO))))
 		iommu_dma_iova_unlink_range_slow(dev, addr, size, dir, attrs);
 
-	iommu_iotlb_gather_init(&iotlb_gather);
+	iommu_iotlb_gather_init(iotlb_gather);
+	if (defer)
+		iotlb_gather->queued = READ_ONCE(cookie->fq_domain);
 
 	size = iova_align(iovad, size + iova_start_pad);
 	addr -= iova_start_pad;
-	unmapped = iommu_unmap_fast(domain, addr, size, &iotlb_gather);
+	unmapped = iommu_unmap_fast(domain, addr, size, iotlb_gather);
 	WARN_ON(unmapped != size);
 
-	iommu_iotlb_sync(domain, &iotlb_gather);
+	if (!iotlb_gather->queued)
+		iommu_iotlb_sync(domain, iotlb_gather);
+}
+
+void dma_iova_unlink(struct device *dev, struct dma_iova_state *state,
+		size_t offset, size_t size, enum dma_data_direction dir,
+		unsigned long attrs)
+{
+	struct iommu_iotlb_gather iotlb_gather;
+
+	__dma_iova_unlink(dev, state, offset, size, dir, attrs, false,
+			  &iotlb_gather);
 }
 EXPORT_SYMBOL_GPL(dma_iova_unlink);
 
@@ -2152,14 +2171,22 @@ void dma_iova_destroy(struct device *dev, struct dma_iova_state *state,
 		size_t mapped_len, enum dma_data_direction dir,
 		unsigned long attrs)
 {
+	struct iommu_iotlb_gather iotlb_gather;
+
 	if (mapped_len)
-		dma_iova_unlink(dev, state, 0, mapped_len, dir, attrs);
+		__dma_iova_unlink(dev, state, 0, mapped_len, dir, attrs, true,
+				  &iotlb_gather);
+	else
+		iommu_iotlb_gather_init(&iotlb_gather);
 
 	/*
-	 * We can be here if the first call to dma_iova_link() failed and
-	 * there is nothing to unlink, so let's be more clear.
+	 * With DMA-FQ (lazy) invalidation the unmapped range, the freed page
+	 * table pages in @iotlb_gather.freelist and the IOVA range itself are
+	 * handed to the flush queue, so none of them can be reused before the
+	 * deferred invalidation is flushed.  In strict mode @queued is false
+	 * and the IOVA is freed immediately.
 	 */
-	dma_iova_free(dev, state);
+	__dma_iova_free(dev, state, &iotlb_gather);
 }
 EXPORT_SYMBOL_GPL(dma_iova_destroy);
 
-- 
2.56.1

