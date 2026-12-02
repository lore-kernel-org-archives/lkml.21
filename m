Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206051;
	b=tD0alvw1Ioznd0pZe5FBjfHuS86XTiqxqfNaE/jEBRSr10JMQscN7+5w7bzqz/lNJZss
	 BMEDvnPys7ucwB5XL8OCx/9Zv4Ek+XMH2jEM5AHOY82tCrbOKul7pWwhU8lSnkR6bPYnB
	 EctOA5BDW0GBILqBPIeofRNOyP2p6OQPWw4X7ELe32plKNbnlstFkQu92X2thX9WaTmXx
	 hFtCz0548/pDX/9xgxqw7bbEA3aMx+BsZm0Y6RuNO2H1suN0BLip/m/FuRS0Vrj882keu
	 2UejBVehGNJU1EjZprdpUBvHFByLe/oigv92LpATijvzPYksyGeg8YWA/Ok6Z4HwyZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XqT27+GBtpfCf7ztgs/y8u3mQaQEef1xuXCdlweX9P8=;
	b=pTiOCOJorC3hcVVloJH4jXLqkasZ3ZPy71a8DG0JLx+35y5gFlSmeuzkvgM5Mbr+z3kI
	 2Uss03M6vMJRsvLy4vHE/biqjuZsYo9OFH1/Zs5EVcGRroS3ifd8OVjXC6OkLCf8RBObs
	 jul6DzfZi86zOdaIEtq7q8uPpAAkTjk/qI0L+GfWVH556ERRu/LXAtVBBKTzVNcgWMd1o
	 vHJEyJeBonEptjnRSBli0MHPgjc4lHYi9xEgezAFv+487Ialjxp9NXh0ChNMTiwFSgvmP
	 6jqLfpe/B2VvY/GnLsH8S/cCAOpgutouqGmhAueqDzXF+zXyrnI210+1Y6bc+VZEq/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ECFQTd6Q;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9295C606A696
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:07:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9295C606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ECFQTd6Q
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-491846221ffso11237911f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:07:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206050; x=1796810850; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XqT27+GBtpfCf7ztgs/y8u3mQaQEef1xuXCdlweX9P8=;
        b=ECFQTd6QpLc5DmNTQPb44kIgpReBmV0SQOLpyPPG7UFRSBvRC6w9F0StucQ4qwurRb
         EnlNpIsT9N21EtcrAoUZyeYGrKKFd0ED/HmkJLdYahiu+aqlvy3GDVatXiVT8SKP7wMl
         q5PqmMxaupgU3oicmOyP2jWAt+vMxD+XfutqJJZosOUizXw/QssLfHSQtrzWEbgOZz9v
         Ewcmaep//FeBtRbv6ct3AY0U6ZYfAXwrq/RSPeBBDejOyyR6U1u5HNOMuNneqfp6oW5R
         2eeDR7I0j/q8YUiH2y9AOQSNIio0LjwBrK8Z2HMd5XNgiJFaNDXb83daMecGfhebZNUT
         A74A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206050; x=1796810850;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XqT27+GBtpfCf7ztgs/y8u3mQaQEef1xuXCdlweX9P8=;
        b=qTcIJ3uXo8mftxZezIB6A/MG8A8ihmzIdhscjmybaKAg8xa3laWpflKHbFPiVMvdV/
         RXACJaiDzu+L2ZlSGF8zkVnCl4cJB9X/6jBcAdEVM9COf3XTcB7ihpxh9usO+Y1mNpIo
         BTqm22j180Sr/inXb6JmoaPTVfssCxMVTLtoJ4swZtLif6lUaqPTLGPRUfeb1XUb6v7Y
         shrPNGZgy1K149RycrxyNrRNlVTELIdQPqvYq79flbLVZHqmj4cq4KnFRC7Z2LIVLibi
         CMgjsHL60HO3/+MaAWuZveV4fv7u47Rn/7Fg+WGJFBlZypMDvw56c4T8R3lSwXe3EoSn
         +iSw==
X-Forwarded-Encrypted: i=1; AL+hErEtU94E8cJ6imHa5a5phOns/aizMeiunP/rlj9JrfmK9t4rz0+5yjtA3uzT0q1XvFCWeuRXqRVaK/46bsI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/z6WUMdYs1ko36deJanm1f+pXzCOp/guFfaceHbAcX3a9/KdC
	mQcLidFaTIx2JIlCbxvLbYWutyloHnNGwkqPHmWfVRB0Appnc3D4kLEq
X-Gm-Gg: AZFdTZdxDulnY9FfvEzEYBVTOEUghGD/3mM1pGmr0jAs6zCioQl3sB2vSgJ4j51jCrV
	s2CF6X+d39+3Bygf0ECQA0FH6lTP1kcP1cWdrp8ewcz/vsbSzm9KrIMmFvhGNt3f7Jlb6+8PF75
	uZoYisra0rnbo0ST7D/tCH46Mzk6ep1rAYes1J/qOKkeyKG5bFOm6ZpCQ6yG581rMd+9+waQAbN
	zKYCz2uOmVIZuyBoH0ceTZ3wjxWsXdskTRCZSbRAMcRaoEIoIlPwQSDWmgrBQ5AzE8POs9QU04E
	3gHAYat3INLT6UQ8ys5SZQ8IOf4AIQI/bP709Y9uUZUua+gl//n0MtZYkSR5QfPxSLRYBR6H1uG
	wvXwBzWhkqoOnxdfniJTtRdB9droE4ahFlE1fgdlDNUL3dRU3abTQQ4UqFcvRprvCbSdWn56yP2
	jpaERWdooFTUfzoAEHVL0z3ETR12Sb4Hbw00+xULDHu6wiwzOE7sdRPiDWontzXHnZD6s169Jmj
	pF76ujB7+VYmaNdCG8W5+krzfUGrqSnm457Sa62JglMf3n9VfKys4QhsM7TV+0HzafVhg+fpbLq
	6o0UjimjNIgn1YLxJpGGgcIN1JiA8HuevqtK5m2LdY6eHA==
