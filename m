Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408716;
	b=xUt296/TaaCgQdbYFDzdflpdus/dr9bidvZCprZIuC0xFjLIbHPewKC/N87J2WtamaE8
	 BqP24LAYmY5n6qiiqp4JsJ+u6qpwIvwsurQ6SuDkxD3o5sfslpn2+scVCu999bKGPwGBI
	 saxmwVJQUZd/UcUl2keONFooxUmPbZl2pra+kbWbDOSo++IpqC2DULMM9GZ4UC60RTVNh
	 OAGf+Ov3kDttwDw8xAZSEe0vY8zTsUgxHiYuG4d3naKLT7DLZZoBC+Gtg1Rtd9D4LSp2f
	 xOBzBGzqY9DGdv4jjZzGAWfzd/+/CJqRjPZpDNnNy6IKIyBXFhU5jpk4UrQfMjGzMhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c4MVddnAUAOD2RcM98JX5zQGSOk/nkYDkKKAEQcCVRM=;
	b=dY8OOaFkF/SXefB0E5fQ7psYuf103tllXlBZiDFzh94DGp85sEgRml/qGU3yc2UaYgnr
	 IZmbiPjJHrKfcLRehVsqqEk9DevBmqXnzoVHNvm0swPnqjeck9f/C56ShYRwrrDravZPx
	 f88HgEqp901FDfk09IFLa+YYLciBiFVFvbFQtb7LXB6zrNQHhkuTjkoJ0wh/BJ9+0943r
	 c+V7EunK60P9FuRX2MrpUVu7hOwlRheOwDnKGWhxKntRmNkiOrS+rhrq03lMwtfmS+g0W
	 gjciFqD/1PH+p/t3VxNZRRpr7JKVC65zof95izMYXqzuLZj60AdVWC52vgM47yn5SRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qXKT8f3e;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6421360A382B
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:11:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6421360A382B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qXKT8f3e
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so11397985e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408715; x=1798013515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c4MVddnAUAOD2RcM98JX5zQGSOk/nkYDkKKAEQcCVRM=;
        b=qXKT8f3eOwQwBSWq7UYuV51RsEklaQnr2Jeo8VZyYLg21eavnwlMFJfgZwo1cwazEk
         EJO6gCXAPt/kqFGY98c6DF9kGtqH3tbyWEFvHZ6KGqNQtkd1dX6SePMC/s2Ki+K8+jmW
         cQvw8ZLxFHAkLpP3QeNa2LDy6jjEPZVOFAFjt+ckrMaE4hCVqO20r7UIcg2591PbkjsJ
         BFmBRoycpaH4vHa2DSAXpSD9RO3IIu5A5zKt6iAqA8bst9zSu8EJcPQlUH2f8KbxRKLP
         ItY3PgVFs38w+IbNyzVfX7T3qSMIBP4iL6welWl9nFu+pfIZ9ceLZYSf9g582QDhtyES
         lWcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408715; x=1798013515;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c4MVddnAUAOD2RcM98JX5zQGSOk/nkYDkKKAEQcCVRM=;
        b=oEnvhCFn40wdpiSY5aZ5+gsl7drnD0BMI4Oy+HXyOATVV/BuM/abGoPhr9lQYTiRiQ
         OKSG3no27ENIovfL6ktYJD/45b0omXyHE+VIf2R8lq2Tg3xKZuMx6V9JKOI9sPiMPUlD
         /Zy3dBOUg5CqhgIOqIW58AZ3u/nF4+AX5NNX9xFKE4zdnG4BjTkxBkl2s8stRSt3aFv4
         WHE2EOn8KRx25ELTz5jFf40DyTcUB7F/4pvh1lKasM2B1P/9h406jaMB4c1OkRrB72dT
         jbp+IRDuyUPQPHiQrNgFj0cBfSzl5S3tfGMhTQVNkl8ccpZalX2xVe1QcGFBI4ieEX4z
         /0dQ==
X-Gm-Message-State: AB4q+uGBJchrjvTxv1jNnTttkGVornzyRRPOjM/PZ+0cyaS8/IWcFfER
	k1Ti+AQhyKZ5vZI+3wu/Tt9V6bjFqaNw+iH58G0a+lUfdPEQbz7FASOqisA3YZfy
