Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854226;
	b=CmVn7mnCCGA8uNKWpyWvJRpLhvT/iQqSE03paF6yd9EkEePrOXFmLybdA1ID5V4ToxZo
	 1bTvmGtrlwWe+/6pgY/T/M5S0ugFGVqmBKUewgM2ap7qzhiQ1IzXIDY/oBPwjsw5GHDyy
	 Zz/dt0wLn4gZMfVUEjtQVEWlIdmr0IKuAhI2tkhXC1DwakD/dFrpq3q7LIt8ZmMeGZJbH
	 ++bTwLyr9mmnP2081N6CanOc3HLV6sA7ZSUjPMSoo27Dkaa/q7Q9ScihaVBRnPOlCVqgz
	 u7LxGO4UAoiUxrzc5a+qZk3Yt00eaiUyCrVLh0RuPSrZeEHPKWuVnQEbUrwHzzxOLDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
	b=gsAM7VwoPO0X9P3BiXAWsYepjdazB+e7ADPuetXvNzNIvvFurDh9XM5FQMyt32Iky4mn
	 P2z9oXONC1CJO/N/YoDi/lUVw6+A2suiNE/nlQy+nFVupeIjVbLXN6cowAmvsqC0vhtGL
	 IZaV8YLig9sVAPphFby70pRejzE3hV4+g6fAZXmFv4K4m88RqGvpGmtmhi5prHRuxA+uN
	 Ei1m9xNkJHekIZrDmAGdjd/X90oLqGORGAEfJ+O50/QfnoRleJGX9Gk89YjW34K1DT7Fx
	 wKPtjblxTXC4jTPbptUdihDurzaJNf5hNPacU5WPhzZmrm2FOzmuW5RrmeQX+ZaQ7QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XqnPnqBZ;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DBC8606A33A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:57:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DBC8606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XqnPnqBZ
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso39103685e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854224; x=1798459024; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=XqnPnqBZGF6oLqAvzXS6LLN1KNQRSU+WgJG2/ufjc4ryxFz1e8iCRgglWl0NuoyLP3
         fGbrwQrZpAXnPNMPMcSrmBa/tu/xaMUzToxmt64N6uVb5EVs8++gJsqjf2GHZt/epRmz
         G2xf6bhBgsn0ur2aVmdosmO1ML+Ux71JhxmCLa4kswB/QlYvrv8uj6zW43T43g4wkzaX
         NcYN+cwvRwnCtYp7m90xq43nZnAGf0i6mHVMr1J4wTs+RvVRxNGpME4vsm5V2MaBypcM
         U1icQ1SmQHzb6Ys5GxIRe1GnwoTc07n0QQeHCEAlOJ5jA89rXgFrNLfFdFICiqXKgn5m
         Xocg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854224; x=1798459024;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=oRKXjx+gn+g1ezBPFgQ2GEnYsJbBqRQHcjOKiH2Sgc4n2urtrF0fJucZr2PmRQAz3+
         TEqDjHzGpbrMNsJWiyuM0EjLVE7RJKAB+458x3kXGYHx14oKgQUG4x/IrJ9YLiQ6ILTO
         3xCFsSosq/JL45iVjv0UW2YTt/DgeFwls/xkp3Jdx7yXGX/C9Ggx1mXAFtMRd78n65+b
         MYyR5FIAIfOxezfP7amHyRau7XjFcSWU2HxIWT+JPReK3aDKsQHGXLI+RZIcRpPeQBHS
         /SCzBewhib706sgHlANGPeow9OfkESTbIsYadqqds41ltfAdE+5NAAWbrWZkOk4Zm1O8
         L5nA==
X-Gm-Message-State: AB4q+uGrAQUWL9q7vv8qucvg9WBJ7ly7Gxaqv/S0+fPNQGX6tS7otAoI
	VY0QbyBS+jtJVEh1sEH5V+S/HXOXdc4vWtbA1sL/9AmlSJnfYJ4Gof2Mx+yC5Tbe
X-Gm-Gg: AZFdTZdISABpUmrYGNwMT/x0CrZinbzaabji4Zil4v9YDP4mavr68zs8H5aYzxe7v9A
	fgz1vCmGA540DFbPeGPMp1ykThswN/dbIpUPS/+jVJvAHi81sRfE4oY9nHDWVmd4vi2eGn0UOz7
	giDxCBPzanAg0zTWKG1IsRFtPEJODNVgWSARxBjECjehExe4NE4UPggFk+bpsWnGdAA3Zjj++N4
	OU/32Hs8mLNYhrYPinc5ZAaRYKQo3Z7/gJ1saxUofg90r5l1dVuosIs5ox2vIKJxE42mYqRvH9Z
	W/RbU9MW1a2WcRXNhDMJne/OlfdqpjAubl25Z0v8r6HtMwgSlt7x7r+oANNu/acvgWZgU3FbLcT
	GFElQVzHbCbxpPJ6jvt6VZoDGGoLzy4nqYAa95bvkZOTpVDJmRdEsf7rSOSJfGXk852e0bDzhtt
	bt25MHhKYll9xs44GF9bbVHJDvcNhhA0MwVCOmFosd4mOFe7faPJ2yN+0DpmFtX7HoNoe29Phfm
	Tr7oPQsmABF9Cp5qqIZTBm1zGKDEt/LD2nA3YJCx/ikB13LSoxUDQBSo3uXnFiXyeTDGi0FgOwQ
	mK/8TdZ3TT5cbK75Eu4KqiQb84yyYgwYX45kc35v0a2sWSAkPSFwFfL2m3uMwHbLUiBMzLMFDiy
	8rjSyBzAcDGkoUjjggehWuyNW55TSqz6r71wf0WMrEA==
X-Received: by 2002:a05:600c:3b8e:b0:4bd:c0fe:61e4 with SMTP id 5b1f17b1804b1-4bdc0fe6621mr52462975e9.17.1797854224589;
        Mon, 21 Dec 2026 03:57:04 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm181775315e9.4.2026.12.21.03.57.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:04 -0800 (PST)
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
Subject: [PATCH v11 01/09] accel: rocket: Introduce per-SoC rocket_soc_data
Date: Mon, 21 Dec 2026 12:56:54 +0100
Message-Id: <20261221115702.99742-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115702.99742-1-midgy971@gmail.com>
References: <20261221115702.99742-1-midgy971@gmail.com>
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