X-Received: by 2002:a05:6000:4013:b0:4a7:d4c9:ea03 with SMTP id ffacd0b85a97d-4abaac57bb5mr72729992f8f.6.1796206049837;
        Wed, 02 Dec 2026 02:07:29 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:29 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexey Romanov <romanov.alexey2000@gmail.com>,
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH v15 04/35] crypto: amlogic - Add platform data
Date: Wed,  2 Dec 2026 11:06:43 +0100
Message-ID: <20261202100714.115460-5-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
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

From: Alexey Romanov <romanov.alexey2000@gmail.com>

To support other Amlogic SoC's we have to
use platform data: descriptors and status registers
offsets are individual for each SoC series.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c |  2 +-
 drivers/crypto/amlogic/amlogic-gxl-core.c   | 22 +++++++++++++++++----
 drivers/crypto/amlogic/amlogic-gxl.h        | 11 +++++++++++
 3 files changed, 30 insertions(+), 5 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index bcaed2f413d3..c458548f29b2 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -234,7 +234,7 @@ static int meson_cipher(struct skcipher_request *areq)
 
 	reinit_completion(&mc->chanlist[flow].complete);
 	mc->chanlist[flow].status = 0;
-	writel(mc->chanlist[flow].t_phy | 2, mc->base + (flow << 2));
+	writel(mc->chanlist[flow].t_phy | 2, mc->base + ((mc->pdata->descs_reg + flow) << 2));
 	wait_for_completion_interruptible_timeout(&mc->chanlist[flow].complete,
 						  msecs_to_jiffies(500));
 	if (mc->chanlist[flow].status == 0) {
diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index b6933be39a37..24ef7d5a5607 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -18,6 +18,7 @@
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/of.h>
+#include <linux/of_device.h>
 #include <linux/platform_device.h>
 
 #include "amlogic-gxl.h"
@@ -30,9 +31,10 @@ static irqreturn_t meson_irq_handler(int irq, void *data)
 
 	for (flow = 0; flow < mc->flow_cnt; flow++) {
 		if (mc->chanlist[flow].irq == irq) {
-			p = readl(mc->base + ((0x04 + flow) << 2));
+			p = readl(mc->base + ((mc->pdata->status_reg + flow) << 2));
 			if (p) {
-				writel_relaxed(0xF, mc->base + ((0x4 + flow) << 2));
+				writel_relaxed(0xF, mc->base +
+					      ((mc->pdata->status_reg + flow) << 2));
 				mc->chanlist[flow].status = 1;
 				complete(&mc->chanlist[flow].complete);
 				return IRQ_HANDLED;
@@ -254,6 +256,10 @@ static int meson_crypto_probe(struct platform_device *pdev)
 	if (!mc)
 		return -ENOMEM;
 
+	mc->pdata = of_device_get_match_data(&pdev->dev);
+	if (!mc->pdata)
+		return -EINVAL;
+
 	mc->dev = &pdev->dev;
 	platform_set_drvdata(pdev, mc);
 
@@ -307,9 +313,17 @@ static void meson_crypto_remove(struct platform_device *pdev)
 	meson_free_chanlist(mc, mc->flow_cnt - 1);
 }
 
+static const struct meson_pdata meson_gxl_pdata = {
+	.descs_reg = 0x0,
+	.status_reg = 0x4,
+};
+
 static const struct of_device_id meson_crypto_of_match_table[] = {
-	{ .compatible = "amlogic,gxl-crypto", },
-	{}
+	{
+		.compatible = "amlogic,gxl-crypto",
+		.data = &meson_gxl_pdata,
+	},
+	{},
 };
 MODULE_DEVICE_TABLE(of, meson_crypto_of_match_table);
 
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index 9f1ef87333ae..e0bc5c39bf2c 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -78,6 +78,16 @@ struct meson_flow {
 #endif
 };
 
+/*
+ * struct meson_pdata - SoC series dependent data.
+ * @reg_descs:	offset to descriptors register
+ * @reg_status:	offset to status register
+ */
+struct meson_pdata {
+	u32 descs_reg;
+	u32 status_reg;
+};
+
 /*
  * struct meson_dev - main container for all this driver information
  * @base:	base address of amlogic-crypto
@@ -93,6 +103,7 @@ struct meson_dev {
 	void __iomem *base;
 	struct clk *busclk;
 	struct device *dev;
+	const struct meson_pdata *pdata;
 	struct meson_flow *chanlist;
 	atomic_t flow;
 	int flow_cnt;
-- 
2.47.3

