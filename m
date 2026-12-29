Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544396;
	b=B3DwEXRW9o8y7LFMCm6/gStbw6eeZeG3EpOOVkiBiu1vN4KK2ph1tSUWixMeMLOWcwuG
	 skDt0HOIEo6EVk9XlmGh84hYlhG2XGfWG5Vrt11uz34EZ0LmNvH/FbiLZz1ItMY3b7QIM
	 y7YWUrUbHV7h/vtMbSbzWKstdXVd8+fpeX6L/Ez8jHVM5nNv2rH1GmPERM14kMNY5VcvD
	 fnQahCo0W/La7MGX/vFp/axzpTwXz4AXklzj2fJhBk5xiy2gBJE5CjCdSeufql76dEGP/
	 pVrrP44r0qiQvFYx06UsRGKBvRyRBfrM27pw/F69T9VQSyXpLb8sEC1wGNAZMgPhWUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544396;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=+GRpbpT+Lu9SgrclGD3cy++QT02iLOALOHddg4wcieQ=;
	b=PYRKjiINf7HBF/vp8bXleXBx6hXG3eZ6yCvaIK1HwvT37QfrWL3AV8kgE702JW432BeV
	 9SXhHJcI1cqq5UeeMkhHOYx7lvCq1cJuTy4rtir/nDbFzoQ1aJUb9b1rRQFudA7axwgXF
	 VYVbQ0Y3oC+xlSIF7RLqc0RsqE1MZWVfTBVRsn5nuLrAo6EE9SJSOeSYgISoLVeGUp0dT
	 iQAiXmuQrNPaL/Zo+yLEBBbUP9M0jEFoZSSGlR05D4qFvwu2Nl9HhTlngUqlgaFKZqkQv
	 SWxTPqFQqWoNJj8DR6h4lpeFcddM9oea/7K+hUDE/zHYgTr5nTYV2U7eMZ8IN4lyvfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nDvlFT7w;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA63606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BA63606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nDvlFT7w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=+G
	RpbpT+Lu9SgrclGD3cy++QT02iLOALOHddg4wcieQ=; b=nDvlFT7w66yH11cVL0
	wo6CMePq3+tovoDleWIdLPhcXYEMA600yOLQcQrOR9VIuA2rxhsKsL78skEZXOvM
	wU0uU7SlT2O9Hf8M1IsudVEdl4N8lcwBqo2Q8LARlZd86SOZFgkHw97ybAi5+Onj
	K2d/6/mA8rkdmBppYzosQY4Cc=
Received: from shaos-yushu.wingtecher.com (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wDn_ywCnDNrvq9bTQ--.40454S2;
	Tue, 29 Dec 2026 19:39:46 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: srini@kernel.org
Cc: linux-kernel@vger.kernel.org,
	Shawn Shao <shawnq1@163.com>
Subject: [PATCH] nvmem: eeprom_93xx46: set drvdata before erase file
Date: Tue, 29 Dec 2026 11:39:46 +0000
Message-Id: <20261229113946.943632-1-shawnq1@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wDn_ywCnDNrvq9bTQ--.40454S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ar13CFW3ZFWUWF1fWr1fCrg_yoW8Gr1rpF
	WDGryFyrsrtF4UtrZrWF4UZa43Ka1fWrWjk3ZrKa1kZw1UG3sYvFWSgFWYgF1FyFW8WryS
	vF1UXw1kZFW8Jr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUbyCJUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8gPO3GsznAP6JAAA36

The probe creates the writable erase attribute before setting SPI driver
data. A write of `1` during that interval reaches erase_store() with a NULL
EEPROM device and dereferences it in eeprom_93xx46_ew().

Set SPI driver data before creating the erase attribute.

Fixes: 06b4501e88ad ("misc/eeprom: add driver for microwire 93xx46 EEPROMs")
---

Tested: KASAN x86_64 with a software SPI controller: the baseline erase write produced a null-pointer Oops in eeprom_93xx46_ew(). With the patched driver, the same write completed with return code 0.
Reproduction: https://gist.github.com/shaos26/7e374090214cb929f38a363676cdeb52

 drivers/nvmem/eeprom_93xx46.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/nvmem/eeprom_93xx46.c b/drivers/nvmem/eeprom_93xx46.c
index fe50956a3e67..465c93b0f63e 100644
--- a/drivers/nvmem/eeprom_93xx46.c
+++ b/drivers/nvmem/eeprom_93xx46.c
@@ -525,12 +525,13 @@ static int eeprom_93xx46_probe(struct spi_device *spi)
 		edev->size,
 		(pd->flags & EE_READONLY) ? "(readonly)" : "");
 
+	spi_set_drvdata(spi, edev);
+
 	if (!(pd->flags & EE_READONLY)) {
 		if (device_create_file(&spi->dev, &dev_attr_erase))
 			dev_err(&spi->dev, "can't create erase interface\n");
 	}
 
-	spi_set_drvdata(spi, edev);
 	return 0;
 }
 

