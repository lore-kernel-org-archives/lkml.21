Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331425;
	b=f5IPMUwdOt5pTT8FE0XKhxOjpDeKYl4iq1OmUhJKDjDyDVsFiKw7yXKXfZgp9+7bOCqO
	 glas6ixDcrdelnD+a+mDndFpPW6LHyYrGN+syg8zIAhqMopUZBSdDeL7ls5j3GyTHs5o7
	 9aGPz2+VDfZnYvxN5CysIboYw7yQqfuFL5R5ghXaukwD2exa+sAR/Z8L1soHjCW4R0esj
	 kvwUyayn56kqkjGW3VhKEumU+EP9WI3fH6hU2jEVmuGu6tns8uWflx3AWmb7BXeZ9hr0P
	 JbgWWuzQCdaWUwqzXg9I9TU7ELELykvlDnwOpBgNlWCdRHMUgUIGBgiBU6/26AVQZZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=urnfSyTQS6d3NPq6z9MAgRlfvpHqh2qxGmwa8edS3xo=;
	b=0IkOF7+APvjE/OjoFdvfIW/YpL05U3Ve2K+NmElOJnICGTnYz7Em5FFzg0hercU/h3uL
	 PFceyth8AgZfOYIP+ZDwTFkTKTA0U1XPuZzA35Fcm3fQsRJAAVVkQ4uKLJPlb3vaKqYV+
	 txaNAZEclZ9wapEhR4QrX+TIBfJtCTBW2wGO6cCmTBpwpLNiJ7vnNPEjn9NQcDQJxnhn8
	 mK5/ftEmNsx17c/kI9k5Dj2puGdmdZ4pOXxN3//aJQsWIwWpdQkFSxCefLDKMDrgY0sKp
	 WaYIvOfsBVWZhrB2dcZJX4HusMInISVhZuPAUbv3/42FEyfI6PLc+I3veES4XO7BHUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UiKn5EHr;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 341BB60A2611
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 341BB60A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UiKn5EHr
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48e09aa5264so393171f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:43:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331423; x=1797936223; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=urnfSyTQS6d3NPq6z9MAgRlfvpHqh2qxGmwa8edS3xo=;
        b=UiKn5EHrsjYRUwGpOEQb7FO8v2K8C0vz+dGpSWAWh0+zXkqs4nKN6BWhg4xR7URMoM
         y9/eeMgqMy8gkBnHdhxbp95UmHfmu5vvkKLnxQcQtgvaawz9Qb3p2T4lbizJUmh/S8nX
         lnFRevHGA3fU0qmbSpZM3JBlMwxKdIKYY8r7snPa76aFSchkwNQJbcRypiBKG7LPzpx7
         ANO+ZdOcutQyXLjRjP34GnLf0Uzld3SJt20OXWfeIgZYSNKKMdq9L1efPFwH4Q7qzcyZ
         DahTgv9Q9GJSDWG52T+OC5H4nSm7qKlQI1FOomLVOsOVMQAFY+DqByKyh/Z+t8EtyvKB
         higQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331423; x=1797936223;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=urnfSyTQS6d3NPq6z9MAgRlfvpHqh2qxGmwa8edS3xo=;
        b=GIVIcWkJotP8sRXeNMUjwms6NOWqjOyeMSTVVYyXdFJYIFd7coNuAGPyld39PGrGfU
         OPQ7u7KB/uRZycnVeVDm304PmBBqWOrkSf/kbV1NVQLlXjVcgMg2NLzFWb0X0po1bUn4
         qqVe0dBFw+gflvqEQFpvGU/ffTDWrgSFq6i9PjS5K7vbufBMTEPUTkuI4SqOWs3YtvRW
         KCrOhFn3jVX083Bbjqk99OaTcuY7aqtmhutsBi+syaMYon91p7Zc8TfTQgRDE0/xnEP6
         Eqmxlw601RrW38JfYTC5E3kjmRTIQbcnbXW6kjW9Odcx3cS2gVbVwPpirO4Rk9qQ7XQw
         Z80Q==
