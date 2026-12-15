Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331418;
	b=yFDcdeVMhDZCFj9aLB3Ew00sIQqRsds0fnSJt0pk5GXbBpHiL42KG8WHRB4PUE/7BBAR
	 rbBJTmptQz+1J7eJyTdqJIdGDqlb3QpRxmq16+WA/Atbw0hD9BonOGPHKKepuPg9VZM8a
	 x3FniQ9/Y61ID9KBIkR6KMSYzjLcg0LKUiRB8ODjmOQcX+K8DJV+e0/bS9YV95WfObyQ/
	 DaIxbJBCzYHXWq3++cyd2Y7LITUxUeeXttSxn5Ji+xr4NX6csKMvIWKHD6DB57c4iHz0Q
	 NGQL++dRYL4+JpAWcnsoiWtaJQBHncQWWcVDPaOG0GnUrHutlZk3d4FOYC0mnNkqH4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2YOFBrWYYEdSIo4WqrVIyq5vRPwCFclD54Yi8MRjAM8=;
	b=H6CItqcUVk1gee7RNt5EsJotEHXlQts2Qp5EmMwY438TKmrctTNFyiZ5VW9pXr+kXmnN
	 53xtVirQgzvGR8LxOXZyb8I1ubLGNwjO142uqA1WU3XZUqxg4PP+aYVtIT46c9oGazrjG
	 XVj6xvgZO9iZU2gUjSMaBWfYZ+dhVeYiQYrv+DbRKjEifOKCJkSaRxrdXjK6ny8kXw292
	 OF7cPujs9EJH0muUmNzmYHYvYrutjb/dYat/dQg6XOYSTH42GaOaliQtn+S+5qU/Plhf5
	 2Q/PALGo/zmfPdQrTR9bOSJSVO8oGG7Z0BGVk+pAWJ2auowYKaEukFI9MbUcXG5xhOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cHIB2PNB;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B131606A686
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:43:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B131606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cHIB2PNB
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso313932f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:43:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331416; x=1797936216; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2YOFBrWYYEdSIo4WqrVIyq5vRPwCFclD54Yi8MRjAM8=;
        b=cHIB2PNBwGlW9NWf+0xHXinKIfmpdAskjsFeF5ZVG6Tljy6DZ/Wh86cc87+i6J6sKa
         xLyX8WePT2QeXKrDuiVRuyIEHj8WczUbXPhGICH5qvCmeB9rkA3o7lzRqD8bTFPZ7ita
         MR38jXTMbrdunIqChG98jXUaR6dEOzVh5wBH5eMga8HNDJdad2Tv2wtmcduhocZ8mY3T
         PruYupeYnTqAVPqfOD66Zx0QfeGZ9EiiM9tpa3JK533yAtG1kbbRk7iDackFwrAUdqL6
         YqlSsRxb3CSw/dzylc7xT4HVDwD5LqfU4x8oWweNZ4wPmLDglEtTOWNTmV1sbhsPOCiB
         0Q7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331416; x=1797936216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2YOFBrWYYEdSIo4WqrVIyq5vRPwCFclD54Yi8MRjAM8=;
        b=jQJxMa6n19isDVroPenGBqkpufhMvIJ3VJWSaKRDPyM/Y3tfM2SwdWBooE9Bx6tbDz
         O933cBfoTF/EyJZRnU8gJyAZ2I1+4StGh2NuZrAhH2KTSLKdgszPIlZuICKafCHOwiOf
         3kBOLGeSMUs0uau9po7fi6TkrgrrsVauWfPSltd5qVVufwk/Jsc8FCbHM9JFSmrhl+GA
         N+tPiTwhMejikookjUKBS2ECQ0PLowPgOVrDrNyerlnDMu8SiXC99uaVBd5RvuwFIOik
         mtGkqwawQj1HNxbYIC31c5eH1QgdNGqC7ea4JgHk6aVr8fu+Mbu7/qPaK1ADBNPMgVFY
         /YZg==
X-Gm-Message-State: AB4q+uHNTfRwW+SSHOjnVqSavkgG+zvylroW3Z1yJ5hlqIl2ybAI4Ihu
	FV09gSE8Ofe/wTXKouh+mbQvrX19g3j0oZPDWzkji08ZCt9ut4TDqFym1QhPogm4
X-Gm-Gg: AZFdTZc71D4WSnfZN46iLPmPOl9eCGzA1+bUnP3PLry+AwOc7TlirgUCXjkUsQvPW1g
	RDWJgRNX1OZL12tIaPPeik4cgl8M0IZkf1qttKulVxsIkv9yM06VQZGuZ1W++xjdjvTb5Atq/Vf
	X12V3RWR9sn0YhuL0srKkVgqwAyr7WZwP2RtiDzmuurEZPPKvDiwhvMJEG8kE3qFgLfCMwgT1r9
	3f80e7EP5DeFlHGtY9jXggcxwQlF1klvzTcF1o7a7lbRdbmdvw3RQygTo7J6CRSe9K/mDbEChps
	hSbfWCjPW6u7GzRk9ww6hNOMjAFcb1/A/cqG09DXnIehP6WJMQy6Puq2yeFu0HGmEJTKaWGYl0K
	DBXjCJBk/y+WilasSz2MxXrOZRvjzV+N6Spt3V3YzRBwI3heJLtQimSVHmbS+9epEwko6yJFyso
	UTw1gdfBWlrrWQdRmHclSMBtjELLzfMdhEeq2B2qwWtHkl0L3m5pApTQ7LlxAbBrCaGzH3hY9Gl
	/F1I2/Mcy5JKbQqsS5uYORi5GFLylGuhfs34syk0/USpgsd6J+33lool7PZBFnDZ0Rd0jGHy95S
	vPcQRhhQK1bsXlOIB9/2CSv20Fx0dJ6JLEhusXITttBWlN3v7Eu0CgKNo44iS/+kpQKAihionwQ
	=
