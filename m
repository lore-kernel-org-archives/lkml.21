Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947078;
	b=4+oD8d0S+QeupjmQdFs1BU0g40epPJ+3LtmpBj3GqdX0xtaWjF4OnDY4ynfbBZHXayv3
	 +ijXAOFR+mXmabO+Wt278SsOpwL4SI8561v2QRqrC7OM7Tktuqfi0oue3FHXB1ubKaVck
	 ZNcw7Cpff2SPnmmMKU3owsWWfYVHfe8W/ZuJqfrDSIuS6ULGJzk3KODBqLYJhSoJdmY+N
	 EWbezHgWX95DmuGh+8rAV87Fy5td1Yqph29OjBYAu4/SYN1nOJAjcl7muhX3CWRiS/Gyd
	 AivDMeUUkeOvvlPTuHsAEhZCkEOSok6V7eX2qp2I5YzRuI4y2uk5euF5wxl1QPubZ3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uzD21CSPx6gjjeqFYBqy0lE5bHsgNXfU0+D+TP1dd7k=;
	b=ksDpfoujYelgqYw+jb61I7zjqX8yMaIyvwp3bGWYFI8JVIaku2+bcGAhiRZlJoUHhmiU
	 H3zhUqjqi5Xd+8Gqkbqv61HC/+IqHRr05a7245eF++4ad3Hk0YM2fVwE/EWfAdLUDMEzJ
	 YF8j2L0WbxJ6xdwNeOQt3tgx+4eUxAw/3qwIWcT+KMZLCBM2cv4QmSSR1UMbWylR9+drx
	 8MCFJYeLzN0ICAh6+BxjHJBdtDEPL6APnxTo6Gkh0r2BXTqncokpNeMFROnM4FD49Vlzw
	 zHeKWB53Z+REZ1XRMGV4Wpj96kLqSoce2LZxd8FIryy+K7+boiY1y836Ch9mDsjK4Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hxJtbL8Q;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F29F3606A33E
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:44:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F29F3606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hxJtbL8Q
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ee4098b973so480886f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:44:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947076; x=1798551876; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uzD21CSPx6gjjeqFYBqy0lE5bHsgNXfU0+D+TP1dd7k=;
        b=hxJtbL8Q/UaqbswLocRJCEooVMTRvx7Cp2+e++2RQFN/xM4l34sXPsggzDexc975WA
         b6BSpPcvu8xJe+hNUf9meOh5EsqVEVXCe6FVS1ivT/ZhsRiDC7mDwrgJ0tcCIr+AliV9
         /P4Eu7LySlKBLBTookdzJX7UDwz5vdlABQ+VDcn9LiKLcJFYH4ca/KHfH0imXPWO053d
         vA3snhXAXvCnqlDSfE0Yro/HflcdyFjG1XPPoB+Rmuh7IIdcCVTP6eWLvg0q6hVpcBnX
         KO5hNt/QEXAB44gJwcGRN34Rx29m5BpsEaN1hmuyK8O9hX4bbU060gTjbqsqXrJIqCiY
         ZRpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947076; x=1798551876;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uzD21CSPx6gjjeqFYBqy0lE5bHsgNXfU0+D+TP1dd7k=;
        b=f7sIy9kj2Mysh+TyzR98iNuJDGVM5c/ZeSEPA0PDoVwqxJKRfJZlLYjYbteNrH8kW9
         a4djCNmvXdM/68YgGIQN+xBKp4cgqPJL9j9Wvprm/aTlOp+g44B46TdR5TRI1+nE1+oW
         CA3SZH5J9F+5Kbod3t7s4zFyuUMlDCIIwtvfrlVCnz1QH01DfcbM1oZuVtaYKexW1raD
         JTfEXzb7FFZLwm5ghTScjOkSfCwDfkof7qezzZ2h+f6EqlO/j3CG1Rlic+cFepGKw0mN
         0uJrlmKJR4wsMQam167NX3T7nt2cRH4QV3WciD+h4X7Wes1ElivZQqVs/HnmMTup+nYC
         fvlA==
X-Gm-Message-State: AB4q+uFtXBL85sQxxUPqPIAD92kvQOf+eWwo4jaN17zNIDSgIFJY+h4r
	DEw2qvG3prEQ7RWYrXYdoQgDOoQ0yqLVC48hQsIZEaFQ6YH9W0THT/oYqaQxXPHh
X-Gm-Gg: AZFdTZc7j590QQjZDo2BcDwKpuzc7vB0c4D1D843plSNN1aVPFhf6OVDJZ7oSFXBFMo
	+rZH/CY6a1+yt14leixSVLFUO7/utJG/Q7HYxFxrIrtzRZZe4di3pUpb8aQ4ikjYWBYpvF8Lic/
	0+8aSv127DBVDkx4dOHqWauZWcwBgafGSD+31yKq6zC0tluQYknxIT7YFkXqi+S6r/Sf/nl59lB
	Od8PPxAsIz/SGzIep/LyD3os9O7y7aVOfilWARw/vhMKYyqmfoYtQfkcJ+vbfLyBLc2RQB0qapl
	VuK9dLR2LfX3qrEIzQ8ESfIWPCX1m6QndETdhlRHhN2625g3Rs4buYXvFW+sUxoxInQU7hpfY+4
	2eYO/68krtkwJf9fmygfhz762BTmASTeQkvLf8LItwpshxSj3fpV6DvPp4J5eBZu6MIFVvz8NsX
	kISy7YGRW5lsP4HvMj1NaiI87pS33ATeiHtZnXYbQfNgYIgPAXdnMiGu/rTqOPrEyT03LCQ4/ia
	0t6etLQgouFOAM7a4ToMhAhUCtEf2TrCcCKuqXo7262n1JnsoYDOU2I8cW7G3+tsrAiOxx8tW5X
	n9g3B7UT7UrQNp5WN/T4+nLwa39N5Zh0DrhfBO64bzBl0DkKNQ3qJmiJrkyFoPZsklP5GrxXUg0
	JgpMDCH0EvAtNx6h3z1Wg
X-Received: by 2002:a05:6000:2dc6:b0:4f0:9204:4e0c with SMTP id ffacd0b85a97d-4f092044eb7mr3062291f8f.30.1797947076252;
        Tue, 22 Dec 2026 05:44:36 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm4957654f8f.15.2026.12.22.05.44.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:35 -0800 (PST)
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
Subject: [PATCH v13 02/08] accel: rocket: Derive DMA width and core count from match data
Date: Tue, 22 Dec 2026 14:44:27 +0100
Message-Id: <20261222134433.120031-3-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222134433.120031-1-midgy971@gmail.com>
References: <20261222134433.120031-1-midgy971@gmail.com>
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