X-Gm-Message-State: AB4q+uH4MAs6ZbQUl0fnbQWkamoNsXErg/M/rIABMcC6pUd0hAJ7i+Mm
	Zk0gHV83FU8AWb6L2JwYetBqX58uPSQ/Isd2J3XejlZeBWlBu+/40Xyan6KiKxho
X-Gm-Gg: AZFdTZcTfiCLkVZ7GisO51dIGlFfJHA5FcsX5vESe7GLsila2swaGf5sUP1wv67/fPl
	0QGG7Sf7RH4RHaUq/prO4L9qxbsVffn5vdJRI926EbmZWSbgvH8PnOrHF8BNSgqg3a/+u+7PlnJ
	4evqStQQa2j3u/iIos/kLchCVqMa0EM06dyvLE4FbmG0yJCG8wcqNfD5Zb3A4PA4Gyon5guoDrr
	68sy04rYGSGbg08FBoZ0zFYVA0jvJCxffR76RBzqK+VdBNwTraiYawJhTJLT1YL8pOxpU1WbOrI
	AZSivABexCD0dmT1ATK3KOdxyxF1Bre6ZjDXHSMohj48kvqjd6gWlD1Y3DgksTKCY6ZTNTqo+We
	4wBb22dWueYG3LVN1jShXia8vg7qaJBX9Wdn9RlLbLzFSCh0tZYhJMHwRSM7FV4olBCBMYZhUcy
	T5YP0hVhiZUjSy+Qnf3dD7BulY9MbCuwZxAP9Ta9I329X7FvzSFw0c7pXZQGFgcz0xnEX9ugBsw
	AVn87U1EUkjeVhuTKtNo9spYYJnc/Yx1+lyq9CoHC+KfMt5tQvB5Rp5kAIumCGDh2w8soezc7sd
	Pu8Bhl04p8vLc/ij5xgE0Xfi/x3dZdOO36h+sJ6XTGVp8bA2/CHLP13hKXZII5y5HtNxa1YZp10
	=
X-Received: by 2002:a05:6000:2c13:b0:4b7:7db4:2cd8 with SMTP id ffacd0b85a97d-4e5587fc6cbmr16360826f8f.35.1797331423520;
        Tue, 15 Dec 2026 02:43:43 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:43 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 13/15] accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
Date: Tue, 15 Dec 2026 11:43:30 +0100
Message-Id: <20261215104332.1959585-14-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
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

From: Midgy BALON <midgy971@gmail.com>

On RK3568 the NPU AXI master is 32-bit: physical addresses above 4 GiB
are truncated when the NPU fetches a buffer through the IOMMU, which
surfaces as DMA read errors and a wedged CNA on boards with more than
4 GiB of RAM. Constrain the shmem page allocation to GFP_DMA32 when
the SoC's dma_bits is 32.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_gem.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 8f802df3e..3a81ebf09 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -6,6 +6,8 @@
 #include <drm/drm_timeout.h>
 #include <drm/rocket_accel.h>
 #include <linux/dma-mapping.h>
+#include <linux/fs.h>
+#include <linux/pagemap.h>
 #include <linux/iommu.h>
 
 #include "rocket_drv.h"
@@ -72,6 +74,21 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	if (IS_ERR(shmem_obj))
 		return PTR_ERR(shmem_obj);
 
+	/*
+	 * On SoCs whose NPU AXI master is 32-bit (dma_bits <= 32), the
+	 * physical pages backing a GEM buffer must stay below 4 GiB:
+	 * the NPU fetches them through the IOMMU and truncates addresses
+	 * above 4 GiB.  Constrain the shmem allocation before the pages
+	 * are faulted in by drm_gem_shmem_get_pages_sgt() below.
+	 */
+	if (to_rocket_device(dev)->cores[0].soc_data->dma_bits <= 32) {
+		struct address_space *mapping = shmem_obj->base.filp->f_mapping;
+
+		mapping_set_gfp_mask(mapping,
+			(mapping_gfp_mask(mapping) &
+			 ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DMA32);
+	}
+
 	gem_obj = &shmem_obj->base;
 	rkt_obj = to_rocket_bo(gem_obj);
 
-- 
2.39.5

