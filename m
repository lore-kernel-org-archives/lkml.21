Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206271;
	b=p8Gc30pxyhgIe+9MXMHx+G/4M5nACGNCBMLMro3mmefCDO8zO+PuHOfKK0V2xY7UUuLP
	 cYCBa6unUE/xIcmzsU7dQTaPbJPrWbcPV3jSknM+5ZkjY97Q3N6AhjNRFjqGtcolPcvqC
	 e8Qi7DXWCqu4mSaRpIOUOg3q48TABA/EYJbU/O0j/pTUeP1BwdjPA5J/o2cxIy/ctG0BC
	 TaC4Rt59pPdYaeRKEKZo4BW/G6db6L/JDoN/n6NvxSzemb/hvQhfOCXTxCgVIRSK+Juf4
	 YFLo/v4G6tSnx/S3eDoJmGs2H0yL66/ml3uAQPprmb6Oo5FosV7AORYiGGJqx8FiPgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KvNEfCJ5vmed7JblC6CzGlYveYQBbcRCKMVX1I/zrtM=;
	b=bJ23YzaeWQE8EQZv3ODCeDG/lgmBsE8ePgq6bc3l5E9rmLVwviEqwOls3z6g+zekwmkZ
	 HE99IEB189ZN95IXE/hSLp2jFwtn8odu1nIn62sbz1IoLEf63fQSjUX+RF1PmixNJFHc3
	 0f5EEmrmW01FHQ2eFd25vKf1C3MBhM/STfzCz90NPNJ7i/WftijQE+GMvjyBXAFm/7ZAO
	 MVfn1ydlIZIp3zylhpF7Kzzk7aDZPK//p8UowMIC3Gm99MsZL10/EfXJ9HyLOclltDS3A
	 l+3KhC1s/YNBW7KahGRQ9WOFyHEuhYpKug69lPdGVpTrmB2QWUZMUAQwo7PKr+OO+UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dZZfHZB/";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B7160A5BFC
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:11:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84B7160A5BFC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dZZfHZB/
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso1534390f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:11:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206270; x=1796811070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KvNEfCJ5vmed7JblC6CzGlYveYQBbcRCKMVX1I/zrtM=;
        b=dZZfHZB/6XNh8i1S1g2aYSdgHqBcVEo9kwRTTh4SRPTzqAVFAeJKwgXFSCj91/9H94
         mqix9DxzyqwhNoNKtg5kn7hThCk/pcsa5Ys7s9ZuavWJYDbw8qNzinSFRXj/iWybNZLo
         oi8deFSW/54G/oFTvuiJdFma8PTGV4+vpL5cpfSwIGMtAqaC4qcOUzcelxqcDIDXas3B
         ve1ZOtpE7nx9364QZzNdLcP2rPIgRDaLfAxWqbxPKcjISSwrPeuGmI2DpJ686yVI2CJV
         E1byXu3qSQIWAOoxIDEsP2Tq3mvFA4UNHPL2VBbPBDGaFkwcVabqegtxA0Nbeggl6HC/
         bECA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206270; x=1796811070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KvNEfCJ5vmed7JblC6CzGlYveYQBbcRCKMVX1I/zrtM=;
        b=dBX1T2GIrUL2D9iL0J/IybVnxFWV4iRrErUy9F8WyASMy3bNQ5RAGS1vzDVHc0Hp92
         /a6RwBPy3963aq/eDQZ10un7fywDeeObO6l+GGDG5xDUjBeVcr3seHWWPkRE4dLQa4vg
         o0GEaFFwDp7pSxlb0waBVDlEJTOE94A6ZoPRmuldabzpcUJOJ6Lj9LVaf4dpvFvkg2Ur
         doOoRoVpGQOzCwZvcaDC2HItDrwq+ouH7D0zTMyaAc+YarDfsHm12vM1/LDYzQCHuqXy
         +otBqaEGbuvmoEHqHEkYjGw56ExAn/eUSspauUEvG+Wh2Bxozu3ziOUv5ixiTLQuj/gM
         xYPA==
X-Forwarded-Encrypted: i=1; AL+hErHbPfVAjzUMGmL+3mrAXLzP0DSbTbVC62zmCS8Cvm/THyOMAuubmROTHScuxkgJJ0x/t2N89SSsOt8CH24=@vger.kernel.org
X-Gm-Message-State: APuU4Z9iWs0hCfrPewi+xUeF1tOUYIxROz39g0F6zpRey2GHuTQ1EuGW
	OeW6T/HibuQwqwRFYBKLHuRUd4+FtdouloDu2BKR5rikVJk/+Dg1JUjw
