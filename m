Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225619;
	b=mDGaY3P4Mf/e61TvGLr3UtKcRFpQbbE9MYoG0Ph7FAOL35qQHcFMPLYFSUuHWxpbDqIY
	 n0atY4wKweEkgZZijiBYnuxNJDTqsqdKJSj5ilKCRAokEBgHH5NXNGtdRddb/BBioF+88
	 YInlCX3fxxEXyU0y9J/kOYX7k7Lip0K9eAzfzj6zXs7P27+1Nxx8gMuv67oQsdtuHSE9C
	 /3YOaaa65asC7DclKuFldkBuIgRIy1qJZC51iib4uwHHWv1/gxKQFu3NXRfc9tRhXlTHU
	 3pvjXYZQETVnpcAeDTnVPMrhxZF2Nm1N4izu3StBheZRuWzjScuUAJHxBPupT3cV4tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sxdNkw0hlWFrhPBFZNxpTCoPqqqTDLS4aG3WapohKrk=;
	b=ujUm+92K8xAo2PyowI8Ip4RyHohfgkEqL4JUJgufuSmgPAFK3HWq2bKzRmBp5ucO+axx
	 EckBrVcvl6slrdcDzplX8Ml4spMzffzq+vtlgMv797kWq3v1Hj2sLfqbXCszvTt6gfvAz
	 hHlgiFIhkekm4xf6MlftLm5wf3KvRkERkgNdJ8+nM4+dE8lpEVAi/9lyZ7/MqELhO/dML
	 OpexObKVHkFLsmO5vUUd6UrcWdPbFy3vsWox0Jibf8CLBVWaQ333dofozkEtgQT+Dxx4f
	 fQNXffEwVpWfs9gKoNu8czXPNNSAX8VEfpCbt9wq+DEWisJdzKnM9IHd00RaMPrxIiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=H7joOv2p;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9250606A684
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9250606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=H7joOv2p
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso8841447a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 07:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796225618; x=1796830418; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sxdNkw0hlWFrhPBFZNxpTCoPqqqTDLS4aG3WapohKrk=;
        b=H7joOv2pi1mIBAxe09DFJzG102V1u7YtxW9LSuY6GrHGYsIy9MnzktVyX9E2h4xTIC
         GAmphROTklRU75ux0Q7OsYevgcFimRP71FE4igT6/1JT6DtoFUpRe53B8JBKrBLCFipO
         3/58Ykzikk2upTUuJdfxqM80+MjeSsZzNnI88NeGEwsQ8QD2gIJG0zMtFgDu0/XIchRW
         e/Ar9q8wL7PFhD+joJi2/1Wj8Nnc6cX469Z3qCwr3ttAQoG3udkzkt8hr9ArAeUnip6X
         hWvpWJsMtEWTtwLg1wzNN79WWjAesZySIaHFN5orWMZ8sguf1Mc8t6pBdEHHi3Ky0crL
         pkNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225618; x=1796830418;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sxdNkw0hlWFrhPBFZNxpTCoPqqqTDLS4aG3WapohKrk=;
        b=awxNzYRHR+HJeW6xaAZJwoO5WQJo9+Z6b2FOCMEl7xWkQg6SWH3iSvwXTBto6N4eEj
         Ou+ngVfS1dwcLdYs40HUHK7k+SBBjKu0D2fjT2bmHtCaNwPW2CYfnY7fu60Bqe3pVahW
         COv4Z+qu96FSAhpbw543TxU7INZW8sDY3hc9oJ3ECp2Ke7TGg1HYQMcwOJjl2r/fGADa
         A6vs9cfF9yiaGyFkY3YaftXzVlFBlN5GdcOXKhR61unzI/P0Uc4dI5l5B6utLW5+ArIT
         9K8ZzxLDVJjjbZcHbRCCAHscbqC3EiSUmjjsQssPhZO5hPFEuiDTSRGLV09Ko9xdMw5f
         1hgw==
X-Forwarded-Encrypted: i=1; AL+hErEnTNEkrsbGexcfXzqe4Ypqe1C8c8ZvUCsNd0jusQmO61GBqOVeeaXTUCN4/TpHNZS9qDrmv4QJSoE0ZWw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8lnWCWGEZd6VUGyBUvKB4xApZgVap/pllCFw8KLiYyfutMg+Pd
	KTK2ms2FeMMWvH8Oc1zTi+nyewuQzqaeXn+2cEa7iNyjUE7irS4KIcwx6K7xVi2hfbk/CbNu8lJ
	z+aRG
