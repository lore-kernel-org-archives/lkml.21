Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970834;
	b=ai84kY5oB7BKQhiy7wmL7u8Ly9CJl5aUjMfw2WgCKZVyn+PUZRRX6LornsOGWBv1Tz9E
	 AI4cs5ChIU2vh+RGarmoVaeO4Wsfb6Cq4v0+tsib3YCSj/TjkO072J3h56C3F5zJGawik
	 pNPiAAbEDK3BtuMJ9xm6MOrKNVlB4gZriVS7rvfuird3NIXoj7lHVEYUpOTQrwbRXNBxt
	 VhgOBvzTs3+B8uoEj6Mpr/FdWbg5XBkVAhtZshKyZHRlVuCBdxVmvkjYSjQGsA0FIiw7W
	 Ln8q7xYDXaUVj+Hy5QNnkD7sqCJ8ZeTCIkMpxZCqHcMogKFEScdvnAItCDOoZ8mMayw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=tceDgsajgWYirHKaTcPuakxzwhx7P7MfrNzKCOqarUw=;
	b=BlvsHmhFc/LgOo/PXtRUaaA+kBUS6lNUBZmIyqWlx2VCFZ6VnFawktYRPYmyLzWHOv+n
	 OU3F5JacJdL6zjkbBEJ3WYMLNcJ8t9gl5uDhP8CzuKsIA5oJMfZsCRhgdO940njw8NxaU
	 tGHXewSsNx2yN4CB7TBwVNhtpI4SoCvlTwvraS6wngJEzie2iIpK982NlHD0Y6lDNiKtn
	 uchOYbf7VBLFUFEK83MQIYZ9cEVNAvbQ9ihTZOaoEEqdhnXHwZ+yMF5aszAp0D8+oy0/g
	 oHfWjJnXFwTwluSIsaioy2iEziNmE42oqqYw/cUyE3iDbgw3AXlcoF0uvy2iAa3RXMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gp30EeHu;
	arc=none smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA6C606A339
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EA6C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gp30EeHu
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-6820c83584cso1136498d50.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:20:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970833; x=1798575633; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tceDgsajgWYirHKaTcPuakxzwhx7P7MfrNzKCOqarUw=;
        b=Gp30EeHuCNfu1u1mwfymzSwPz0caNOhmbVohpTv8vMU3AyX2kar0yJTIK6bFES+sZS
         hgjKmw+4qHR2a913MjLfcWO/eCsfiAOULY4KfvDoh79GFUKofe04cTqfoach5CZCP7gE
         eR/MvWM2Dy6JBjKcaVl3UTGv2aDjCZJdL21RB0587yP0prX9XHES0x7v4rQHTgXFcsrH
         jtcCH9rlRI8dD0Fgu6RvK0K5EUU/lhsEPaPgWoyqehl45+U9KvfUQvctKfxx3o4e7sq4
         xS0IOUwsd+tqh5twUZKqhQEfi4cuLi9M5DrjqzvXm47mXq09F62qfuB6gS3jcySv6LY9
         ygcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970833; x=1798575633;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tceDgsajgWYirHKaTcPuakxzwhx7P7MfrNzKCOqarUw=;
        b=xNTXlEOBNiUMiEL6JiObG2G3o66qV4RTq9WQZIkO9EMZsdK3QVML7kAykpkvebkV7E
         2bUNhvFz1zgsOLab95AEysCNF2apJAlUzE5LQ6VBVi8+mgvuJAnFO8JSZGwEGhW18Nzq
         2MEcoM2HJn6rbao55/975DB7TrPCQoj80mMiPph3hrEOAzyPV8qpQliYRRemvCrhZweg
         xoCiY8xpNA4r8j/i8RZUNvg6FKXIW9L4b4bP9+98rWRdS8rqyhTDWmJYBHHSvaU8yefd
         XnOBagWFxmqwJXnJn5rveyNCiJPRYRfOj1VdNKlmPusEBL9vjiykJHFPo8B8VySqoyuf
         DZAw==
