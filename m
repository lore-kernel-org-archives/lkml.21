Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429783;
	b=MriCI3VqL1QlWXm2cfbYFATUoLQ4hEetHrdHHtktjPtxlslW/cENxoH7QDcoSbdty0lk
	 yjuag5FzXAONg13aer3wr1cNv+V+SaOAt0AgoqodIef5UpqwLdLdFo2gNhpe+uBKpHX0v
	 zdXV6wHZdC890PJK/7P+kNH1orhnH9inFeHG2p2YXowNcvFB/oaof3opWTb/IdpzcESKo
	 E9lEuilFmPgO9GnyqpvthH7tz45UG5oOauPuUIKrDJxq2w6JRFbOmws65qyOxwP+6no0N
	 l3txFya7EISiQMF/fpAdO9uFMQh0Q9YLLNx2h4LFJkoaU0F0dihxl9OZyNzTyls2MNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429783;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=UY4lmuSmc0VXxU1+ndnkUtrqIRAm4wXfSUGUn1uOnjo=;
	b=mQ/rPvUHDhgH16J2DLXRLo48VWpR1HZk+h/tU5fNQMrMYg/nVtjIv6o2GpwPQ73wS1Ey
	 53nX6yWB617Qxl1wMAkgnAlFZTFXJYb15SXroNgXWG4K98MnUnr5kv89N08dmPaLJCnFR
	 95fjFnRGvrxKiiTTbwj0dd7K4p9lcMoRLxLgbHS4jKbraUoCnhmmotfR2P69TGDcwIMAC
	 9gll1KR3qXIYNfsEihLx6MhO+mbBuml5OAOCKVA2dJtVvEi1VS2UAqsyGTlWcEe5tFn8B
	 Jmj9elf/qIRFMtwfp0RBZJlHL1PK1vkyDdePNg5qd7uqlOB+yFraRzeOd4gcyFFIIOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=VBEEUpio;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98A81606A31D;
	Wed, 16 Dec 2026 14:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98A81606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=VBEEUpio
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 89466C0728F;
	Wed, 16 Dec 2026 14:03:18 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 64D8060887;
	Wed, 16 Dec 2026 14:03:01 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 85F01103C144E;
	Wed, 16 Dec 2026 15:02:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797429775; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=UY4lmuSmc0VXxU1+ndnkUtrqIRAm4wXfSUGUn1uOnjo=;
	b=VBEEUpionGP/hHtLFfd/f4L1AJv5UOh9tpioIMN3kUxvru9icx711y/YxVHW5rqSBw5TW5
	HcYnaFwM83y1P+SVeBdUlTNeb+kpKKYcFsNFZVnQLl9knh2Fs80Rdz/MYFtkH96u28fZOl
	11W0ZeCupnSFTeXPa3vRpz1IG9cYCPA40t91q/nkKMV4DrtsjIKTFij+Y7NIjtBaoricup
	m9pe0I/2A+CtoknYZuDEcY3UgA6JwjB9A9m0aSgiH9m/+JOOyfERk/bFWNdY56Scj2D5tN
	V3A8/PnGoGcAGpbTWXBmiZxcnV5zHelAJmbYDINlOWhQ7LDho6chOFW4p73ctw==
From: =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
Date: Wed, 16 Dec 2026 15:02:22 +0100
Subject: [PATCH 2/5] spi: atcspi200: add missing REGMAP_MMIO dependency
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-mt2824-spi-v1-2-f588a5bd1082@bootlin.com>
References: <20261216-mt2824-spi-v1-0-f588a5bd1082@bootlin.com>
In-Reply-To: <20261216-mt2824-spi-v1-0-f588a5bd1082@bootlin.com>
To: Jun Chang <jun.chang@metanoia-comm.com>, CL Wang <cl634@andestech.com>, 
 Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Randolph_Sheng-Kai_Lin=28=E6=9E=97=E8=81=96=E5=87=B1=29?= <randolph@andestech.com>, 
 linux-spi@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

The atcspi200 driver uses regmap mmio functions, so it must select
REGMAP_MMIO to avoid a build error:

  drivers/spi/spi-atcspi200.c:490:23: error: implicit declaration of function 'devm_regmap_init_mmio'

Fixes: 34e3815ea459 ("spi: atcspi200: Add ATCSPI200 SPI controller driver")
Signed-off-by: Benoît Monin <benoit.monin@bootlin.com>
---
 drivers/spi/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/spi/Kconfig b/drivers/spi/Kconfig
index 49088e5886d3..214850702a1e 100644
--- a/drivers/spi/Kconfig
+++ b/drivers/spi/Kconfig
@@ -153,6 +153,7 @@ config SPI_ARMADA_3700
 config SPI_ATCSPI200
 	tristate "Andes ATCSPI200 SPI controller"
 	depends on ARCH_ANDES || COMPILE_TEST
+	select REGMAP_MMIO
 	help
 	  SPI driver for Andes ATCSPI200 SPI controller.
 	  ATCSPI200 controller supports DMA and PIO modes. When DMA

-- 
2.56.1

