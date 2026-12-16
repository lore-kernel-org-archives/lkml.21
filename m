Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408711;
	b=ByRBqzhI6bM3HT1QJeRjMELWnJI5VZFuqgQAGRpMv/x3pOTX7a4HBSzEpZXSNf4Q6kS8
	 3zHSaHQjag91reoUiK3V3lPl6RgI9PSWtAm8j/8uNgpCxJ1GZSa4FloKcEVZMjxyaCq3v
	 Had/fRx0BVtdpRpueYAJ2+RF+q1O4p7GaQ/bhxgq3nQKbm7uSyDejJKv2K9fNSt2eJYtT
	 6ZRktj//AjyfsaBBiPMqNUVz7bch1P9HqL3GnFxK0haATPZ+WlGk6bxaSQD/CUNH+b3yr
	 8lSeFq9CgqyFZc4fbwMOGw0lUS7xbQbjkl+61bw6bcdYei/JKXLzztSdqwncG13nu4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LZHPq4msvvMQcXeWuSf8jiT4EycUSgoRdoeTiM7Cs40=;
	b=meRRhyscwVh7GJGAEQjCG3UfarjFhYY5zMixJRlBG2V5cXMIS1xd83y5XV7NGIlUpSnr
	 yhVFrOm4iLd1jWSBHuFXqldrgRKYfv9DJ9dugqEIvUGYryWjFr2sKWFInCuS/2zs62LQj
	 dLUSaETW5qPQoaDLjtXqvTzC/H+N3Eip8Byv529Mkzs6o8XpKlpSexcmTuYKCCPkk18Kg
	 qtCwAKOKLzA2so3TLOuO1+/53xvDBGFBE+K/+tKCsNUUhbR47UTpSKOAPNJCNHzJXTaQH
	 W7B2eUtXBXibxmE6oWoaWavT/ephya+kDdqf5gb8xKMLdlIqS8+C2XyOlgf8opRqTEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KWMMIDzd;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CC76606A6A3
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:11:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CC76606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KWMMIDzd
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso1217628f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408709; x=1798013509; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LZHPq4msvvMQcXeWuSf8jiT4EycUSgoRdoeTiM7Cs40=;
        b=KWMMIDzdUoWhvnSqE1qsuDuvbDdPPcPGQ/fadiNIQ4o2EumBq6Xc7Zaw9DJAroCqZn
         IcODYONtVNS0qw3pQBHHPR2I/Bg//zo7AnppqjSqN6KVYo4WW72ZE5zC2S3QDcCKeCXh
         S1E7J6EeJFkmzdE0Y4JN08tPpfvzgq1/0dWNCAOB+mL49aYn+g48sp5EgpP2UOuHemDq
         282vf/8FC8ypnwX9mKanhTbo7s+1QLyrBJSDfVtAZIdeZPNkpX/3azgZ7fcMgr86JWSF
         H6MTGVzGs76nkSfLuxJFGr7MUampoerJG+05NK2CPKf9oZAmWGkQv5cUba1kdWzGb71x
         hWGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408709; x=1798013509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LZHPq4msvvMQcXeWuSf8jiT4EycUSgoRdoeTiM7Cs40=;
        b=L6n1k3x4AwJdIpSZrU7OO69zyH9/GHcq1V+bkdfIQgEtmvTuJ6+SAiA56W5hgEOqRO
         Q8WRULDmT2nCmc+Sx+OySktnKgK3SWT+L6yP0ezjNb2xf59bzbEk6g3o0wX3lMpS5pdb
         LyWXi7w9mrpJKJg5660MR8qjUpyux7SMeXM5kae23oU04r+/v4H9wad6svHbpI+FSJpr
         Lg4+b/jha4RQF8+XUZqlrPYdGD1BWub+LoAUYUNdwmrkOamYw07q+CMFslBtRENki3Qg
         mI+lK9OcVjCa26+fW8MxCJB3vHQ+gPBFlkrk9SFJQGcWdUKgTyyphheJdL7Uqhx6aqZI
         3Jlw==
X-Gm-Message-State: AB4q+uHzWl1iqMP4zjKdLkg9BAIV9tK9bzSwgc6F2pnNL4PJHorWyUkl
	Oqi/UkQ4lkxKpTA/6vniwA5UINKuuJAaMVIksI/mQm7Ap1i87Z7JiQIT4TZZf+SG
X-Gm-Gg: AZFdTZegrfA2quo2VL180Qq6iM4ENSY04u1DtizsZ6wpi7VfY/FxQBclpx0vOw4zAZQ
	QjDYnJRz90hiUOzKwNWqorfg9oy87A5cDCw0bRZNxyAP4qac7Nuz0gh2AjhfqojF5923wH5eZ7X
	vfNwz5X2ELcyRy6Pqi9y5eeZDQMAcJgZSlSOUkypr2Qqhph+0zHVYS3E8ioaCdyFkIorAk403qB
	pn6HdiVk/ZXBeIwVmtCIR/zC55KDq1Sv3r7INoqChDzWCQyAMGvP2K2GwOJ+mnThacUOZ4PVKbo
	fe5HhSfiJjurOXhv7K54XZQmyD4OQqIczNGYl8bCNvEUe/MvlNWdhdV7TctUhaQmVZlrtRBqG7b
	OHAhlZ5ZnG9RGPMafN2KJCzod5Xxc/J/j8oPNNTUwZ2qRPos7la4Qa8G2dvgLJOrB8jPHdSzyGk
	V+sF29+GFAw4uUFfKEp4fuFsWr7+ESMh0Q+25EKDtmXUDzxGxdCo7cjN516iyOacEueC2XcNwrG
	xzWZlvvKY4D/8//DvJWAkP2OaoWohm1Tm5NNO1WBCuYE7l53KuUBM9UmnKLlaL9PCbp943Wy2LJ
	j0jLgcHqC9JJM359KDFtGf+GhC8WsxfrkwOFZ+1wQxvrK7IF4haD94Wk/aVLMtBQkBpUelWCDhK
	mzm5y+7WAL4l3rd1Akrdg12s7Yzde9qNGkH1+qepWdA==
X-Received: by 2002:a05:6000:2011:b0:4b7:66fb:b15d with SMTP id ffacd0b85a97d-4ea7f47eeb5mr2540509f8f.11.1797408709441;
        Wed, 16 Dec 2026 00:11:49 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:48 -0800 (PST)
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
Subject: [PATCH 05/13] accel: rocket: Introduce per-SoC rocket_soc_data
Date: Wed, 16 Dec 2026 09:11:35 +0100
Message-Id: <20261216081143.2332759-7-midgy971@gmail.com>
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

