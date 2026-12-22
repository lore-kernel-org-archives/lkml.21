Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942827;
	b=jQTNm3otyRf4V+VP9aeukPQBpGQppST19cVKs7L6vdXo/Xck2iqVQXS8Fud3id7D+OPk
	 7Z5hmyHhgxzfL+BBRgpP5MT02DHX6eyMLoQOPaseCc6FJVBxiUh6XiMtZufupI3zJ9w0n
	 6LoZpGOmCON+3BTIKezqhtQqPzt9cAPGE2pFDQIL12Lwt53FmJKJOf0vBs4IhrQuXEa0n
	 FlbQzoCC5OafpIpqEN3QBcjHDgsgTvR4Qh6yikW9k4QLmpDOfQNeMd85GSLH4II/SPePP
	 dbFFujsw3xPgJrZBvs0aP8ZOptWj0AKVCBXT0+4pK6ILo8AFZCDEOcN5WUS2ASv2oYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uzD21CSPx6gjjeqFYBqy0lE5bHsgNXfU0+D+TP1dd7k=;
	b=UKCUPvAp3LTlQtuiY/da9Y1rZMU75KLPSEv3Q27y2gMfHu3GdFEf3J1pA92NIIM1+/SK
	 oRfIWK3+wfecP/vKKlahJRCRArABm8CRnfRBTxaUfBauIaQ82lcjCbrvwHaZTgUak1VJe
	 2i50hHBq2+gJ9JEZcyNdhmQDnFgVaCYNwvO7OrkgNvqvBaaQ/e6j/Mteg7ERC3TvKHmjQ
	 6JMmOf50w5T5OYEjSwGCXq6Pewc5H62LGGbHyveCaQpdC7b7Dm03X/hobLI4AtDhZRcA3
	 yFttP9s6RXFL8m+Xz90jfoi01BFJ8BGy2O+1jLhOoeuJ59J9LiU5mJ1oSEV7H6NPVtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nh9TyhJg;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91EEE606A688
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:33:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91EEE606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nh9TyhJg
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so342042f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:33:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942825; x=1798547625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uzD21CSPx6gjjeqFYBqy0lE5bHsgNXfU0+D+TP1dd7k=;
        b=Nh9TyhJgI0qgFxOQOfRAUsaqE7kpCqNPaSPYmN/LFxiCJFO5dwbuhUS5z0O9tc6JX9
         csM0grzPSAmfnfJm0a7IVFOzXrzi2b6e4H0pWDb5oCAif4Msu34yv8YWXAbRbOBNe3vj
         4DGqD1uo0VL4Qd3SUPtXzVVkUVOpktlwDydahSI5ZZSv+av2h47q/s4ENC5BKGIrFFEr
         OZlK+hYBcjCf0yDCj1n+gNH+PT/aU+DpbcWJl33rlxMk/MmOqi9uPwqPIjYLRoRmw12l
         XNoZe9HhIKeDq0KrRbBHsAUnTub+2KrqgEle1Pbc6Ba4J3S6mUhIFBSatGPx4gddi/ol
         DuhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942825; x=1798547625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uzD21CSPx6gjjeqFYBqy0lE5bHsgNXfU0+D+TP1dd7k=;
        b=cGFhhmVuKGqSxZArWtjLLWN4e/ZYyMRSc+Gpj1keWHXEU/3SeXubknSZjOMMhB6RAk
         kKeXyRpYKn0i9ganmh7fzUePX7f3Y1Ml3spj4vi7jJ9Nq1r3Kv+jFlYKo7q1jtwoNSya
         paJUWzoXkZDDf2WyDW9OOjKnt38tvIU+LBCaoKOLXlergmiOU7pdbbjQuaGMQPbw8EZD
         0d+oxBmldrgnjBTYJtf7B7LvAcY1M2kMSBvUIaqpjrbD5Ls3R6qjSOKzwckzRJLKiNO+
         Pzy5SSV6l57eFGnPT88GR5hSnfo5DR49bIRdbg9TzdUBhxnRrD44ek7cSt6UpSsEfrr4
         S91A==
X-Gm-Message-State: AB4q+uEkNJ8IOO2gJ2MDsw8Riw6j1hrXqwluy8dBbtx7tBoirMboqlze
	fHyUvALjpftdLgl4UNy6K4mfelSMZ9iYpuXZytbTVVNkS4fpZp0xKjI4ssz1x2DH
