Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414829;
	b=vajqsldR3hLwEl/tdt6RintXG3bcsefcxDGD74I7JZAq7cnH6nqEk3gw5nDt5pV61f2M
	 P4TgvWVxTK0gaJSZ9KzkIVGiqUgDgqdJyNN1Jv+4dVwXPRTQCsX2JyhFeVqUOR5HLKosH
	 LsN+evFLN1V8IgTf+gyaw9ZZz+jPkJb/o81d858ETzdgKhL4n89Jt39CVFsUcEtFjG6fl
	 XNj8K5O1wVmV7rd/VJ83x8Wy5E43aMN70bvrkTYYvtslEAkNi/NearO5KHrttU0xnVL19
	 el1CB9Qqhqe6DWq/jRMHaqjqrp23YBgMCrRi2pSpODoJCQgCmqPoDOFNmggGn23bb+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
	b=NWv9i6TKygCsvvM+4sAaPbcKigybqfziU2A9bH2C1kGbcxZOSZ7H1TTLabXwez+JdAQh
	 lvQTbQxFLltDFyOLwr3CbPAaYNgMaKQW8o5HEf80TIjqsR3ND1MHID+Q3Kpuymvw+bXkj
	 gclq5sz0g3SNtz9enNml4flMOI8UuX1HMCBRru8zTMfQF+7A8J2X5I1dO3VZiNjTwbP7S
	 9ohy+HUB8ViUFSb4Fq4Xu6vU037CWGNgzsDtbLa3DWgb2Y/c7VEPra2+nw0bGQUaLd0a2
	 TdN7tZJgUtOF9jLeqYnxiBIaLOfYu6Urg9IKcditqvxKliohu1IF32lqgZMf9WKbwLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pt4F+jtx;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD2E3606A68F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD2E3606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pt4F+jtx
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-492f0a1b685so1495454f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414827; x=1798019627; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=pt4F+jtxqNa8X0L/cyHQkKxY5I7Fn0U6qo54iwPw7UzBy7UqutL7TaH0UvtgrusqBN
         kTTtxqQrzUEHlnxYO74PBobDL0CeMvpUJ/DnywR2RN49xfyu9w/yBMIwyjYMxU7Ha0M3
         Lk12THcuygLvi+IKYg+BBVbQ5T9DlmA4xGP7pl9Xk02ASxadljTmVTyV83HWOD26b3Mc
         FvZohZD6HdK3FeE5H52ys9LqXQSiTAfHwhiE2TD+d8Xvh9x8GNCtd3PFvUQbUBzDa4CF
         goPNRtV3D7T1JIg8cFzRt1vY1tLqDg2a/4qL1SQvK8aeOG62mDCZ7fPv8zypFoSecmEc
         61ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414827; x=1798019627;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=SuFyfgWDWyFS1kz/AUCaUwmXW9AhkWR5C1O6ZZJipOiklsXc3WHRi6AJIm+JPmI/zj
         XNbpUJjuWmw0CWAVSiGJgGY/dnwTH3EBomP3HILlftAvSajlmw7kizrODt3lOVDULh2X
         ay2Qu1+gkovaFIq4FRcfpi+G/2x3XoouRNkDMOrQ8q1VBUHRRT7eM76I+CuwIl0dJv+b
         4whApV4A8IWq4jnUIJ/rMxdSSSKMckgLZ8MuJWSuH107gvJWkoTU98aQL3KNQa1A/bNi
         z2bJP88MTGoT8zdKZ+9zQIaCwRF3dq9T/d4zDkz+Mc3uYSSelrr/kzW4b99wCKfWEXUw
         faBA==
X-Gm-Message-State: AB4q+uG5kErYPd8oI5qvJSMTSuqgmmcg3a/FhqIc2eaOSuqPCyWhYCdO
	gwiym+YrgSIhXay3lPQyg24CbjlGDaKCywhdKA9jNR3bva6bULpXwk3900wmX1PL
X-Gm-Gg: AZFdTZflJg7rC0jtv+K3BlYVNuUbwcd2MoMaInPoqiWOv0ZBohCe7fz7MZwdqDTVh8H
	ys2d6BZurefM51mJ5izP9miFjj7oIu+Y11iiBSm7FIxg/5ixTpqV+i5n0ACw/5kbl5ZGTSrmrVn
	3fUefnaXlFrRanIDcJv7/AB6vYMLUkreqswloHRRijzdPmSjfBMl/xzAFMVO55t7U0IA5AlMX0A
	tx8zAw6L6+u7jb9WI30cglRIaAzdWeeIfrWx2GeMq7Q2MGh3Zr4/s3jW7Yw3I4hsLE3Rg60MRUl
	OPEuIw828Gfp62TPncS9CRhAY0G4tfHfBzQGpa9BAJiODrIK07WOGSrOQadvb2s1JjKHJHRrSKZ
	o6sfecjne1Qvq4ZsYlIMAKKQ0Fd2tEp6dYSchigWGQ5JNFMh/hn2CBrxEtYu6TIYR8FIgcalAFe
	svXuAocIl+Xf4PF8Q4vhRqOoAdAKw1wRJRtoc93mxuuzWoUSqpN1ES1ueRKJHIK2lLsrKDCMY4B
	l/Xrz9G1xSm7oqwWgJDp0buaKlaNnPLI3tZkJ5RKtKhflCBx7t0PYGFqbLr95MI7Wy7KG9miAXt
	pF6J6eeEeZ7n2oQ3Q+UaLeR266aZY0qHnEXj0R6qaa+oNO33DgEEO5sJx7YtCNnvI27tB/nLEmW
	qtT1l2ACd5mxABdtsdKjL
X-Received: by 2002:a05:600c:a00d:b0:4bd:8175:c4ea with SMTP id 5b1f17b1804b1-4bd92d06ba8mr35996665e9.7.1797414827152;
        Wed, 16 Dec 2026 01:53:47 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:46 -0800 (PST)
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
Subject: [PATCH 05/13] accel: rocket: Introduce per-SoC rocket_soc_data
Date: Wed, 16 Dec 2026 10:53:35 +0100
Message-Id: <20261216095343.2504526-6-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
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

