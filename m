Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942825;
	b=x0aV3+vBCrpPDgjyKBNH49DjG0T3kRwPZhoKi5JzBEBPiaIRNqOxBcW7sODDm7SIsZNN
	 BnbG1cOClfNU1g0rgZT+LXScQmstdcPRJwsweGrFDBFlKI3TUyVEtlc9d6h3LYcNZxBOm
	 e9xXxE3Yq6m3pwhgm9BarUyeEqvnA8uDpfOfbXB/ZarlJn+zI9y/+z5LeB3+AUvqLO9QO
	 tmSgy6Y0ZCnllSzoD/v6bbhEcz+nZZxiwmOQaRuRb5FjmuTtLJtZEhmpUu2VgC1xCKK8A
	 xnFH6sZypxk5mN2xWTBgu7lzi1Q9mf/w8yKBYAP+KsAY/o9qY8u6ubbTi68uz15C4uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
	b=C4AU0SrZNw9+7wQI+Ouk8Oq8p7Fp4/vcOqLUOM2Xd5fKIe4L9u/OCuLto5Zb792hs0aX
	 /IRzX8VXSq8hGGTAoqtnonF4x0qErkZHxj8mJk0MQQ9Lp7F/gVI8tBC/MLUlJESxJVqQr
	 kQaeuWCID2F3qkwpw6V695eOHgIxFNMRXAbpjutIXlBYix3Wz++gvrF6/sNQiRWqMqXgC
	 Yin2XG3OocLOv4YLMCKumGqxifj59DLAwyI3no4ZAR8rAmm01HezX4y/Tjstmlib0PtKK
	 /8X98vW38JTGwzo/0H9uw/jwARJn7pXnN/YUlls5LQ/AqnhtD+KrMtISujhnK1EZy2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RFxz+EIX;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE92606A33D
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BE92606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RFxz+EIX
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so6002795e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942824; x=1798547624; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=RFxz+EIXKlSf0oICYpBOamzyvLhL3cH1I9XOb5IHqxvowhmIkzv+2SMpycKVn7JLjR
         yUjzGUsjaqebbuPBCTO2l9kekX7X+/0ARKFgYe23y0MMUsCmxd4x9KflnTdLFdEYu2v8
         ZbQMEFJmKjy+0up3OZJl7j1lo0+vGJYJzrgPRS/7fX3J8OiGPARZJX3194CG0w5zhdZs
         GqEN6Yz9pU5bEoSKIEa5CWreU8r75LWbZmtDqVGQrYLfv6yX4Op1nDyc0V5EWsFNUx7m
         NiUvSMZhUzH7nbRXEGxWEcC/opA8BhLLgaaDtGFSW4Oz+wMMlIfawlLNpLjw1VFp6IgL
         4FVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942824; x=1798547624;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=Lhoyx/yZQE09chr61jojdedVF2VPV5ktJ4U5CCoNS5qyTYMYrhHcISHzbY4bT1rGfZ
         8v3HqeCmJzhRieLpJCxAf+fDBpDHq/F2IUdE7V1+vEShYZPvdJsPf+p89MUOeWApyUoh
         I6n+dZTCA32UhsjVCWwGUQJ9ah6fHk1RzNVgHa7ulXi6hxmg1yCYrqQ8f7RmlqeSTT65
         2TpWAjiqTlWAlHWzYOUWRSsJtL1qvHv6ZPOz8uM4y+JugzITzBfNFmE15eg2Vh3rATUH
         PeBPW+Ez7RkoNpgUFiudkc8mNUbs0ifq+VTKi5qJR5cil7y95W6FE0pefV4zwCRe7YSj
         Ay/w==
X-Gm-Message-State: AB4q+uEMAc7iMBsyJx75NBiIaIOEj7eJRHxN/pWRNZZYbiHoLRXARusi
	00sh9RxBm2f25SVXbM6DrtZEYjlG0MBAQL6GUowoDEfQ1nwDX7n2x/RxfLOUcQR3
X-Gm-Gg: AZFdTZf/Pa2BZXeLR0s/zgltxEF5lPub/l9lawFMTwj9U8kF7W9T8ZQaF0B/C8WSixB
	CrK00G2dv9gb6qeGm/0BYaUfiMsc5gB+0cykolH6DZPVKKkk5GTkWzw4JhZtzkYalAESMhExaKy
	FffehGPSp7zF8h818wnBPEDiSQ8ggVB2AeAIXp5Bhg95ioXZey0xdaCAlmR3f1GlIeIvSsEj+EC
	BV5fIk+s+3cReygxNFsEQ1u8wBI//JVjFTvIn8VEcHvJkK56cpTolByP2YO6jmSGxl5mr/2/Ow/
	y5MhP2pDlZx1zbG8daxk+UY6cARSRdyayYQAKMGYL7NgcUFjfO3vxZapnJWrgWfhQtmqW27B/Cq
	k2PgZbeEvt7y3hSxlIPRx1vrwWd1gmJFz2larytif64YOe0vsz2iV9iI6rDaBpBimouzU7hnB9b
	kS7ibFVnq7vTYlWgp3rkFWvgwZmljqEug57WJxH94ix5TbcbwZvGe5In/OUP88sNFEFJpuRyAdv
	KZEZ3/16f0TR1pZ0/VpwJ86IxMvyMtdbrP9O1AsExcxIYwNx7pU0JtYkJ7b2ZiPhua8Xstb72ee
	6xvr55ZPDcl7oFt8kNcT5iosYdDgVbDlKgMKiaJn8/V05QUc+50vPcbunVZ7LzrEPOXFhz+Pe7a
	8GViKQuRqQvNfm9akxREL
X-Received: by 2002:a05:600c:37cd:b0:4bd:d20f:7996 with SMTP id 5b1f17b1804b1-4bdd20f7c6cmr28749945e9.7.1797942823690;
        Tue, 22 Dec 2026 04:33:43 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm18859168f8f.12.2026.12.22.04.33.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:43 -0800 (PST)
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
	Sidong Yang <sidong.yang@furiosa.ai>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v12 01/09] accel: rocket: Introduce per-SoC rocket_soc_data
Date: Tue, 22 Dec 2026 13:33:33 +0100
Message-Id: <20261222123341.89205-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123341.89205-1-midgy971@gmail.com>
References: <20261222123341.89205-1-midgy971@gmail.com>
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

