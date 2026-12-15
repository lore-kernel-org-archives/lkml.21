Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331417;
	b=em2gwLsmskYmfXRMkviESkDQem3ZBpYbES/tsL4C1Uj8GReyaoNLZ+udHipLkxYG9BgO
	 fT4hgqJ4bYGMpa90cN7vSjetitQCJdvDwMosDjtzR00A5gPwDHBirILlEoj1tEPhsK0jS
	 exid0Ho38HdVNknP0zSztH1wnvswSg3ciHEfFuqVhF9t2A/a87hKaOme9Bto70f983tRj
	 l0/tq+B020HgkijqYvYK/k0H2xwHHMEjN4uXSTq9TJo6ZH0uPHGIJCVopXmSytG9sJd69
	 P7zqkPBJ5Z0zscdId5q2F6TEodG9sD6XR94XQvkUos0hRJ0NoNSfNigKMQMcg0qseZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yuMrkVlZAd5rSzyrorVDxwag36lOENfbyCHtzLL/qVc=;
	b=db40tmG+CQ/bdxS4g+Y6JSslptymjfJzhg2h+5sSN0lbw9put1AkMlKCE0BE7uNOGDvq
	 mk0q+vZky2NX8oZ0SGS2p3eUcdNtlBzi+lNm+aifJ/JZjfe3aY5nJaP6cQEO8R8Pg1pDU
	 4y4nqWsg5OU5dej81uEzZrZl8z/Gr+zs8MR9PDz/8iPmJeTe917hzsNHg7MQPfutu2XEY
	 UXwgu//XTdl7nLKSVUn+t6I6hGS+awfl88RMh/BV5VWWnVo2YgN7D9hct5Neqg01zCOH1
	 RnzNPXy34KKbQtuy3ux1YInbLG14bqgjF9CB+oJKFSGHpx8kHG5z5tKWaOhqgGgDWjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YrhyVbFh;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1995606A680
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1995606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YrhyVbFh
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so5612225e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331414; x=1797936214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yuMrkVlZAd5rSzyrorVDxwag36lOENfbyCHtzLL/qVc=;
        b=YrhyVbFhfZquqHTxKPoXeCGHtyy6JGb8CGg+dICoJy9AXvIN6UqAiIbDS4miBhpKxe
         VQRNU+RQG2/30FmBJvf/mPBXyYtayDK5EddNaQnPioLUMj3sf+ZU1oolVAhMMrjynol1
         Cya2gt8CIxn05TqS2eFvzbOC9N9uxHOmi2XZFWMypsUC6VhQmUUQVNdJ3x/T/XUL+aPY
         MOWQOzaeiTSgbCm225E+WtfrUvzQGK1ngJVUzuFdl9wGr+MtluxiMrbxKd5PRoDp91WO
         6V6sVSdqzUmZk5Hy9XYi/1QPL/mPpSkjWNQIbTxE2sKlqkjQnXWq1ZVO28fjb+uLs6CR
         OAhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331414; x=1797936214;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yuMrkVlZAd5rSzyrorVDxwag36lOENfbyCHtzLL/qVc=;
        b=STracbEetG+N8VCRUqcM7IFS7eBZagcDfutwTYBsh8hn0qfbpUT/m9OyoDimQbiejM
         mb6Kpk/Wdf/vcj2AYeSE2Hpk+nLoLFrTe8LhNIXDboINmVbh8hPae+kQEwfTkOwbDLH1
         bh+L7ZbB0EN9/XE65rzgk/JCFGtyRZzgqAVPzRsy8ECbHs8X9Vp7pHNMAfV+kq7cz4hV
         xbUxehbPz/5qPsgMgCRMdWrQdn6MGVKo3Sox2DRGAFQEUBhc+CWOoDVcaJpaYbdUJ4/V
         Q7kV4w5vMHppvYxhRJSSrUENRqNPGY5XG4aHrXE94AWgR7gFrr+dvN36nU4EYxbe/5AX
         XaIA==
X-Gm-Message-State: APuU4Z+HEmy7VVGJ4N8sgwzcdt1am6PEafluHDzAAnQDW2tf0NGlS1Yp
	eEHmZ/7W+dbBiaIUEdL2SyKKd0cYMB7giwCvTOgga48marziZpmQoaUel0Rv0QY0