X-Gm-Gg: AZFdTZdkpX61zaIdQSa87UNflUbFQda9w4sCzyU8JjtKY7T5auaBI4ETorw/FOo2oj+
	S9tQz/Jdx41nFfIwCn1zEC9zAoYdVogesFw5aZSVxBkDzy/dn6VADkzdwvraNHW1LXV+ZTKxZEL
	DWNYBhkxZSNqnhpARFOP70HH713GhnD4l7y4KSbqEDzeInXvUv5/025Uemnr0uQYsJRbemeE+Vk
	ldWF7fRfKk3uUvZWBBYz12dB/FQzr+orPakPNCYCCiu9F9sDF0w/muQySVU25AX+SLr3eWUK1px
	TZW626bnjizEy4G3Y9UlrYgv51qLgM41weW0ZLiuzsya9Vqo25Kka40k3lQ3S1X1xOpSqug+v4O
	0/AD+k3Hi1YnrhXRz69g9rMXsXbQoSj7c7d4XSKHPGSogsKBxJRQebZvXyZTjLm8E7c2y1q/YB2
	zcGymFBQw6BjZSaTh4d0V2YCae6ULDYZatcgXmaJkAdfOFF3g/kzOEyyrNj3GikrsjVnpu5trk5
	oPVDN/rGUWl1WhAqmlzA03ruGsTkGUTlipW9PvgfzZpuO9P0smjTp6HvtRNcPRJGj7KIEf02Xpc
	V3lZ/hTWnsFHAUWLeR2N2Cw+flzlARPUhE6lZaz8lH0=
X-Received: by 2002:a17:903:1a68:b0:2ed:21fb:e764 with SMTP id d9443c01a7336-2f03f0fdad2mr450224415ad.16.1796225618098;
        Wed, 02 Dec 2026 07:33:38 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:58::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c1a69sm198761275ad.18.2026.12.02.07.33.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:33:37 -0800 (PST)
From: Joe Damato <joe@dama.to>
To: Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: Joe Damato <joe@dama.to>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] iommu/dma: Skip iova_to_phys() on unmap when unneeded
Date: Wed,  2 Dec 2026 07:33:24 -0800
Message-ID: <20261202153325.2819538-1-joe@dama.to>
X-Mailer: git-send-email 2.53.1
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

iommu_dma_unmap_phys() looks up the physical address of every mapping
with iommu_iova_to_phys() before unmapping it.

This is unneeded for a coherent device that does not use a swiotlb.
Skipping this saves a page table walk.

iommu_dma_sync_single_for_cpu() already skips the walk for these
devices, so do the same in iommu_dma_unmap_phys().

For these devices the WARN_ON(!phys) is no longer reached, so unmapping
an IOVA that is not mapped no longer warns there. CONFIG_DMA_API_DEBUG
still catches this class of driver bug.

Signed-off-by: Joe Damato <joe@dama.to>
---
v2:
  - Squash into one patch and drop the helper; open-code the condition
    as Robin suggested.
  - Rebase on iommu/core.

v1: https://lore.kernel.org/20261106175745.3362057-1-joe@dama.to/

Measured on prod hosts serving TX heavy network traffic, which unmaps TX
buffers on completion:

  - Intel Xeon Gold 6138 (Skylake), VT-d: iova_to_phys() on unmap was
    119-143 ns per TX packet (~0.5% of busy CPU) before, 0 after.
  - AMD EPYC 9334 (Genoa), AMD IOMMU: ~10 ns per TX packet (~0.1% of busy
    CPU) before, 0 after.

 drivers/iommu/dma-iommu.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/dma-iommu.c b/drivers/iommu/dma-iommu.c
index 7c5abb77f4d6..80448fe533bf 100644
--- a/drivers/iommu/dma-iommu.c
+++ b/drivers/iommu/dma-iommu.c
@@ -1256,7 +1256,8 @@ void iommu_dma_unmap_phys(struct device *dev, dma_addr_t dma_handle,
 {
 	phys_addr_t phys;
 
-	if (attrs & (DMA_ATTR_MMIO | DMA_ATTR_REQUIRE_COHERENT)) {
+	if ((attrs & (DMA_ATTR_MMIO | DMA_ATTR_REQUIRE_COHERENT)) ||
+	    (dev_is_dma_coherent(dev) && !dev_use_swiotlb(dev, size, dir))) {
 		__iommu_dma_unmap(dev, dma_handle, size);
 		return;
 	}

base-commit: a0aa8306adbb522f3f2a26393cc1e12a1836f084
-- 
2.53.1-Meta