X-Gm-Gg: AZFdTZfuS1OeyyZQ8jd9ege34+U6kRagaBEwc298S8lwovsAx3Ode8ZsPe7Nc8sqk6b
	KNmzRrE21O4aYKoJf31KajknNbOWklPkRh4L6DbZQLiu8LCNRBhKezHd7wWn0kgxUDblKH3ECsN
	y3lZJvN3EgD8WTaPPEq6Cg+IUZFUEUq75KZryz/Q1X2Yr9HZtyLrkQ9o6Fvg+Uc6LqW+irhVKi2
	VcawBa2nab0XK/wBx7dDJiFGHng1NL1DsMe6cO/Y1t9ZXsiem4+Wkv1/D+LnfPmgR2PTaUMe8/g
	/bGCkdX3rLUv9Jk6oqLPWgQtN7RqmnaoqLwAzqTdhohORXTd2UjwK5XFAuEW/sA3GHMyD85M/Ea
	OqBqxa+4cYiYeU+Ccmv7WL5HG0gC3r2ZVwUIvsPXaVNCnDlnS3lmr480VzYlM1MrKlvE4177H/i
	2YbopBD8lzsNX6UPUa35vNLIcBBvnnWQpeReClD1kpL3Fpx9bXG+yLO47NgiohUKCahkplph8DW
	P04nrSUMKGQ0QAEEsBregsC+SSkoSFvCrAJFDtRL12KSmIgS9RTJTcIf/Okpcjqji0doXY7dzTr
	RQoClNRUrK8Efm6Kp3XcJmx9lb62wyE09vTNHHeGik4hoedM2D3B0yrfPveJ4OQs0CnbSJ6GmK3
	x2EkRwiXlvyOMMIEa6dQZ
X-Received: by 2002:a5d:59ca:0:b0:4ef:a509:17c9 with SMTP id ffacd0b85a97d-4f00deea072mr2753358f8f.39.1797942824704;
        Tue, 22 Dec 2026 04:33:44 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm18859168f8f.12.2026.12.22.04.33.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:44 -0800 (PST)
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
Subject: [PATCH v12 02/09] accel: rocket: Derive DMA width and core count from match data
Date: Tue, 22 Dec 2026 13:33:34 +0100
Message-Id: <20261222123341.89205-3-midgy971@gmail.com>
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

The probe already has the per-SoC match data, which now records the core
count and DMA width.  Use it for the cores array allocation and the
device DMA mask instead of re-scanning the device tree for available core
nodes, and cache it in both the rocket_device and the per-core struct
so later code does not have to re-do the match-data lookup.

While at it, reject a device tree that declares more NPU core nodes than
the SoC has (check against rdev->max_cores, the size of the allocated
cores array), so the array can never be overrun even if core nodes of
different SoCs are mixed in one DT.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.c   |  5 -----
 drivers/accel/rocket/rocket_core.h   |  2 ++
 drivers/accel/rocket/rocket_device.c | 17 ++++++-----------
 drivers/accel/rocket/rocket_device.h |  4 +++-
 drivers/accel/rocket/rocket_drv.c    | 14 +++++++++++++-
 5 files changed, 24 insertions(+), 18 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index bacd4456d..1d96db868 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -7,7 +7,6 @@
 #include <linux/dma-mapping.h>
 #include <linux/err.h>
 #include <linux/iommu.h>
-#include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/reset.h>
@@ -22,10 +21,6 @@ int rocket_core_init(struct rocket_core *core)
 	u32 version;
 	int err = 0;
 