X-Gm-Gg: AZFdTZfBiJk+QkKWh2AclWv9FqzgEbxe+gSalqVsPIc5Q+2ffc3CMTOKuzwnDcSYFrT
	nBWOkoA81Da/MimbZKMU0Ro7gaNFsCnPatqBCJMwbeoD6f+lnq5MZzQn8adT0IcMskgia3KYqYi
	g3R2/Dy4Y08JUw5SrpCVvPYxKlzttod7Gtfks+Wmzz69Y9wPM6EzdnKQH9gmkpx9rNYuuvcxkwD
	31mCVCfQl3V5/wqZT3GNH0VvoYaEh1DE3mpHm4dA3h0lnb2DGD+DNjAIBIY24o4ilfIkjvQyH0X
	D3+7cFDOaLEB5lCZcbbcKn+RYOyDJg3Ny3FcYEW98XNq13KMEUZFGs1KzVvCrJMLrtTnad7qFyI
	Lua4v9HtP0nvhFJErIlozDoawTOIFOpkxptbGJn9G4HmBbLwwX2b98df101xzk+qfTxOHXFYP53
	kp+aMunkvoz88RkYKuC2Dm85u93S/IVMe04rACw0hSw/nk4JRgDwW0nAamK4KwYue9FJThGNM4v
	pjQb04o2isMHOApMmVvQQeD8r5yJbh9zykH6nm00uLESoTmZh5K1WokokapW3tnl6gTS4ATo1Y9
	NQD7XyVHvKDOL5mxEuEMjkDuQw/Rut9xxcvwQfGC7X/E+5nDqtyMqMKZkxCIOS0Kz7cULk3TRwI
	=
X-Received: by 2002:a05:600c:c167:b0:4bd:88e5:58aa with SMTP id 5b1f17b1804b1-4bd88e558cdmr64088445e9.15.1797331414240;
        Tue, 15 Dec 2026 02:43:34 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:33 -0800 (PST)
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
Subject: [PATCH 01/15] accel: rocket: Introduce per-SoC rocket_soc_data
Date: Tue, 15 Dec 2026 11:43:18 +0100
Message-Id: <20261215104332.1959585-2-midgy971@gmail.com>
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

Add a per-SoC data structure carried in the OF match table, currently
holding only the NPU AXI address width, and use it for the per-core DMA
mask instead of a hardcoded 40-bit value.  No functional change: the
RK3588 AXI master is 40-bit.  This prepares for SoCs with a narrower
address width.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.c |  7 ++++++-
 drivers/accel/rocket/rocket_core.h | 11 +++++++++++
 drivers/accel/rocket/rocket_drv.c  |  6 +++++-
 3 files changed, 22 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index d4c06ad4b..bacd4456d 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -7,6 +7,7 @@
 #include <linux/dma-mapping.h>
 #include <linux/err.h>
 #include <linux/iommu.h>
+#include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/reset.h>
@@ -21,6 +22,10 @@ int rocket_core_init(struct rocket_core *core)
 	u32 version;
 	int err = 0;
 
+	core->soc_data = of_device_get_match_data(dev);
+	if (!core->soc_data)
+		return dev_err_probe(dev, -EINVAL, "missing SoC match data\n");
+
 	core->resets[0].id = "srst_a";
 	core->resets[1].id = "srst_h";
 	err = devm_reset_control_bulk_get_exclusive(&pdev->dev, ARRAY_SIZE(core->resets),
@@ -56,7 +61,7 @@ int rocket_core_init(struct rocket_core *core)
 
 	dma_set_max_seg_size(dev, UINT_MAX);
 
-	err = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(40));
+	err = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(core->soc_data->dma_bits));
 	if (err)
 		return err;
 
diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index 0b7e82ae7..f9939cf24 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -12,6 +12,16 @@
 
 #include "rocket_registers.h"
 
+struct rocket_core;
+
+/**
+ * struct rocket_soc_data - per-SoC configuration data
+ * @dma_bits: Physical address width reachable by the NPU's AXI master.
+ */
+struct rocket_soc_data {
+	unsigned int dma_bits;
+};
+
 #define rocket_pc_readl(core, reg) \
 	readl((core)->pc_iomem + (REG_PC_##reg))
 #define rocket_pc_writel(core, reg, value) \
@@ -43,6 +53,7 @@ struct rocket_core {
 	 * the devicetree.
 	 */
 	unsigned int index;
+	const struct rocket_soc_data *soc_data;
 
 	int irq;
 	void __iomem *pc_iomem;
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index e62a20ede..306962f0c 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -242,8 +242,12 @@ static void rocket_remove(struct platform_device *pdev)
 	}
 }
 
+static const struct rocket_soc_data rk3588_soc_data = {
+	.dma_bits = 40,
+};
+
 static const struct of_device_id dt_match[] = {
-	{ .compatible = "rockchip,rk3588-rknn-core" },
+	{ .compatible = "rockchip,rk3588-rknn-core", .data = &rk3588_soc_data },
 	{}
 };
 MODULE_DEVICE_TABLE(of, dt_match);
-- 
2.39.5

