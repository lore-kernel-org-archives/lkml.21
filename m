Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047687;
	b=Xk94XWzB1PmW4D2+4JBYs8KVh2M65alUbUAwaNK7BA27TZStjIFxwUY+C0Ac+XgYmEGG
	 b/5b7rvisEovBQ3kxrNat+bn1uqiJ0DAsFvk+j1DyadJvR58CSwb4LRI8bI5c3U3877xQ
	 ZV9CqNWzYUKQ8R1QDDMg7z6MpwWUtOr5uSm5uwLO6tDcOZCbHX8pwLN3HvzlRcMZT8oFM
	 q8UADdpDjDbo68RaKhtVzYXDSH7yTcNwdqDONUO68YrGncHyTsC+At2xFRy6+D/RBdpD0
	 FqSjJOGGygpHL/2DGnfbgXSyk8j76k4ThldBs+PaDe+oHgA+13WXDclqlmvlmGQy5gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nWX7L/vfq2Rytf3WSE6YN/dbqkwF6VmwKsZCDPEzGug=;
	b=zKWT8YMHXbkkQt59yfSpe78ogsY+noNSCbM42kJT0mmV6hA/0XMRtkrH0OXpCJI85a7G
	 8LV2PW//xyPPRZKA2A764vsx/9/i71hRFGWo8N3JFB2rbxVU4Hnx8Bb2vjNvNzExw82Om
	 Wz8WBFsLCCHBmaTooch2AaP/Lx2axhJgndShNC7IpLURzvZo4/pH6OouLAIfNZSs7FuF4
	 RV4JmGtFsYAtWBOTHIt3bHp9QzKKpHE787Kc3Poc6Fnu2erX/GbguuCwgS9KedXQS0AiN
	 OtVMM5A21qJZ+ZeypzIrpRDuSAdH8CWWyweur1EVQazlVOq9IGcjrDMWr6iw5Q6fEXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X6wmFk0C;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5876B606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 03:54:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5876B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X6wmFk0C
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f066274caeso10678365ad.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:54:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797047687; x=1797652487; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nWX7L/vfq2Rytf3WSE6YN/dbqkwF6VmwKsZCDPEzGug=;
        b=X6wmFk0C8eY98ugUCP8dcnkw43eKfWPoBjOb9gxASwFfSldwwA9EwtHtbmPWZnk5wc
         XET/AJcFuL38GmQnqaz+c+Hq1eFCMBf4lyWo3EF4BFuU63vKzEFga9tOBt29rGUbJx/S
         wRfY8haPnII6zpdpobiUdrDRjXMo/kD8Tg1bDfZVCiAmlhkJpBtDAWVZyJ153g8tiMNi
         rSDqIKYdAAL5cu2BDotFbwCYogbs76JlSG0FYW1gLz7TLsW04FAiZjK15dIekg32NdfW
         In60wEN1gGmDAY8e0Zije3Iuyf5lA70+wZK8DvSFRq9l8vn1LxHmjcwOrazlzSvvfvHP
         rJtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797047687; x=1797652487;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nWX7L/vfq2Rytf3WSE6YN/dbqkwF6VmwKsZCDPEzGug=;
        b=oFOKyqNZpQem6X2l+AFkON9e2dE3xPGRCzZYtrm0+jAN2u5WoAudvP88PoDfy1VACE
         vxqxu6RxzsjU4W9oRWLK9C+cD06l33ilJgJbDI97YeJSZzgu8LJk4UFn2QnwjFOwePR2
         S2jn4tR7v0W8CNTBb9ObDFA76NtKkQhCdW4UnHG8GbtyTOcU2c8tNq4hjORtLhDJaAei
         +t4xbrpAD1BSRuinp3ZiTm1LkeQZtAKHoX/CF/ZooHDMkpGK36nJlNEOfmvBDQhcIRUG
         Hwp1n3tu0BX2/2FZ5Yd0mk4qEejGUxpzYMlCnWs/IvaCuXIHk1ZM/J3UXOR1PM2EArnk
         j7Cg==
X-Forwarded-Encrypted: i=1; AL+hErEGkBIgUnd9Eq6C1IkIJfGGYGOQyh5bk3onet95bpOTbYYYl1FmfvrV9t+/1YjjO1Z7xtYBaJXy7m0et0w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnXmfupH0IsdZwuXFz3AW8IZaSK6aiW48Ju98ToHiNyuyo0BZg
	ee022riPN9F0DRjzMocumimSnSJ7K8tvR9wXhj94ZsFJEYM7sdcPXwKT
