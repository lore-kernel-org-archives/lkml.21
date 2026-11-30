Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057249;
	b=cASZAB4ZVnd1dSzkLZhxM9f849tUHvlnY3swPJ0X7sIHVXFTf5elZleJwWT5wr0mhtJ7
	 UzD8oxeaKW/CNEMwZsScxyJ29PA9RDM3UX+ls33sRGcHiDURIC/4qq1q2JsA7ThG1mdgW
	 hBweeCs9FSBmyD7r0tZdxtTuO7khmRdic2UoMwrSTKFFugcz1kO/W/bPIlfAST9h8XeTd
	 fZfmpGVZ2ihDBblkevLQmCBurXO7emvWIm+RRVqQAQCPSLHpsG+5WYUtokPMU0mFqwe0C
	 yki9BkKuChwjKqA/n6ZFtTrcKr1nfH0Jn9cEbll3Ne1U9+4+tUFfC91bUCnas6Xg+KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=aCO+bJmr8j0UEAL0LkY9dP5BwV3nX4wHMPiE/H5tDkM=;
	b=ZqnbQ6C/OQRHfV5ktbwkd0v6OD56WTTuxinDpMOSDPDC4MsSE6tMrsFcgjszH5SAiWMa
	 OXkpCqAKA14hAFDU6Gx2FXPl+K+YJWHVHXkdN4/caqEJFbHlUg04jN4w+GRqZq/rwE4gd
	 MsIivQVbLRoCqnUGU7IvBCsGfYhJjRkgk2mQDfqlFT6AHdXxwccXF2JT/Uy1lgPrjZFUk
	 d13KmtUJkOFEeMZ7acW/QYmoUJ7x4dBWsE6zCiSpSiq15Fm60BvuN+jW322dMB2oPHImx
	 SdGabZnw1et0Ixq7Gu08805WgYGeCh8vxMRv18e/NeZzBMi+Jtpig2JY5x/nuh3OuCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n6YEq8or;
	arc=none smtp.remote-ip=209.85.218.70
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AFE6606A33E
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:47:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AFE6606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n6YEq8or
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c50657eaef0so898821066b.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:47:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796057248; x=1796662048; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aCO+bJmr8j0UEAL0LkY9dP5BwV3nX4wHMPiE/H5tDkM=;
        b=n6YEq8orOslwnDJDZUgRdNE6GGzWBxt85ZOd21NNWIbnhXrXTvSoDvx7zE5LkCHt/0
         X7Cwsv8ywtw1ro038W4COGbBjx/LpByp8rvi4uxD07YbMnTPDz/wxlO3KGK0C0TchxG1
         ksCmddTea0NJ7+DD2oxovlm/JM26S9X9FWstytTSVpdzP3jSflRND7wPe0emAJd+Hwth
         goGtmcWFnaq/WmQ6suSmu8euwwngYDs5exUU4aG5zYNZQN8N3fmvEzrZNwHCOgYkRHO9
         7JsfqocY3DU3XNl1/OBIB41P2vsNpAu0jn6TZWlAG9nXOXbCGqnJGt6zdpV+ciDhKxlw
         wBPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057248; x=1796662048;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aCO+bJmr8j0UEAL0LkY9dP5BwV3nX4wHMPiE/H5tDkM=;
        b=O7krkcixi0BD1l6QP2mKdnnQVazyAscsz1Zem68aLfanqtrIehjXJO7Hs+DMGeL/gt
         V1X0qOImxryH0Caem0s6vAzJTRC/WZH6v7k3rHf6NXt5egJqOrqaM89KJSuiKnEcDklX
         zVAc296V+Lun/qgyFvvEYo9u+BkLjiuJAFbBeIV9H+ZMt3YAUCBldENRBC/fpNHUaUZX
         NAsALHpGozSgKeX148hcjmGu+wnkxEknuO6hRTBY60uz2n+6Idhq/VXXOYIRMnkAfqt6
         mnVH/cc7ggKm/kxIfyn0Ep2FPz3HQTbK7apC9w5REjZhzpXX9XhRp3mzl5OkHuP1tc74
         aPlg==
X-Forwarded-Encrypted: i=1; AL+hErGss9RENnEUDHmYk4zrxY/dPp0EMVRXBKwcy11fYICYBenW673NH/nAulJnXAtGJC8w9xRhK20dHqMYvzU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/CQrDx4g+Cz3G/foK/cQUkcJomDRS8jPUwkbGSgdmVzLE9fra
	a2vkR7I+geVCi3Mk21bbWNlmIxp8w02Ig+sJXGvcYaTFbqokPFCGd4AoX8NClKMQmpB7ELg+39F
	YAfRM9I0se1ZnjQ==
X-Received: from ejry3.prod.google.com ([2002:a17:906:68c3:b0:c2e:6db9:ce02])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:9283:b0:c51:b3bf:14da with SMTP id a640c23a62f3a-c51b3bf1f93mr1381977366b.39.1796057247587;
 Mon, 30 Nov 2026 08:47:27 -0800 (PST)
Date: Mon, 30 Nov 2026 16:46:28 +0000
In-Reply-To: <20261130164628.3170884-1-smostafa@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130164628.3170884-1-smostafa@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130164628.3170884-3-smostafa@google.com>
Subject: [PATCH 2/2] iommu: debug-pagealloc: Fix mappings starting at phys 0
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

Physical address 0 is a valid target. Drop the warning and skip only
that page, as unmap does.

Fixes: 7e84593795b3 ("iommu: debug-pagealloc: Track IOMMU pages")
Signed-off-by: Mostafa Saleh <smostafa@google.com>
---
 drivers/iommu/iommu-debug-pagealloc.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/iommu-debug-pagealloc.c b/drivers/iommu/iommu-debug-pagealloc.c
index fb6e06d42102..24397eecd6cc 100644
--- a/drivers/iommu/iommu-debug-pagealloc.c
+++ b/drivers/iommu/iommu-debug-pagealloc.c
@@ -102,11 +102,16 @@ void __iommu_debug_map(struct iommu_domain *domain, phys_addr_t phys, size_t siz
 	phys_addr_t end;
 	size_t page_size = iommu_debug_page_size(domain);
 
-	if (WARN_ON(!phys || check_add_overflow(phys, size, &end)))
+	if (WARN_ON(check_add_overflow(phys, size, &end)))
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
2.56.1.839.g22a8290db9-goog