X-Received: by 2002:a05:6000:248a:b0:4bf:4439:a67c with SMTP id ffacd0b85a97d-4e92363410bmr3106204f8f.15.1797331415681;
        Tue, 15 Dec 2026 02:43:35 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:35 -0800 (PST)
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
Subject: [PATCH 03/15] accel: rocket: Add RK3568 SoC support
Date: Tue, 15 Dec 2026 11:43:20 +0100
Message-Id: <20261215104332.1959585-4-midgy971@gmail.com>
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

The RK3568 has a single core of the same NVDLA-derived NPU IP as the
RK3588, with a 32-bit AXI master.  Add rk3568_soc_data and its
compatible.

Unlike the RK3588, the RK3568 NPU's compute clock is a PVTPLL managed by
TF-A via SCMI; start it from an noc_init callback with a real rate change
(an intermediate rate defeats the clock framework's unchanged-rate
shortcut).  Powering on and de-idling the NPU NoC are left to the power
domain (genpd), which performs them when the IOMMU supplier is resumed,
so the driver does not poke the PMU directly.

If noc_init fails, unwind through rocket_core_fini() so the core is torn
down completely rather than leaking the runtime-PM and IOMMU state.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.c |  9 +++++++++
 drivers/accel/rocket/rocket_core.h |  3 +++
 drivers/accel/rocket/rocket_drv.c  | 30 ++++++++++++++++++++++++++++++
 3 files changed, 42 insertions(+)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index bacd4456d..336354524 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -92,6 +92,15 @@ int rocket_core_init(struct rocket_core *core)
 		return err;
 	}
 
+	if (core->soc_data->noc_init) {
+		err = core->soc_data->noc_init(core);
+		if (err) {
+			pm_runtime_put_sync(dev);
+			rocket_core_fini(core);
+			return err;
+		}
+	}
+
 	version = rocket_pc_readl(core, VERSION);
 	version += rocket_pc_readl(core, VERSION_NUM) & 0xffff;
 
diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index de71749db..db5f9a8a0 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -18,10 +18,13 @@ struct rocket_core;
  * struct rocket_soc_data - per-SoC configuration data
  * @num_cores: Number of NPU cores in this SoC.
  * @dma_bits: Physical address width reachable by the NPU's AXI master.
+ * @noc_init: Optional callback to bring up the NPU before it is reachable.
+ *            Used on RK3568 to start the PVTPLL compute clock via SCMI.
  */
 struct rocket_soc_data {
 	unsigned int num_cores;
 	unsigned int dma_bits;
+	int (*noc_init)(struct rocket_core *core);
 };
 
 #define rocket_pc_readl(core, reg) \
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 62ca2b209..cb1e16bc9 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -10,6 +10,7 @@
 #include <linux/err.h>
 #include <linux/iommu.h>
 #include <linux/of.h>
+#include <linux/of_clk.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 
@@ -252,12 +253,41 @@ static void rocket_remove(struct platform_device *pdev)
 	}
 }
 
+/*
+ * The NPU compute clock is a PVTPLL managed by TF-A via SCMI; spin it up
+ * with a real rate change (an intermediate rate defeats the clock
+ * framework's unchanged-rate shortcut).  Powering on and de-idling the NPU
+ * NoC are handled by the power domain (genpd) before the NPU is accessed.
+ */
+static int rk3568_noc_init(struct rocket_core *core)
+{
+	struct clk *npu_clk;
+
+	npu_clk = of_clk_get_by_name(core->dev->of_node, "npu");
+	if (IS_ERR(npu_clk))
+		return dev_err_probe(core->dev, PTR_ERR(npu_clk),
+				     "failed to get the NPU SCMI clock\n");
+
+	clk_set_rate(npu_clk, 600000000UL);
+	clk_set_rate(npu_clk, 1000000000UL);
+	clk_put(npu_clk);
+
+	return 0;
+}
+
+static const struct rocket_soc_data rk3568_soc_data = {
+	.num_cores = 1,
+	.dma_bits = 32,
+	.noc_init = rk3568_noc_init,
+};
+
 static const struct rocket_soc_data rk3588_soc_data = {
 	.num_cores = 3,
 	.dma_bits = 40,
 };
 
 static const struct of_device_id dt_match[] = {
+	{ .compatible = "rockchip,rk3568-rknn-core", .data = &rk3568_soc_data },
 	{ .compatible = "rockchip,rk3588-rknn-core", .data = &rk3588_soc_data },
 	{}
 };
-- 
2.39.5