-	core->soc_data = of_device_get_match_data(dev);
-	if (!core->soc_data)
-		return dev_err_probe(dev, -EINVAL, "missing SoC match data\n");
-
 	core->resets[0].id = "srst_a";
 	core->resets[1].id = "srst_h";
 	err = devm_reset_control_bulk_get_exclusive(&pdev->dev, ARRAY_SIZE(core->resets),
diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index 97c028879..2fd114adb 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -14,9 +14,11 @@
 
 /**
  * struct rocket_soc_data - per-SoC configuration data
+ * @num_cores: Number of NPU cores in this SoC.
  * @dma_bits: Physical address width reachable by the NPU's AXI master.
  */
 struct rocket_soc_data {
+	unsigned int num_cores;
 	unsigned int dma_bits;
 };
 
diff --git a/drivers/accel/rocket/rocket_device.c b/drivers/accel/rocket/rocket_device.c
index db137e2ec..6753faca9 100644
--- a/drivers/accel/rocket/rocket_device.c
+++ b/drivers/accel/rocket/rocket_device.c
@@ -6,18 +6,16 @@
 #include <linux/clk.h>
 #include <linux/dma-mapping.h>
 #include <linux/platform_device.h>
-#include <linux/of.h>
 
 #include "rocket_device.h"
 
 struct rocket_device *rocket_device_init(struct platform_device *pdev,
-					 const struct drm_driver *rocket_drm_driver)
+					 const struct drm_driver *rocket_drm_driver,
+					 const struct rocket_soc_data *soc_data)
 {
 	struct device *dev = &pdev->dev;
-	struct device_node *core_node;
 	struct rocket_device *rdev;
 	struct drm_device *ddev;
-	unsigned int num_cores = 0;
 	int err;
 
 	rdev = devm_drm_dev_alloc(dev, rocket_drm_driver, struct rocket_device, ddev);
@@ -27,19 +25,16 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
 	ddev = &rdev->ddev;
 	dev_set_drvdata(dev, rdev);
 
-	for_each_compatible_node(core_node, NULL, "rockchip,rk3588-rknn-core")
-		if (of_device_is_available(core_node))
-			num_cores++;
+	rdev->soc_data = soc_data;
+	rdev->max_cores = soc_data->num_cores;
 
-	rdev->max_cores = num_cores;
-
-	rdev->cores = devm_kzalloc_objs(dev, *rdev->cores, num_cores);
+	rdev->cores = devm_kzalloc_objs(dev, *rdev->cores, soc_data->num_cores);
 	if (!rdev->cores)
 		return ERR_PTR(-ENOMEM);
 
 	dma_set_max_seg_size(dev, UINT_MAX);
 
-	err = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(40));
+	err = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(soc_data->dma_bits));
 	if (err)
 		return ERR_PTR(err);
 
diff --git a/drivers/accel/rocket/rocket_device.h b/drivers/accel/rocket/rocket_device.h
index c62d56701..922d667cb 100644
--- a/drivers/accel/rocket/rocket_device.h
+++ b/drivers/accel/rocket/rocket_device.h
@@ -17,13 +17,15 @@ struct rocket_device {
 
 	struct mutex sched_lock;
 
+	const struct rocket_soc_data *soc_data;
 	struct rocket_core *cores;
 	unsigned int num_cores;
 	unsigned int max_cores;
 };
 
 struct rocket_device *rocket_device_init(struct platform_device *pdev,
-					 const struct drm_driver *rocket_drm_driver);
+					 const struct drm_driver *rocket_drm_driver,
+					 const struct rocket_soc_data *soc_data);
 void rocket_device_fini(struct rocket_device *rdev);
 #define to_rocket_device(drm_dev) \
 	((struct rocket_device *)(container_of((drm_dev), struct rocket_device, ddev)))
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 306962f0c..c2de13f6f 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -174,9 +174,13 @@ static int rocket_core_hw_index(struct device *dev)
 
 static int rocket_probe(struct platform_device *pdev)
 {
+	const struct rocket_soc_data *soc_data = of_device_get_match_data(&pdev->dev);
 	int index = rocket_core_hw_index(&pdev->dev);
 	int ret;
 
+	if (!soc_data)
+		return -EINVAL;
+
 	if (index < 0)
 		return index;
 
@@ -185,7 +189,7 @@ static int rocket_probe(struct platform_device *pdev)
 		rdev_group = devres_open_group(&drm_dev->dev, NULL, GFP_KERNEL);
 		if (!rdev_group)
 			return -ENOMEM;
-		rdev = rocket_device_init(drm_dev, &rocket_drm_driver);
+		rdev = rocket_device_init(drm_dev, &rocket_drm_driver, soc_data);
 		if (IS_ERR(rdev)) {
 			int err = PTR_ERR(rdev);
 
@@ -199,11 +203,18 @@ static int rocket_probe(struct platform_device *pdev)
 
 	unsigned int core = rdev->num_cores;
 
+	if (core >= rdev->max_cores) {
+		dev_err(&pdev->dev, "too many NPU core nodes (max %u)\n",
+			rdev->max_cores);
+		return -EINVAL;
+	}
+
 	dev_set_drvdata(&pdev->dev, rdev);
 
 	rdev->cores[core].rdev = rdev;
 	rdev->cores[core].dev = &pdev->dev;
 	rdev->cores[core].index = index;
+	rdev->cores[core].soc_data = soc_data;
 
 	rdev->num_cores++;
 
@@ -243,6 +254,7 @@ static void rocket_remove(struct platform_device *pdev)
 }
 
 static const struct rocket_soc_data rk3588_soc_data = {
+	.num_cores = 3,
 	.dma_bits = 40,
 };
 
-- 
2.39.5