X-Forwarded-Encrypted: i=1; AL+hErHIaDt7OppV0MMLSRD77mmTbqQl56PVoUzSXE4TlnQoU54K6wghf51SN/CqhhmnbRTUUfUNFZ/VkZuxY7E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgiRMq6N8eJqFAITlr+lCtM9uK7/KKj7mNZUHU9u2wS+pmvORU
	5IvqljjV6QYMbOV95XfbEBgit7rh6n8AvEGlw7fOI9Ac6IiGNkk23nky
X-Gm-Gg: AZFdTZcZmFIJRR8ial4H+LjrDWGK6Ec7jYRRQCJm1C/cLmAxDw9o2aAzPEAnqKoV0j0
	UWoWyxIVk+GeyriWzwo/OuoQUKonVbRcDJ1lLPTTm9efUfpD5qX6BcDT8PqslNgqGX2Hm8Rt4GS
	W8UxPtBSwZfltiAZGsaZRA5liY0q1hF6RnLI8jl1JFFoCtEZyi5Z9KnTP2+ZgcIAZ0IMO/Upz2o
	MKbUUCi5sVPu2QLY7voTUPZeeLysHSNvsRYVUDO+F4QvqO3ZG3Hl46IlN9vScH0hBIPTI05KwdO
	TAoxBDJ5A4szPtY8qswNPgkMrFgr0XkKQ5GquE7Jba7mu3/Pp6oRZV9KYNJRpk7GafifqCEkD1t
	Z1YenacMs9T1GukB1M9NZlduYITiNy60RXFCM3aHElPlptkdXuUPb+X1vcRdq+tRE7Znxuj7OoE
	lDepY70fes2YoMZ0H8I9KxwepaA0Jznb/VYRtKRZpXLWACqNpmiLZ7eibq1jHlS2y1oZKlj5Ep8
	Nzv6P+NdTbntbcG62yPLOCTmzQ/3xskjFSLcnF67GDi1hLv1YwzoGFieIfZ9wXGzleaIlEfw9o2
	7AJ109Zeow7j+nWv2MJ6QNdo9FSkfpp0H5xM8wZ9HUFcQPL188IlzBN1TQbMkZ2aSOrtD7yIwiB
	YJOtRuqai3HkStxBuObUdbmHIY4RvVTRNiODYvUrNWmxKaMwN/sK0fm9XEqVnqUM=
X-Received: by 2002:a05:690e:4889:10b0:681:eea6:4a7e with SMTP id 956f58d0204a3-6820e999b5bmr798636d50.22.1797970833233;
        Tue, 22 Dec 2026 12:20:33 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ed63b0sm52634147b3.31.2026.12.22.12.20.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:20:32 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:20:31 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:28 -0500
Subject: [PATCH RFC 2/5] drm/radeon: make ring and IB writes visible to the
 GPU on parisc
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-parisc-radeon-coherency-v1-2-116577b78bd9@gmail.com>
References: <20261222-b4-parisc-radeon-coherency-v1-0-116577b78bd9@gmail.com>
In-Reply-To: <20261222-b4-parisc-radeon-coherency-v1-0-116577b78bd9@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-parisc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3778; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=cY5i4Y+B4nxpMHnmzZiLpmvh8ZQ1crlvY9cmGXv83h0=;
 b=kA0DAAoWrOspdAyaTpcByyZiAGsq24uh3n0hscvdnrAzwf84t7nkcKN5heegmH3aTm9C8088j
 oiRBAAWCgA5FiEEXq8hBJqGuKVMyxv6rOspdAyaTpcFAmsq24sbFIAAAAAABAAObWFudTIsMi41
 KzEuMTIsMiwyAAoJEKzrKXQMmk6XpQIBAMWmWA9IK943JIKkw8WLm1l/ZE7Kerpc3GXFRiwd8c6
 mAP9KVPjRkwlTPLxJX7/sqZRe5aaOwqCyQtpGT73SbkAECg==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

radeon writes the CP ring and indirect buffers through ttm_bo_kmap(),
which vmap()s the GTT pages of multi-page buffers. On CPUs with
virtually indexed data caches the vmap alias can sit in cache lines
that DMA does not snoop. On PA-RISC, the IOMMU programs each mapping's
coherence index from the linear-map address of the page, not the vmap
address the CPU wrote through. The GPU then fetches stale ring or IB
contents and the ring test or IB test times out. On an HP C8000
(PA8900, Pluto IOMMU), a Radeon 9100 (R200), a Radeon 7500 (R100) and
a Radeon HD 4650 (RV730) all fail the ring test.

