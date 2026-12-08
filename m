Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751176;
	b=L3hZzDoo8xcfvyPpPvTbn7x42K/6jPF5d8dtZdqvpbTy71doHdo+zGEd+38tXaclQX54
	 oVObAGg1Bj5zzCqrskLZwb/KbzkjfU7vzQLef2HILVyZLHPy1SEwcM4nxCRrkMF0UhF86
	 F8m/cMxVYu2cZ60P27FBGglKUwrhi8aCyxHLqCgqWJ6PKGpChqjWELHeMfMpq3YqodGJY
	 qfzRJJb+tG+kABucbUhN4zxhxAp++rMOf2kpy/dniB+y+cQ2YZi+EtiJihyixkI604Ns+
	 RJMyRzdDOfdMUiI4wdlSRaIy6o+tPk/whrQ/V1FuMV0QIvBQvYULARdp2prFBY5dhTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=GQdg0aX+9MNimsshYQnD/3Ajlmx0AhJhziz6sEz/fQg=;
	b=sLziMoDRucKGQeZi06s13brVi/nzx/j/tMg+2h1EOzwJ4nPtdxL9GJ86iwnRcM9PvY3w
	 KVRGETtdSvkn2az+OsKwrXmRfRswEQZhqfYRHcetRqmIuvlfXLZ5txV0h89Wk/FU87fZA
	 hqkDfKGkGT5oMshE0ouf5hDGs6NSDJGXPfEqbMVsJhV+P1K4mbPOIXGDeyxgzwKgha6LB
	 A8Y6hLkA08o1y9Ex47dExbBtL5MbX4dYxztJ52w+riwM5sNNL/rW2GU61wiCv8SI/irvm
	 BhrpjXk2bZ2Q8rYcEt1dp7O45rhJ43bzp50QPfbQGMcUrir8C38wTWNmlpP7iLvvagQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZLLh3oG7;
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E278E606A681
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:32:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E278E606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZLLh3oG7
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a1f03f2e8aso36687965e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:32:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796751174; x=1797355974; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GQdg0aX+9MNimsshYQnD/3Ajlmx0AhJhziz6sEz/fQg=;
        b=ZLLh3oG79iWedm1Quc+AiLrBnCo8ZS29j6rB/4K65qeQK4PzDCe7aRl8Hv2JFZTVCk
         lMJcLKcJYBWVhdvZbPkR3MLBa4oUHyjPz6ty67yY8hyLJrH00XTZ30SQs8Bm6msOLPv+
         whbI99hFckfjIyP5WgUm7bAwm4xRg+V0bOc9dF1VwF6fySrTKs6REMJYXgxZLgnK1AmG
         IhBXcEdIqcYwb3b6k4HClCgSJcBXtMb9regoME1JbVMWejWIu9tDiJqzf9+h4hdizAY4
         VCymztaZ6tR1Qp9rwZYkKo7AitMdsmEkMzSRhddljx7Hq7tlza/Ale/DI+0APYhj2h63
         K06A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751174; x=1797355974;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GQdg0aX+9MNimsshYQnD/3Ajlmx0AhJhziz6sEz/fQg=;
        b=RQJUNfyCokyUd8uBlT/l1BRGDWCvEi01thVFVRh2FLZ0dMCtNIjGQoX8y9MthSEUA8
         k8mVkJBlGpm2dyJXfrLxmLwj0V457yicjwEZZS4kJVOJgIM8FMc5mINOOyRKU6yxXQHi
         1553F1RwUMmQ0Zs7TBAeOsX/UNsc5rOx2BX82kt4lasVA139C9k9P2Aecn8IrnJa+9an
         TolmxvRTNbnLEiFnguiZR2vAo9NhZl1k1Pdt2eBp1tHfhiSP2hforgJF3xtenrGAlXsc
         +HNgXzYSYs7WZG47TLf3KTPdHK5xI38s2uUquV5JoRI9vN19YNhklMMHRltSox8tRcOa
         Ehjw==
X-Forwarded-Encrypted: i=1; AL+hErEEbo2EHRvUathFGkDG0b5n1MEbfl/j5kXZRljczhHh7Qx6GB9XflTKkSd460YNrM5tB47SnEqsE+dZ7DI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kXbsvg5BQ54AHr4mVwKuXxgVuYfOGJeqtLtJ+Kk7qC2NioCAn
	cT4X5Ow1B970IF1BcsoQmNBPDpbyVtW37nVy0ccLbjXi/CIaXRJpaf97iFoE1m0gmbw3KIZGAKp
	ilq3F3lvVCF0LUg==
X-Received: from wmgi21.prod.google.com ([2002:a05:600c:2d95:b0:4bb:7ad9:3047])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:4e55:b0:4b8:4af2:88b3 with SMTP id 5b1f17b1804b1-4bc0ed3d200mr379975e9.22.1796751174244;
 Tue, 08 Dec 2026 09:32:54 -0800 (PST)
Date: Tue,  8 Dec 2026 17:32:45 +0000
In-Reply-To: <20261208173247.2014377-1-smostafa@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208173247.2014377-1-smostafa@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208173247.2014377-3-smostafa@google.com>
Subject: [PATCH v3 2/3] iommu: debug-pagealloc: Fix mappings starting at phys 0
From: Mostafa Saleh <smostafa@google.com>
To: iommu@lists.linux.dev, linux-kernel@vger.kernel.org
Cc: joro@8bytes.org, will@kernel.org, robin.murphy@arm.com, 
	Mostafa Saleh <smostafa@google.com>
Content-Type: text/plain; charset="UTF-8"

__iommu_debug_map() warns and counts nothing when phys is 0, but unmap
only skips the page that iommu_iova_to_phys() reports as 0 and
decrements the others,
Unmapping a multi-page mapping that starts at physical address 0
therefore underflows every other page.

Drop the warning and skip only that page, as unmap does.

Fixes: 7e84593795b3 ("iommu: debug-pagealloc: Track IOMMU pages")
Signed-off-by: Mostafa Saleh <smostafa@google.com>
---
 drivers/iommu/iommu-debug-pagealloc.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/iommu-debug-pagealloc.c b/drivers/iommu/iommu-debug-pagealloc.c
index 5faf53aa29f9..348fc4c57ed2 100644
--- a/drivers/iommu/iommu-debug-pagealloc.c
+++ b/drivers/iommu/iommu-debug-pagealloc.c
@@ -102,11 +102,16 @@ void __iommu_debug_map(struct iommu_domain *domain, phys_addr_t phys, size_t siz
 	phys_addr_t end;
 	size_t page_size = iommu_debug_page_size(domain);
 
-	if (!size || WARN_ON(!phys || check_add_overflow(phys, size - 1, &end)))
+	if (!size || WARN_ON(check_add_overflow(phys, size - 1, &end)))
 		return;
 
-	for (off = 0 ; off < size ; off += page_size)
+	for (off = 0 ; off < size ; off += page_size) {
+		/* Unmap cannot tell PA 0 from an unmapped IOVA */
+		if (!(phys + off))
+			continue;
+
 		iommu_debug_inc_page(phys + off);
+	}
 }
 
 static void __iommu_debug_update_iova(struct iommu_domain *domain,
-- 
2.56.1.987.g2ec0ab4260-goog

