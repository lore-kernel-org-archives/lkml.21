Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466670;
	b=HTVyK4Vo8SIA+zHh6kuw92yTxdhdCvG1TeiWQb9QNLPElfqE7alDnSL/IZ/7BOwonObL
	 dCwfFd/gMJJzJMnbYl/OYWmDeU6wWReh4s62voQ4GyvcUoKSG47wduykrgbPZDEoM01xX
	 86bx59XJD8Ur0hJyebPtMG9w6APH0KpSGzPbgTswtKrG0ADtr1Hp+6S01SWur3XXgbmFQ
	 V6QcNHgy82QG1eU7a3Pc+UkCoCOhmzuA12HFNFEEP43XkN3z0TZ5awlUKK+jZXYr1Qzr4
	 72HqGYwU8aW/TfqoSSciSEmS1MYfqO0Hsasgv0T4Hu4+YG/nan4LCbo6MK9MjfFfkFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ooaKmZCzf7sYLyD7IcAb+yyTzIQRxF7PQ0Cjfytzf8w=;
	b=lx5s4MvfB266UVT3vT1+fzTt54X23YgMqnM4XvZjBh9hsYm9SShp+7XmqXLQYTI4LbAs
	 jas5hGUaxjWmrYOjtEjCBf1b+QpJIry+p9yAIGj9d2mvEjgOEowfaTkyv7GF4uVLqd75i
	 UkdOyD0o7VtMw6mjhD46AD3cr4ww+jTSXVesW0ntBPhWruBmtrxcBSA6aaEa6vaB2iaSF
	 6uJF/iORe5NxgSUWr3jWwWbJFDR7oYCUYGqxM85ajR3Rsamdx9UfWFUyO19TlY3P7F+2b
	 a1IsqRubYGDoPaX6ka17STgeJLPpwYYaLbDhaeW7yj5r2Sz9rgRc7a6O5sWoulR76bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lW2j3rBd;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CEF3606A6A5
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:17:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CEF3606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lW2j3rBd
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-491971ac844so86499f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:17:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466668; x=1798071468; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ooaKmZCzf7sYLyD7IcAb+yyTzIQRxF7PQ0Cjfytzf8w=;
        b=lW2j3rBdJoGgfp5/8XlChjaeYD24IoKI7PgWbm2ISfQUrsCawM2ZkIGeTy0El/bT6l
         Hulw98wUMzlccYGxyYIC+8tko+GlgBdpC9YeyNbblLpJSFYj/ys1xfVrHkksqEyFjtuv
         4Wk0oSJR1/pMS6VIldHRKJcYNGTJPjgeS1tKqOIyGafB7dIFuUdLZxO4yaR38jITG9lB
         8tt1EiJGaYqPy/I+nA+nTkeEm0Q2+byfW6oTyyvnc4LAcRjYliDYeOn7useOo8bXR5Vq
         8Afwi9xt6oUkXXZxjGj6GCWGwrMabfKz0JSsYA7c6YDa9QBx9GXBTBcvDWlt712AhoBu
         xJMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466668; x=1798071468;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ooaKmZCzf7sYLyD7IcAb+yyTzIQRxF7PQ0Cjfytzf8w=;
        b=Izr4lPLTXCRtvBcKfpK2M133Fh5XYSbMoWHOdt4uwUnSxSRA5yu419Oe+UYSF9saI2
         OHbrHDsgQxJJ1U69iyXQ98WbQWeca45VmnxPgLI9y8TMnJre650Hxftis8mRRW9IOv9p
         Ql1EAkxVLHyyJV5fcpXew4i/7gJheO9VXMkKPpbmQaDK06iIyCxjqKdkOXUUwnroX9YF
         EeNPjBxXhNNDi/bHtLdKVj6rVLezcNOhvDASxPew3U1B1UwoJcpFwfUy/jkVbYEUEbo6
         Vyq7kpS2EYb2QH92pY/E4eSqkz4/UgfMQKw4/gulLmiZKLTKOLt9G4muhX49H5dgTAeB
         L/0w==
X-Gm-Message-State: AB4q+uGjcXmJUhC0kTR65aAKyniuxA4lmuTN0caRovM8NBV+BLAK4VEu
	jbWsW30+hYv0wgsVygofP6hLSd7OzcELTi3agA6/rXBYi60JrldBhYtBZQAwLB5u
X-Gm-Gg: AZFdTZdpvIcE+KwkacZwQiyJqiBeGEfdzQSOTkSm6UwS6IIsplHMnnadLISFdV1pkMz
	6fcDat/B/D3SF+TuH5sziH2fQrClKzMA9tXIel+dw86vU44K2hNTuMQc2h9RIoHWlqoMjY0STpJ
	eBR2tVphUzL46SsMXhQYkL3eSOrUSel3qhKrDo2xPw7Q1VChPq9+P5Caioh7MWqkXorYzESwbcI
	XoHUOzjWFaHVE6tEqg4EkE33QSrTcLO8ZaWwuOv8dwdnfWfHAGQ6GK5jV41/8jXGDzfDWD4Zj9P
	r80mZ9ndUFGvmSx1B5LfmtoC0QsQgRj1ChuAmPwlQGAHQlcWRjW7AVHx+qI5e/RL3YAfUrc1CIE
	jenmGZhQfiaNfx1TIM9YRrjWNX7E7JLM7tmoW5a43RU25Nl8+fjcVid1dfF3Bi2jL2oXN+Pp27z
	lYplwsjFwbDjnME4RLPHdw/XRuxLxtJcBfoBCr9UE1KDp9UmtcCchsGYry+lrkPs9h6Z5o0YjWZ
	Mt9GfrXBEIhyKvidchsEN87bBn+4C6t/b6Q3wnRdmSy7aj9Oh2JtCIJMhyMCgDY25qZtdOmwwyi
	memh24WwBJd6Idcutc7rRcEXCRZdno90jDcUi+0tnFuEgpZ1QCj5rZaMDfmHwQEgYiqsOBTQkO8
	oWZcMhKRZw6nD2/sqA9sgU7E4