X-Gm-Gg: AZFdTZct+nOdOvNaWzNijGBNzDRzGGEz12gBzvgF5AukIxZQzsksYTrabPv2d2UCiJ2
	ODWr4eRjdxb2YyuiSkTvsTMp6MqWKjoQq5Ql7VDjHqjD16HNpTp77GgsYJIe8viXPzn9gAYq8MZ
	40GAZeTHT5aXd3ZpbZtrJSR+EfgL/dBSiAOcn7lD5DYKvZTvRWlkk3Q6kj2z+3zKdEfO18E3x8I
	OKa5cputmV/Kph2+PPHcqOgj8xbx3nWOjnf+R405tF3lgc/bGhNZ72Rg+4zM2y5H5QOJgcckSQ9
	cXQuCfAAhovi080eqHyLprnevZh8dUTgCCfEDVZyaYL6Yp98cYOEbeyjeTOHGjtvMbg7RvobrV/
	D1Jk/vMmJkxAcRZ6Kihiyiq5UtBdVaIo+9HyeplnNgFpAM5+6XQLiNE4hqZHXu1bz0HQaVFADoK
	2RCyUhH6BuZfDQ7Xz78+u6zzFA8b7LWv8utLPp+nYt1ClwGAw1f+do+xTePg2QMwb/0hMKJlGnv
	vcd7X8G5EG87nrJJLDFCSWiXHarfz4/nyVsaL0r9ZqF+AprkK6319tiuJOn7HLVnC0aLvltUoeY
	H0Q2vv7DJrv1mE3Dg6Fw5FxIrApxSFLGCKausDT4WBHm8TVcctkiF3bJLYLv8oHuldQ=
X-Received: by 2002:a05:600c:3b9e:b0:4a1:cf60:dcc3 with SMTP id 5b1f17b1804b1-4bb88820687mr901268145e9.29.1796206269841;
        Wed, 02 Dec 2026 02:11:09 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.11.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:11:08 -0800 (PST)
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
	Conor Dooley <conor+dt@kernel.org>
Subject: [PATCH v15 35/35] crypto: amlogic: keep the bus clock enabled
Date: Wed,  2 Dec 2026 11:10:36 +0100
Message-ID: <20261202101036.116145-15-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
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

The crypto node lists a clock (clk81 on GXL/G12A/AXG, the system clock on
A1/S4) and the binding requires it, but the driver stopped claiming and
enabling it.  Relying on the bootloader or on the clock being marked
critical is fragile, so get and enable the clock from the device tree
again.

The clock has a single entry and no clock-names, so devm_clk_get_enabled()
is called with a NULL connection id.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 8 ++++++++
 drivers/crypto/amlogic/amlogic-gxl.h      | 4 ++++
 2 files changed, 12 insertions(+)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 18c1edad9475..02d831ae2e1b 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -9,6 +9,7 @@
 
 #include <crypto/engine.h>
 #include <crypto/internal/skcipher.h>
+#include <linux/clk.h>
 #include <linux/dma-mapping.h>
 #include <linux/err.h>
 #include <linux/interrupt.h>
@@ -236,6 +237,13 @@ static int meson_crypto_probe(struct platform_device *pdev)
 	if (IS_ERR(mc->base))
 		return PTR_ERR(mc->base);
 
+	mc->busclk = devm_clk_get_enabled(&pdev->dev, NULL);
+	if (IS_ERR(mc->busclk)) {
+		err = PTR_ERR(mc->busclk);
+		dev_err(&pdev->dev, "Cannot get/enable core clock err=%d\n", err);
+		return err;
+	}
+
 	err = meson_allocate_chanlist(mc);
 	if (err)
 		return err;
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index 2a298763b99b..122578fd0ab0 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -12,6 +12,8 @@
 #include <linux/crypto.h>
 #include <linux/scatterlist.h>
 
+struct clk;
+
 #define MESON_DECRYPT 0
 #define MESON_ENCRYPT 1
 
@@ -105,6 +107,7 @@ struct meson_pdata {
 /*
  * struct meson_dev - main container for all this driver information
  * @base:	base address of amlogic-crypto
+ * @busclk:	bus clock for amlogic-crypto
  * @dev:	the platform device
  * @chanlist:	array of all flow
  * @flow:	flow to use in next request
@@ -113,6 +116,7 @@ struct meson_pdata {
  */
 struct meson_dev {
 	void __iomem *base;
+	struct clk *busclk;
 	struct device *dev;
 	const struct meson_pdata *pdata;
 	struct meson_flow *chanlist;
-- 
2.47.3

