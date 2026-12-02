Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206054;
	b=Fk9or+heJYXpULNZDOjBWvHtr2gPYTqLoBw/CDuGKxE11IzSW/W8Rl0ELLqPK0Dref3l
	 6SBPggFrX/npdaj7Y0Z48nSvA1DPpQjKsGyNHM+1rrgWqIhfFTCLsHNKzNP4RRhMMzQ9L
	 aVcbWQ7bQlM8QWsgq4DMnPpdP/N6ii9D6PsbiZrpq9ky7btkxcRRFlGbaWNefjFl/PMz/
	 5WVM7hwkkW2bQSdL0D29CclDlc9A3ZkVd7UTVIvDJy+L/jOwKzHVlF1URifKLGaPMLtBj
	 E0nOWBd0Zjk9LQp1MQFxaUKPNBCRjI0u+k/eXhdVTbwHihSLLTfsMMOnwglnI8TlkIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8VDxRfMZCaPn7h3rXa4xolD5lLAcRsQTPWmIK3Fn1SE=;
	b=Ru8Nt0wTnuzG8pfwW8Cu1rawnHWkB9QR6TnPPb0dr70cDa4r0Y2cB8l+9gaRLcGSDz6v
	 Phoi3JXPf72uioj512uvlATlVWXts6nkkXXc+2OFj3r5RxlqqQ9auB4fkzq0Ow22/46ZU
	 v28YY4lKQIDNkELkLuBdLlL3zDBd7gDM1YqSd6U9ci7wUBYucm/2FGaCle4/Knt/uJ9CA
	 FZVci5yOH4zvHmnB6X2eZS3SaAoUwpcg9vs0YotoSWt3/RGzyTSLiJeWSrp08Xp3PsL8i
	 PGplrGlFXVYNeTQli8K/oyLXE9gWZXfGCvu6p5qqcB6nf4Q6P+K9xGNIVkBfNMfX2LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4f9mAAM;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E0AB606A6B2
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:07:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E0AB606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4f9mAAM
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48e09aa5264so7430738f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:07:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206053; x=1796810853; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8VDxRfMZCaPn7h3rXa4xolD5lLAcRsQTPWmIK3Fn1SE=;
        b=P4f9mAAMgKgHK1bwzg4vciRxRf9thJIOsOXZUu3K3c+LG/XjCXltzh9bXokJg5mDU+
         DdnHYQPV+Ixz7Hm58YzK1QjafXbfCyKiw4nKBeQtPznj/gj2gyefjOf0Orn1viFPxbxe
         kQhlilHUF938BVwxcUe+H0lmiuO2/8gLitDr7kooAce3xmRU/0anTwvkE9Bpy1mYui1K
         TSXl6MIvpiVyNzyMgXh67O0aXQr3kZD2heBRAszkZ8WyZ3VK7t9Q2jHnhp435fSO+yOS
         uohQGktJKO/UxTw1INcNYnTtwS/vrKQH3YMUWIw/Nvi0pXxtVeWNFYeQt/jG9Crd9y0t
         xeEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206053; x=1796810853;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8VDxRfMZCaPn7h3rXa4xolD5lLAcRsQTPWmIK3Fn1SE=;
        b=GYwKURKzvtbS3XjlY07CCCR/1Gm16J9KkbCvr2g3CNprP7LPX5IxxyK79gIhPoi2ys
         12WhPM3VlwinequkwmKB8GAR3sd2JOjyza+3da8+ysddH+yilaMJuH41hnCcLceEVKFa
         bagFE6AoEeuh+tejo1ZccOUfuBv7X156u8AsIgQ8w/oSroPDHgDrjhPT3IUBHelbvic9
         rRh64J2h75GEphhYMQzl8m6HqR30JN7PBV98APeUvhTHEewn3BHG0MSXLbkXj0Lf4RTQ
         qok6suuoK4mDsv6QPtfqTGYJx3NKNnhdggpqQztjE5Sq3vTao1mIU627IJhjkgNCpzPO
         GjYg==
X-Forwarded-Encrypted: i=1; AL+hErEOpgLHMCENHzQLdg2gxKNsxMqxG1HfQghdtAuKYd5SdIJyAxTwpDSfyziAjeX5buEVfh1As5E2QPMvMeo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5kdfUxPxHMIksGz15GKspjr3rOuXSEbA76gttn44W5PjMN+Ug
	Cu4qNm2mlkoAUb70pPI29XwRRxWe9N2uhSWgqwS9frsecb5u3eunM6WZ
