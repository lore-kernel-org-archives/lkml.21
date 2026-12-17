Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466663;
	b=EiKMOZ0V0W+o8q1+1op4veF+hDVKFmMrgQFMGJtBWLbFz6rDeuerYSUedsZExKdA4qz0
	 iBq5gHzj9/1K3Qa5wDddbpNxoSO1rdbBolvL6H/5DoZt+yxqBNKcC6kK3PZM1ZE+me6Gw
	 G+4Pim/kNHpoyLBwyrX616vK45QkUKctN62hK7U5mZa9O900slivQ30eKPrRa1sJwlvxu
	 8Epk/Tf1aB565qLyQjdbK5kEKukuvf4+ZCGppV+yPKhAyqZLrjhzvNSi7XczpG2xjpmTo
	 CzAlg6nQpwKxuMOln78oqhy4PK+Kal61eKww/fg+ToZyjiltopDb74G4p7yIIuDhfHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
	b=K2jdnsiFoGzYDG10/NQaj7G7BObL9h1+OVYvUfooz6/9jdxWNb8DGcI7cgoA3cpYhLx7
	 oaufrC80Bv8FgGQSE49QWvSKbd04FprDA4bRhpNiOIs6IUjHtJXVVCjXSozHMEjY6n31H
	 uyuVYC4Bh6c/B2h6+QKu38VHW84n2YT19QKtg56jmpuyTHe88ZX5Pww8PNj7IWSizc7Vc
	 eivTbf9W6OJtrEjNlakpuI+y8RoGHyxFoTMTALIulsN4MulqXdO2vKH5UV4YeFNCDp6m1
	 ze/J1wjuy7zjqGNL0xxQksvzUaDLo5nYXUOcslDaxs36l+IENSu6gkcE9eB5rAZtcdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MOHVsQGr;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D865606A69F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D865606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MOHVsQGr
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-498f5fa5103so60904f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466662; x=1798071462; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=MOHVsQGr6sQcSQ1tNDqyxGU7mG0skhw85OPdpNMvWTcluOVjTnC5dOJfbai3WGVE1L
         hrWcfVJJ7zhCfsZM/JnimfDJRLo1fVQxEhU4kTGJUqhw7GOXA+bGA5uB5KJc0tiM6VIT
         8X4V5PWm+T5ILyhy4MeJ0c1Ze1UVapAJHKy5vcJQiv2Nr2TNIsFD0RdjLCDznRfZPTrV
         Mu70Ee2YagozNHjWdizSc4A+CA0pfyvi2/GTd3N5JDDlw/jZKyslUP7RE3VLFth+LaH2
         MYeYdV4uKzL/P3NATEtikim9J41LifMrMzqaMLOlM2+simuMRGgGoaHsCjjNmmS1QTpf
         iseQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466662; x=1798071462;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=w3fYOov7dW2Mci3Wsx2JFh3BV/Rqk4M8mqW7qvN9v5295+RFTtURYngfHm3sIuWBQK
         TKBZXngnj1EUjXgaSFK8Zmt39gdH6d7AbElGKt/7doOYlOGgpDiLhuoehUr6MGQRdoKJ
         K/g7CSZG+YH4qDWZ5frfcQAPGm4bq69nGvpEDZH8qRLQo+kXF0JBx1zmLY6h4npySTSG
         HFU1jz1kyzueNt6DmvvndCyIUW2sQ+CRPzEg+DAcHC6y+qv3htIJmPMmYYiRE4JneeMS
         0kDrYs+8yHHETVhQdYAmNRcTwxBZrMWH0oDh+xQV4qbx9s+744iYJt6p+9RkHJb3D82X
         8ZLw==
X-Gm-Message-State: AB4q+uGIxRXyGZfCaB3BN6vPhi0pvDZWZIk59b12R6S9o15XYv22Adz+
	cEbmINcEZjx0P5whlZpo2SeeDjMkhoIH9dUk8ZulImWsXrlG2zHHh5JqduiXa0bB
X-Gm-Gg: AZFdTZfHtJ3zOJxTHRIe/3oqB1yhNYM1vahqZ5EBVg6lQC5K6wxoNTJSuncqoge+nwO
	SfWFnhLqorR5qj1KKIVilnebzL4ADTd9IlqMHEsVLZ54CoAZ8OINxylzxpmtazmy2hZTEBVpa/k
	tIp1MUavjCI1syKrls/kzacuru9fCSnIRTMNfjSskPFfRLuMi5NyScyqVxxZAY4REgPgfbogJ6h
	U8eHZ66W1FdnD9ptU3V6SKbZPWhNnxvtkwVv7brIsnJfZXHyW6NwPdVDkqsM+H+5dSc1rmyli1M
	XfTMzRf5f6iXDUKARnLwmykys3bPbAD/M9GtzsQyzQ7WeAfSsDEb5JCcFJaf7BArp0mkt6O9RUo
	5h6Cq484DesNnghFyGRS4hZCZPzZm23C1zKzNKKLoe73TJ/bDweeYG8YS34j4T7i6bEDz2kAWrv
	QRZ+tW/Z0oAcGWQ/SBmwWR9CSOsmGKIJmIiPOTsTDbgY1XKTWHXf0UY11Jce0yuBYF+LD7ziobi
	JbQMNphDW4ZAQvxigW7sRuRWD971dancheA1DT4P8AwMkvJu/n4VX65DFo2qw7dicjart0i2h6c
	KDjIoEz/KR1lHYSfxfCR8JwDhNmJUdK1ErbrD8dHW+ylTtGfUL/iTgrRtZVFgw7l8/udtteBzIW
	V3beGO9Qf+HxGGI4M77pRfCe7
X-Received: by 2002:a5d:5d82:0:b0:4e7:365e:2819 with SMTP id ffacd0b85a97d-4ec1cfe4e69mr239146f8f.26.1797466661775;
        Wed, 16 Dec 2026 16:17:41 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:41 -0800 (PST)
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
Subject: [PATCH v8 05/13] accel: rocket: Introduce per-SoC rocket_soc_data
Date: Thu, 17 Dec 2026 01:17:27 +0100
Message-Id: <20261217001735.3242899-6-midgy971@gmail.com>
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

