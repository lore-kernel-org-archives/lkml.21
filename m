Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844542;
	b=USxc7hickfq+ZCpOj8aCvkvDscWXNXAqv+FDYR2fia4BMxZz3dPpGb6oFAwcRpkt9Jwo
	 R1QSr59Sfj4lHRgwqRVSe5DZIHIV7lm37289zCWwuh+i74SijfWLib3Gbsr2jTXmKINB+
	 AkSBbIsDW3uaZBdPijDpjQrizQ8DbygHFK4XoqqP+8RngglxkIemt4mfqdkyZ/4lojIWi
	 fXdCMIIZYomI1N3+FUtKQLpBNorMJ/Mdo2AvfTlmnYLDXE4VJc1HamPqKw2254lg62UhX
	 ZdKzvGFquUjizWm6f7JGd5lJBgqbMyQ9opRy1trCrJxZ7JgbdXMoWf9r3rmLb+yixVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
	b=QTqytmCm0YovZXkhsQw8g4AS1nx5xf9ZYTWOy/c679G4RfAkkZYJhxBKBLIxQdEn7AhW
	 HH54Y82ZmC4I8fuxG0Wpqr79Fp2eThrvACueAZfjsDSw1Io+khHtl06VGlguEWkgRWqil
	 bucEZnuAgh/R9+KGXb9CT18nTmOMHMjwC302mvAqMwavFCbGgmhNJCYT1mAJE4hOdheq8
	 +8LnjLm9hlvMeDkCkr1VIpsuPmvUrm4ILq4SlnSen0S5+4G3B1g3gLxdArwQK+5AcfPiC
	 e4Zk1osnFcmsWqQC0vJGSGLu+pLzTb7xzKY+BynBXrl7/Ri5y9/vvSCssJAgUuAuLgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uF3YHBbe;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA98F606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA98F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uF3YHBbe
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1766948f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844540; x=1798449340; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=uF3YHBbeJeGc5ITvtu7UxA/n/VIQGSVL8QGDJ57Wv/Iv9YesU//YcPSIwcakowiEvz
         xtqoQGAGkT3ZBj4b0cIq9UuWeqg3J/REr/nwroZmspi7mO+KWsJ2V+UlORKxKC2KZs1g
         5q7OIK3Q+mzUPPX1wlJmJ8MpWH003jb5Quk7lzLHOjJnBhhoUgUITE2oHnRyhXTKUfTh
         XES1ZWoUILcCHX4zwsH9wZJYzDJEyMWkUb7X0Vz6N4DVyw6T0/wMQ9Q1YgJATOl9HkZ7
         FXgv6RzozgcoNPD9ZDWvYCTThrFht6JkPEjcRefLbJCrNsV2oYv2BFjlO2eIShkL/UMN
         UW2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844540; x=1798449340;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=xsIDdJ/7Bpoxvntm1qsWSfqW3FYL950kyrWe4wejfGToHaRcwvHVmvEcqqTMffpsVw
         W/vb6Ywi1Lguvf6IQNL67m3Kru52Y7z9FlafM5c9EQ4LRqNYDXed89ZKoEXsPAUYGBqq
         KKiVxo2GLY4OU8O5gL/xWYZSpb+j3iCmsqbu0OGFNYGotJ8HSjsWMWk78N1eg2NDA0Z3
         513baBoZdp4z6fA8obSSQFJ0IVEB5D0e/7W44v8nZj2W1pw9KbLBYD544oszvHyaWsfF
         iMez6yThasMuytegMAaysgp4O7dh5i/mOp4N+9J61xqpRAbO9pRWEbFrVp71KJw+a5Pp
         ZMqw==
X-Gm-Message-State: AB4q+uFaV4eE8FXndDc197cNF37KESuTIWYKZKD7qwNuQPPql6zHIZ/U
	gw6F6eejoRKZhQ1oZOKlinuBehSTGKa7boDNOsvDBeP+/8vFYOIrvBfuRwVKjGmB
X-Gm-Gg: AZFdTZe1nlczteZNd6HQR+SKAW+jhl5jdMplqVJyAGTuS649GHCa/kMUexR729NB81f
	IVJ5KLDlBAZFygN+YcE/Ec0kHkRM4iNx9S7rePvbAjLWPDGTcnYoAQuA5qOK0r3VTfkSb6uE35c
	Dpvfv/00tYgMJUKPJdH9Hi1e4G+Z/fcc77k4GT7wnny7oms2CQl8pxP8lRBZQmLMsbXCsTlMnll
	ICgiPsQKSPbgEwrPIAA5KUklf1kmp3K+Qpq6cyJhmpFrYGqVm4ux5dQrnK8IPtbjocmT7Qkl8O7
	LGmBvrf6G3Zy43hjV85m3chzCm1A76LZ7O5NQGCECi3i81xOVffW2h5L7gHO6UCWvGSPdDEzzBs
	TfIdPidbdcxq5sIXD/41Uvmlwf/tm/BbcR5+3qq6pKc0ROtox6UKIDjU440PwOgjr7hS+BNCjfk
	kgRx3eDFWIl5VTcYKDNb0Ekl9xCz5AuNpqRp9CmHTet+fYCF7N83/+fN7l4wpQcJYgzRMGVU4PI
	bxq8QOu6OnVrE8pzYsEKKz4W10jb1JmK10P7vnu+FDu/n20Pos/MnpVoKSCDrinuBWw43ELVqyB
	GOzDP6bb3IOIInkYfboOdjAyIgvBYq5j3gl1dBEWFJmMk/5NUvqhyaAUlznmwIPtfOaNXxBql91
	M18IuFsvaUMx0AcdP85Si+g==
X-Received: by 2002:adf:e002:0:20b0:4ed:ebf6:5d38 with SMTP id ffacd0b85a97d-4eedee80378mr7616544f8f.1.1797844540184;
        Mon, 21 Dec 2026 01:15:40 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm6658054f8f.46.2026.12.21.01.15.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:39 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v10 01/09] accel: rocket: Introduce per-SoC rocket_soc_data
Date: Mon, 21 Dec 2026 10:15:30 +0100
Message-Id: <20261221091538.17135-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091538.17135-1-midgy971@gmail.com>
References: <20261221091538.17135-1-midgy971@gmail.com>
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

Add a per-SoC data structure carried in the OF match table, currently
holding only the NPU AXI address width, and use it for the per-core DMA
mask instead of a hardcoded 40-bit value.  No functional change: the
RK3588 AXI master is 40-bit.  This prepares for SoCs with a narrower
address width.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.c | 7 ++++++-
 drivers/accel/rocket/rocket_core.h | 9 +++++++++
 drivers/accel/rocket/rocket_drv.c  | 6 +++++-
 3 files changed, 20 insertions(+), 2 deletions(-)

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
index 0b7e82ae7..97c028879 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -12,6 +12,14 @@
 
 #include "rocket_registers.h"
 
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
@@ -43,6 +51,7 @@ struct rocket_core {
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