X-Received: by 2002:a05:6000:2f8a:b0:4ea:2b86:78a with SMTP id ffacd0b85a97d-4ec209bcde1mr215950f8f.56.1797466668380;
        Wed, 16 Dec 2026 16:17:48 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:47 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v8 11/13] accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
Date: Thu, 17 Dec 2026 01:17:33 +0100
Message-Id: <20261217001735.3242899-12-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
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

On RK3568 the NPU AXI master is 32-bit: physical addresses above 4 GiB
are truncated when the NPU fetches a buffer through the IOMMU, which
surfaces as DMA read errors and a wedged CNA on boards with more than
4 GiB of RAM. Constrain the shmem page allocation to low memory when
the SoC's dma_bits is 32.

Read dma_bits from the soc_data cached in the DRM device rather than
through the cores array.  The cores array is now drmm-allocated, so it
stays valid for as long as the DRM device (i.e. while any fd is open),
which also makes the reset-pending check in create_bo and the
postclose detach loop safe against unbind.

Without CONFIG_ZONE_DMA32, GFP_DMA32 maps to ZONE_NORMAL and pages can
land above 4 GiB, which drm_gem_get_pages() BUG_ONs on when faulting
them in; fall back to GFP_DMA when only ZONE_DMA exists, and fail with
-ENOMEM when the kernel has no low-memory zone at all.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_device.c |  3 ++-
 drivers/accel/rocket/rocket_gem.c    | 32 ++++++++++++++++++++++++++++
 2 files changed, 34 insertions(+), 1 deletion(-)

diff --git a/drivers/accel/rocket/rocket_device.c b/drivers/accel/rocket/rocket_device.c
index 82e796ea3..1c7beef43 100644
--- a/drivers/accel/rocket/rocket_device.c
+++ b/drivers/accel/rocket/rocket_device.c
@@ -2,6 +2,7 @@
 /* Copyright 2024-2025 Tomeu Vizoso <tomeu@tomeuvizoso.net> */
 
 #include <drm/drm_drv.h>
+#include <drm/drm_managed.h>
 #include <linux/array_size.h>
 #include <linux/clk.h>
 #include <linux/dma-mapping.h>
@@ -28,7 +29,7 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
 	rdev->soc_data = soc_data;
 	rdev->max_cores = soc_data->num_cores;
 
-	rdev->cores = devm_kzalloc_objs(dev, *rdev->cores, soc_data->num_cores);
+	rdev->cores = drmm_kzalloc(ddev, array_size(soc_data->num_cores, sizeof(*rdev->cores)), GFP_KERNEL);
 	if (!rdev->cores)
 		return ERR_PTR(-ENOMEM);
 
diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 5443e4c16..edd3c83ba 100644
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
@@ -78,6 +80,36 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	if (IS_ERR(shmem_obj))
 		return PTR_ERR(shmem_obj);
 
+	/*
+	 * On SoCs whose NPU AXI master is 32-bit (dma_bits <= 32), the
+	 * physical pages backing a GEM buffer must stay below 4 GiB:
+	 * the NPU fetches them through the IOMMU and truncates addresses
+	 * above 4 GiB.  Constrain the shmem allocation before the pages
+	 * are faulted in by drm_gem_shmem_get_pages_sgt() below.  Use the
+	 * soc_data cached in the DRM device (refcounted, alive while any
+	 * fd is open).  The cores array is drmm-allocated for the same reason,
+	 * so the reset-pending check below is also safe against unbind.
+	 * Without CONFIG_ZONE_DMA32, GFP_DMA32 maps to ZONE_NORMAL and pages
+	 * can land above 4 GiB, which drm_gem_get_pages() BUG_ONs on when
+	 * faulting them in; fall back to GFP_DMA when only ZONE_DMA exists,
+	 * and fail with -ENOMEM when there is no low-memory zone at all.
+	 */
+	if (to_rocket_device(dev)->soc_data->dma_bits <= 32) {
+		struct address_space *mapping = shmem_obj->base.filp->f_mapping;
+		gfp_t mask = mapping_gfp_mask(mapping);
+
+		if (IS_ENABLED(CONFIG_ZONE_DMA32))
+			mask = (mask & ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DMA32;
+		else if (IS_ENABLED(CONFIG_ZONE_DMA))
+			mask = (mask & ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DMA;
+		else {
+			drm_gem_shmem_object_free(&shmem_obj->base);
+			return -ENOMEM;
+		}
+
+		mapping_set_gfp_mask(mapping, mask);
+	}
+
 	gem_obj = &shmem_obj->base;
 	rkt_obj = to_rocket_bo(gem_obj);
 
-- 
2.39.5