X-Gm-Gg: AZFdTZe36FWda0DwKpz89lauXHVfIWfqy1E7fmvKaV/bI1+rms4XU2MpGXUF+obufWD
	QdzevNWWntO6eDMLR5kX8e7xBFaMTh2sm3V4K+9t0vwb5HXLNmSGojiInjv3wdnIH0eY40w3zpD
	GbmE16FA6rdDDkJwsD1ZBYYc+l3vWacm2OKejgUTZOwy4w2UYnuT05QzCeavXNmcHhmNP95gt/m
	HG2bgOpn3MuUMkynuXTPw0y6AQBVjjrq0JUxZCOv288Fr7CY9s9bGc+AfCGg7yFkgF76mUXWlHj
	fqqwI8CDIiPpSWkch4xL75BvSQCcxq6nWe1VT7MrOo1HXcaMZTtuR9qyap2W3CABoD5hay3CtEA
	oHV9foNHVuSDRae/gbUCsoPACYVoOKleWlHi76Wi7vTEvxUf30hrxpvfmWhN8bHi1RRGTiA/Xiu
	s8QxdYFBxqAbDX+DymqkxyfBf1zfHcaEKaM6Oqc7s1tyeIc0MDnKyqjip/H4sLbjve3afhHksq+
	re08q+s7ilH5TgeDTH+Qzh2Fq3su/OYxdzcnFrgAZwhzFUi2l8wK3LX2W8Ux14TKbcHDPXMX+bZ
	p5/DXgVPlBk+RT27OlOr3hQd8tJ6h5WlDK8RijRc8RlNNg==
X-Received: by 2002:a05:6000:4812:b0:491:a219:8506 with SMTP id ffacd0b85a97d-4abb55183dbmr75612140f8f.48.1796206052514;
        Wed, 02 Dec 2026 02:07:32 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:30 -0800 (PST)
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
Subject: [PATCH v15 05/35] crypto: amlogic - Remove clock input
Date: Wed,  2 Dec 2026 11:06:44 +0100
Message-ID: <20261202100714.115460-6-jnieto.alaber@gmail.com>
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

Amlogic crypto IP, which uses DMA crypto engine,
doesn't take a clock input.

Fixes: 48fe583fe541 ("crypto: amlogic - Add crypto accelerator for amlogic GXL")
Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 8 --------
 drivers/crypto/amlogic/amlogic-gxl.h      | 2 --
 2 files changed, 10 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 24ef7d5a5607..37224d75edfb 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -9,7 +9,6 @@
 
 #include <crypto/engine.h>
 #include <crypto/internal/skcipher.h>
-#include <linux/clk.h>
 #include <linux/dma-mapping.h>
 #include <linux/err.h>
 #include <linux/interrupt.h>
@@ -267,13 +266,6 @@ static int meson_crypto_probe(struct platform_device *pdev)
 	if (IS_ERR(mc->base))
 		return PTR_ERR(mc->base);
 
-	mc->busclk = devm_clk_get_enabled(&pdev->dev, "blkmv");
-	if (IS_ERR(mc->busclk)) {
-		err = PTR_ERR(mc->busclk);
-		dev_err(&pdev->dev, "Cannot get/enable core clock err=%d\n", err);
-		return err;
-	}
-
 	err = meson_allocate_chanlist(mc);
 	if (err)
 		return err;
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index e0bc5c39bf2c..5149dc6e9f60 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -91,7 +91,6 @@ struct meson_pdata {
 /*
  * struct meson_dev - main container for all this driver information
  * @base:	base address of amlogic-crypto
- * @busclk:	bus clock for amlogic-crypto
  * @dev:	the platform device
  * @chanlist:	array of all flow
  * @flow:	flow to use in next request
@@ -101,7 +100,6 @@ struct meson_pdata {
  */
 struct meson_dev {
 	void __iomem *base;
-	struct clk *busclk;
 	struct device *dev;
 	const struct meson_pdata *pdata;
 	struct meson_flow *chanlist;
-- 
2.47.3

