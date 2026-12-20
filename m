Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808395;
	b=ASOlkQhXDZkD+VOMym8bHoDCkNIYc4VyW+BRnWUMaIpHLQ+zy4LIjhL3z0C+40K8rXcl
	 hDB/fgil5yYx6HNkCIi6eF1FLxpqMWkoqYc9m0eM515FVhkryZcwH2XjjfIp93SGQbSh+
	 BJM+JOqTtHbEL3fFStYbEd8CJO0sDmylEu9nWI6XwnSqGwbPec42oSgQfxTzkSBu6YGPL
	 /a3T82th8SNGqSBog/sFM54FgjvJNCb2ITDlnkxi/18rt6dvyDyVLHdcULd65MfZ5/aAZ
	 ziznWYsX5tH8rljo2govsYlh6egEVDZBnhGK0y/EEb5WEWUOX75c4LdvOAhl1CV+SKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
	b=BPPx1tewaAbqAq0xuxtrkGiO3WZ1zlzwEp//aj/HfrTRkW2E8IF9bX0KgIvqqF46KKiF
	 Y2RlaeFypT0XE8CS4iJz18bVrMSA8DN+5SkqvZdWM3yBUPzldHK5tq3z8UaQgYfz9rH8x
	 teVy3/SvwfjlhysgdAzHsTgn018KLf32SftLDcBY4gmCxwsefV+YKoZAk+CQge3FBLNhq
	 2437TPG2LkwrTJFg10FjLq/MI9NtBZXjYzdj0DA30rnjGBc+Vy5fnPT/Jich5SyS14B5y
	 iyAFse+cZ4v6yd1hsd9atYf8nz+tuUghq72yh1bcXSK6leGgyzM8stOAv8t6AZKlF7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y309vpqY;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A76606A69D
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:13:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56A76606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y309vpqY
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso8083045e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:13:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808394; x=1798413194; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=Y309vpqYMEQRdpoBw+2Lnoz8rLnYdTST6Mqnc8OOq4JHIC1Y9vpGWn7gBs+kq/ggzw
         Rvi49PkQwESVlpNYmFqYgG7WuN3SanvIJiKA9Akpj+/96y1PDWwmS4aIpveFKxYFeh7f
         oD150JhaooP63oXo7meYQ9XrHcPjjUpL+hejjjiGb9u02+Oc6AGVUj4wcDd/67KpSddO
         cdZIXTQi8jsbNKRHYaMtUJXZpT3VJW7WARBvbmpqy0WOezIvAMjDD1lznuxGYXQArCpu
         KSzONnmfrw1Ks5exudpYEj98heRCJdbcocWls/NIwhiVdQTiu7siaY0H+r3s3lbSsgfV
         GAAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808394; x=1798413194;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=QdRgDV5Ho0Gc3GWqX+HBB0slr7iCeGIEBfFi1dN6ff/pxzW+vIXzBNZZgwt6639S2U
         Enyzf6Z/XGZsrQDc1Z4MhkE9DB6pIlZoGfz7OUYwAMZUdACgHOvTr/gAL4AEhu3kKBGn
         2b0xM1XBop7RGP+fQVt0UchnyDrgK7xCLA63ZJ5rwZqe9jhAL3gzOtoQEsRxuZbxfcLd
         GVGvfglkvrTg/oMj7233pX22htcovVUPvCmRBlgOBdi5vTFVyusovrYhxN8JbctMMsav
         XPjVgX6gDiKv6oAt1qraSnOtrynxbkj0x0yv71dBW2Hsw7d8uDjSbroOPpIP//uFZf4+
         XLbQ==
X-Gm-Message-State: AB4q+uG/xBAbFUgEfoEjxpJ512YORFaFpOIFcV+D6Hag1IhS4RIR+nyk
	QXZGZPxuKuu3FItbge844jWuX/2VGzZBqfBwm7j/98cBF1ea45JKo/psp6JNFNBg
X-Gm-Gg: AZFdTZcjGhTADTO6rzBl/Vs6txwuQRHs7ECLUafcezdzxy98M9jvoiB651UKP9ldqIv
	kDn3MQL/6F9Ma4JRykWiUUy3pu2XUlzXBowP59K+7ZQepxJ/VjbiupaT+nbHcVZvnHXZDcnPSO4
	GmvaSxdDXuAthx4Z74gugHZcrXZiHNh+YXXgoIT7DzHFTkO31U0uITFpvVR3RtCjhcEngSiohjq
	vHHtIOWJwrhjFYDz/V/+FFA0V+lYsCVnRFqiTBavPpR8b28ul7ilXDPANJCKxMdpvLylBzEtt5k
	5BmCf4PVYjyHpPAZYOKJm8jfPkXhBtwZRVZClcnbQ1gLj2qxeYe5BFCNW0Pq+DxajhGdrR45nNB
	4KKxmXWc2T6moFQUIrHd6PyN3nIKKZ3zZGEXq9/EdoLRtI/g7WFf9z7uTofDzEX1bqIklGwqedA
	hKAi1/Iod6Lp47I0lKV+fWUVB3TxrEBUCY3kLPXXJZg06iihQDb1UXconWZSEvmgnd3r/1DXfVy
	bn8SA8sOkmulw+vSP/nYoqbJRixd2sxgPS8rgvsP4yNh2AjMmT1BybZsDdPlsNuwQ172kAzqRuI
	H1eLaSkOG0OZz5H12gQqsuUKHCnbVyVNu6FSl+yxVbdva3j8gHCZPljagIwol+aoLakYppyptAM
	GHk07hIiw5M0F3yHUIOAsewdE
X-Received: by 2002:a05:600c:6212:b0:4bd:a1a5:ec5e with SMTP id 5b1f17b1804b1-4bdb2571d42mr82470225e9.29.1797808393720;
        Sun, 20 Dec 2026 15:13:13 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:13 -0800 (PST)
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
Subject: [PATCH v9 05/13] accel: rocket: Introduce per-SoC rocket_soc_data
Date: Mon, 21 Dec 2026 00:13:00 +0100
Message-Id: <20261220231308.40951-6-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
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

