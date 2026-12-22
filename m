Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947077;
	b=ML/haEz7YAfqT253fMW7DUxa/fNLkYdGh8HhK7n50e9AUVVpdg8EcxtvJvzec2Coz3X9
	 9PgjNgl65LhRl16NDR6gunDXc9iQWDU7tmG4qorpGkQzjuLZKCSF2rYbLfL8pQbVktecO
	 jVA02jpXMOQO/Y1o7YswXh5U9P5ShYbvUlU81XH0N8y8KM/OkiIFh+aB3rdZkacQYTnbS
	 7T2en406ZPovROtc9tEwXvowLNfCNtBB8fRwjBc87vEF6Tg+RbiJrr0FKW+JQ47YPkcCI
	 +qTpyiqGI6fMeM6Dt0dOplmab2dAbAmodUJ6984pK3g4F4oaDiCS+C2C4vJye0n1xxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
	b=DBwszdqRo1xms7jG3WNITNTOJhwcMhZCqmRPeC42l3tfnKb9kFjeC8bS0eq1ZpESSzMT
	 /IT0jO6XIgL0jspuqj+dAtcdct3F7xL07KhnkKUufqmZIUnAk1SSD+cNvpkBM2rE/K8G1
	 xddq4W7kRH/zhSa2iz/aHAImJ/TwjC+pRZRiQvPGg9N6MycScuHFGfKWm1U9/uR8TU35c
	 RHsMjBz6BNftvQYcNGECuWHLMPF8DoQYVwEKLgrm5Jxf9ajgCWb/pxz+azdwai0/tGTL9
	 mo4EwP9mcAJ/UGIewkJ0yF60e/yBgw3Rd5MJ4e/UPuVdr9YksEjpxAhpAg+vz1FD06w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EnwaPutP;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3536C606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:44:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3536C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EnwaPutP
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so5122265e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:44:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947075; x=1798551875; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=EnwaPutPYvRyMRxEQKSVLpm4dL4uELdh2dy4RHIIqkFCcrtw5ACDMx/d0H2rBbiiOI
         DSDsusc59DufKV05ZmxmIODJlfGvpP7otBELuIgYHKcwwxMUVP8ChA2Ryf9IpBEFpv+5
         9IdIaI2w1UXlgHyMSdZW242dZmDkmniCFg2UfQsM7hIh4+20tcJxHv12orKQIX0IpmRn
         Xu24roIvy9PQkejXLRke3ZH+s5uHawo6Z9UGF4ACd2SeNE1jLKtYWQIvXLHoyh1U16xb
         xENe5B7SHDrLJL3TfH4mTeVKqUSXz84cJJu9645H2oQxhutc7VGGjJ7EYSL0Be+1IGLi
         DZyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947075; x=1798551875;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=EU1Z+BzngO+YvP7sRz+5sv68sqQye1D6kAuYc0DSMRYPq9hNkOh9ICvItKHC4C/Cln
         FBDqmhR8vnbhCkSMuVRcKJ0NdQd1mgbyUEWzA5kpGyz17+YYksTziCXOR7TyAwtHQydN
         C5UHxA4POTMMsdmRAJhWNIY0x0P73rZhPulU3uybthhB9SdqKU84Fz3K/RF4X1TyNOTc
         q3Bbxw5yhcJkD7+jplrVpLFEYqjfO0YxDX5fmS3OoptKg3BXPq+j9HVT6Coz7SFsEUat
         XwrRvS3Fia67qJw902FrjxeclVjhcW7n5u+mRiKkB7/jrzagxExRXKdatAyco4vswuI2
         yLFQ==
X-Gm-Message-State: AB4q+uFYo6RhflAgxE3TQYXPqUCbEZys4qjES4iKyw1RBmTjpWbNsguH
	IWbadZLeVtMAK+Y+YXFbqMwktESeHd5EbRC3bUkbG2uLejvIsaWTkxVRTi9Lc33b
X-Gm-Gg: AZFdTZcA2k0Tn2vPXCZr144fZVk4KcSPpUBXAarQP6URbJxNkom9pjBl7EIdQlH/4Dq
	AmeZjpDEaJdMD1knZY0n6dLM+dihPrIrYHekLQke78SkymD8sgQlmb4T3FlhhHw78mPFfjNoGkr
	nWCl+vMknnRckZeUIZYDqYErlsX72ByLxo5k1jvAt8KCqkkLmKNs+UqnEOILN2dO1dBnQfrq9L/
	XKkP6RFK7DJA9SGDKQWuT6ZfewxJ5Id6QtlFnsNQDGNt8Pq/t9OlmTx2WH7eU3wufyGUg7Q1E7f
	Txkuw3q49JeEuQUa4lLZ7UWVxyzxSzDYw6yNTiOnR4DqopyCnYXfht7swQ2cpRcIlXMyegpRNO7
	tTU+7Zc5DtJgCPGEjdwwhsNhm4ejO3vl2aTho/UGNS0h5c58wJN0oZY2bdozxppKT1A/7+fzZTI
	MSVWytE6zIsxDi82ta3d4Q4dKzVGm5yLNi0HtnZ4zETBWv9fPy6EDWfXRN5HFAeOVRNlZO1QXSm
	dJtgcN//tlQ5YDuLFIrRAn709aqNA8Ao3ebJspU4rN8PE2+qe72pPxH7bIvf9gSJm5EocRz/6ea
	sJnaP0yAhlZhflQnUgDXoqZpBHl8PX8n8oVdyKJpy7WaYR/i7TrL7YEaIbt7hwmjvGm0TanfgAt
	NWl/rvhpAd1NUsAI4RbnB
X-Received: by 2002:a05:600c:1d29:b0:4bd:cc48:2506 with SMTP id 5b1f17b1804b1-4bdcf8cc1f5mr35984535e9.15.1797947075522;
        Tue, 22 Dec 2026 05:44:35 -0800 (PST)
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
Subject: [PATCH v13 01/08] accel: rocket: Introduce per-SoC rocket_soc_data
Date: Tue, 22 Dec 2026 14:44:26 +0100
Message-Id: <20261222134433.120031-2-midgy971@gmail.com>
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