X-Gm-Gg: AZFdTZfwG6GndLN5M3KjjGHYVUp+Tx3E06B11LPW0/GypcvcJtTLHDpyzq/96bx/eKn
	zRQjbJ7sDT2izLfrnF3j+pTn5FchgnCahY2gTgQoEPI21VGJ0ysGYYJP8n2cluU+wXh+6diPg6O
	QlgnH7O9/JTMm2KZQGR4r8P/WNaSTULot05Ovx4DG7WTUvGQ09sWH1kAyycGPhEBNuZswTYFjyt
	+f0qGihdkT+ZaM0KVzxF5RdgpUbmEAPTPBQI1F35pidqdvAHpZZLK6DOTNEB2Pdn0K3y5Ks2O2Z
	5mSzO8lbvdVEDASXd3Bsvm3ptuayHtOyeQ5yfoMVI4ph0sSg1ojxjaRvhJFIzY9nEknRd7ui+R1
	Uxb8JYSPdORfZCxhvdwaYRqe1VZ4z9fXFjrfUpVmLXJvaZHr9qV6LHk+UCku+yqXQoQ5W17k8IK
	3cYm/O673iCLY2NDGoQdUQNCTgmV5IbTZYAkkOG86NJfOteYzFgK3krRZEAA/iWQMSxIFm2fo7e
	JYBV+rniPom2Klcr9UyxxwN6WVhUlLH0GWWKsdZOIYLdI43APKEOa4iynaHp/rgIM2h86VSy9hc
	3b1swBeA4hPFO/J/rhijBr/15Li0cStlH8p0IvEBsNE=
X-Received: by 2002:a17:902:7890:b0:2f3:fee2:53dc with SMTP id d9443c01a7336-2f47b7e94famr32008735ad.13.1797047686778;
        Fri, 11 Dec 2026 19:54:46 -0800 (PST)
Received: from localhost.localdomain ([114.203.237.180])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9760e5sm30209655ad.12.2026.12.11.19.54.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:54:46 -0800 (PST)
From: Young-Jun Hong <nirvanahyj@gmail.com>
To: 
Cc: Young-Jun Hong <nirvanah@nirvanahyj.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Joerg Roedel <jroedel@suse.de>,
	iommu@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] iommu/exynos: Unmap freed LV2 tables in lv1set_section()
Date: Sat, 12 Dec 2026 12:54:35 +0900
Message-ID: <20261212035442.4048322-1-nirvanahyj@gmail.com>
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

From: Young-Jun Hong <nirvanah@nirvanahyj.com>

alloc_lv2entry() maps newly allocated LV2 tables with
dma_map_single(), and exynos_iommu_domain_free() unmaps them before
freeing the memory.

However, lv1set_section() can free an empty LV2 table when replacing it
with a 1 MiB section mapping, but does so without first calling
dma_unmap_single(). This leaves a stale DMA mapping behind.

The freed memory can later be reused for another LV2 table and mapped
again, resulting in duplicate DMA mapping state for the same address.
With CONFIG_DMA_API_DEBUG enabled, this shows up as warnings such as:

  device driver tries to sync DMA memory it has not allocated

On Exynos5422 this warning was repeatedly observed during GSC buffer
allocation tests. Tracing showed that the same LV2 table memory was
mapped, freed without unmapping in lv1set_section(), and then reused
for a different IOVA.

The current ARM dma-direct implementation does not perform cache
maintenance for DMA_TO_DEVICE unmaps, so no functional corruption was
observed. However, the missing dma_unmap_single() violates DMA API
lifetime rules and leaks DMA mapping state.

In GSC conversion tests, the warning count dropped from 240 to 0 after
adding the missing unmap. A debug kernel with DMA_API_DEBUG enabled
reported no DMA API errors, and the same test workload also completed
successfully on a production-configuration kernel.

Fix this by unmapping the LV2 table before freeing it.

The code and this changelog were generated with Claude Code (Anthropic),
a coding assistant; I designed the experiments, reviewed the generated
changes, and verified the results on hardware.

Fixes: 5e3435eb7e1d ("iommu/exynos: Remove ARM-specific cache flush interface")
Signed-off-by: Young-Jun Hong <nirvanah@nirvanahyj.com>
---
 drivers/iommu/exynos-iommu.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iommu/exynos-iommu.c b/drivers/iommu/exynos-iommu.c
index 0bca3662fdc2..0d2e2a7986bb 100644
--- a/drivers/iommu/exynos-iommu.c
+++ b/drivers/iommu/exynos-iommu.c
@@ -1182,6 +1182,8 @@ static int lv1set_section(struct exynos_iommu_domain *domain,
 			return -EADDRINUSE;
 		}
 
+		dma_unmap_single(dma_dev, lv2table_base(sent), LV2TABLE_SIZE,
+				 DMA_TO_DEVICE);
 		kmem_cache_free(lv2table_kmem_cache, page_entry(sent, 0));
 		*pgcnt = 0;
 	}
-- 
2.47.3