Flushing the vmap alias with flush_kernel_vmap_range() fixes that, but
on PA8800/PA8900 it flushes the whole data cache on every CPU with an
IPI. Doing that for the ring and each IB made every DRM_RADEON_CS ioctl
take about 10 ms.

Instead, have radeon_bo_kmap() return the linear-map address of a cached
GTT BO on parisc when its pages are physically contiguous. The GPU's
snoop finds those lines, so no flush is needed. On the C8000 the rings,
the IB pool and the writeback page were all contiguous. If a BO's pages
are not, warn and vmap() them as before; the ring and IB tests then
catch a ring or an IB pool that the GPU cannot see.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/radeon/radeon_object.c | 44 ++++++++++++++++++++++++++++++----
 1 file changed, 40 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/radeon/radeon_object.c b/drivers/gpu/drm/radeon/radeon_object.c
index bf94fa86f29c..b8975895e6bd 100644
--- a/drivers/gpu/drm/radeon/radeon_object.c
+++ b/drivers/gpu/drm/radeon/radeon_object.c
@@ -36,6 +36,7 @@
 
 #include <drm/drm_cache.h>
 #include <drm/drm_prime.h>
+#include <drm/ttm/ttm_tt.h>
 #include <drm/radeon_drm.h>
 
 #include "radeon.h"
@@ -215,6 +216,38 @@ int radeon_bo_create(struct radeon_device *rdev,
 	return 0;
 }
 
+/*
+ * ttm_bo_kmap() vmap()s a buffer of more than one page. PA-RISC DMA snoops
+ * the cache at the kernel linear-map address, so writes through the vmap
+ * alias must be flushed, and flush_kernel_vmap_range() on PA8800/PA8900
+ * flushes the whole data cache on every CPU. If the pages of a cached GTT
+ * BO are physically contiguous, return their linear-map address instead,
+ * which needs no flush. TTM allocates the largest blocks it can, so only
+ * fragmented memory should break up a BO as small as the ring.
+ */
+static void *radeon_bo_kmap_linear(struct radeon_bo *bo)
+{
+	struct ttm_buffer_object *tbo = &bo->tbo;
+	struct ttm_tt *ttm = tbo->ttm;
+	unsigned long i, pfn;
+
+	if (!IS_ENABLED(CONFIG_PARISC) || !tbo->resource ||
+	    tbo->resource->mem_type != TTM_PL_TT || !ttm || !ttm->pages ||
+	    !ttm_tt_is_populated(ttm) || ttm->caching != ttm_cached)
+		return NULL;
+
+	pfn = page_to_pfn(ttm->pages[0]);
+	for (i = 1; i < ttm->num_pages; i++) {
+		if (page_to_pfn(ttm->pages[i]) != pfn + i) {
+			dev_warn_once(bo->rdev->dev,
+				      "GTT BO is not contiguous, its kernel mapping is not coherent\n");
+			return NULL;
+		}
+	}
+
+	return page_address(ttm->pages[0]);
+}
+
 int radeon_bo_kmap(struct radeon_bo *bo, void **ptr)
 {
 	bool is_iomem;
@@ -231,11 +264,14 @@ int radeon_bo_kmap(struct radeon_bo *bo, void **ptr)
 		}
 		return 0;
 	}
-	r = ttm_bo_kmap(&bo->tbo, 0, PFN_UP(bo->tbo.base.size), &bo->kmap);
-	if (r) {
-		return r;
+	bo->kptr = radeon_bo_kmap_linear(bo);
+	if (!bo->kptr) {
+		r = ttm_bo_kmap(&bo->tbo, 0, PFN_UP(bo->tbo.base.size),
+				&bo->kmap);
+		if (r)
+			return r;
+		bo->kptr = ttm_kmap_obj_virtual(&bo->kmap, &is_iomem);
 	}
-	bo->kptr = ttm_kmap_obj_virtual(&bo->kmap, &is_iomem);
 	if (ptr) {
 		*ptr = bo->kptr;
 	}

-- 
2.56.1