X-Gm-Gg: AZFdTZd5jS4Dsl6uEySDNJLtcoddi7PieOs3BCk1tm7668j68q0znzbyoUWGJ65RH0S
	JFDm2oXAfFT0AownI17KqmagYiw4e+AOYGCD9U1FH+TuqYFDMeq14R6+JmgtNov5ViicAAaVImE
	Ett/xsfxAGoiUlMKQ1c69YOZc8rQWQQ7ussJGRiuwNePPuxj/OXkoKSIXIrE9V2bXeQ6r2Ox8hB
	thQWSi6EesHeTWfLK8KG4tbZPcTsfky53uz+d98zY+mDnbNfTteUWqPwj6QCw9HMsE9pbeWw42u
	YvN9EOlzn6ZLpxZ2uKQsEIZw/1guZyiE/iM97R0wef9NymWniJfUK23UV2kO3COr5FROyCCsEix
	FDCKtoEdu/3kcnO3CBK2iAy/IMUi7STiw9gOZrjC8ErzechCjd0NtG0dRx6tmnFkeNdOsGuVwg4
	3G6UIk9iVWlGeYf1WdQEm5rWkHBXJXJfrPus5DYUTPgAYaiqnaF5I5cL1e80BZhIn9RrP3eolmS
	PU5n7uEQ/UQZcPeb7e3AS0/X5h+U11V+rFMlLReEIvU/pXW5+htDkAjlCF4syFi600oVQR1sfKV
	x14LJZV5IPA/IgT7Tpg03gQ26C6HGbDwIrcXzgZbeMAfVgATdel3Rjo0XfGSuhBOB5u4NM26ZNG
	TPEY/tiMzt10mH1EFYn9T
X-Received: by 2002:a05:600c:524f:b0:4bd:95e5:da5b with SMTP id 5b1f17b1804b1-4bd95e5dcd4mr7885065e9.18.1797408714550;
        Wed, 16 Dec 2026 00:11:54 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:54 -0800 (PST)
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
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 11/13] accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
Date: Wed, 16 Dec 2026 09:11:41 +0100
Message-Id: <20261216081143.2332759-13-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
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

Read dma_bits from the soc_data cached in the DRM device rather than
through the devm-allocated cores array: the latter is freed on unbind,
and create_bo can still run on an open fd at that point (the driver
uses drm_dev_unregister(), not drm_dev_unplug()), which would be a
use-after-free.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_gem.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 8f802df3e..5debe6755 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -6,7 +6,9 @@
 #include <drm/drm_timeout.h>
 #include <drm/rocket_accel.h>
 #include <linux/dma-mapping.h>
+#include <linux/fs.h>
 #include <linux/iommu.h>
+#include <linux/pagemap.h>
 
 #include "rocket_drv.h"
 #include "rocket_gem.h"
@@ -72,6 +74,27 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	if (IS_ERR(shmem_obj))
 		return PTR_ERR(shmem_obj);
 
+	/*
+	 * On SoCs whose NPU AXI master is 32-bit (dma_bits <= 32), the
+	 * physical pages backing a GEM buffer must stay below 4 GiB:
+	 * the NPU fetches them through the IOMMU and truncates addresses
+	 * above 4 GiB.  Constrain the shmem allocation before the pages
+	 * are faulted in by drm_gem_shmem_get_pages_sgt() below.  Use the
+	 * soc_data cached in the DRM device (refcounted, alive while any
+	 * fd is open) rather than the devm-allocated cores array, which is
+	 * freed on unbind.  Note that on kernels without ZONE_DMA32 the
+	 * GFP_DMA32 flag is dropped by the page allocator; arm64 always
+	 * provides ZONE_DMA32, so this is safe there.
+	 */
+	if (to_rocket_device(dev)->soc_data->dma_bits <= 32) {
+		struct address_space *mapping = shmem_obj->base.filp->f_mapping;
+
+		gfp_t mask = mapping_gfp_mask(mapping);
+
+		mask = (mask & ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DMA32;
+		mapping_set_gfp_mask(mapping, mask);
+	}
+
 	gem_obj = &shmem_obj->base;
 	rkt_obj = to_rocket_bo(gem_obj);
 
-- 
2.39.5

