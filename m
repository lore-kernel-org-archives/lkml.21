Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959920;
	b=FE6wGbIZsn7PwGGBpTHUqv5BXkwG3HCVgCAjxRwsAs22gw2HppUhA9sEnKYN6Nb0O1Io
	 CNBV1R67lOcFqnjHYmc4/ih4bi/6yQF70ZZCmiV7a8HI2/olOLcEPIGvsl/4x5aTSiwdi
	 bUIiI9rbpDIvZwZgIHu4DP4DKlXxRLR0GyJdTEfBR9/Ra+5a1hiXjvCoqA87hHDKZ2wpo
	 eWuC0yF3EXwyWY8I3C83Ps/t9zayqNAQv3+rKKz3Clb3KpzvZ9xbgs+Kmbhc9QMpsvHNU
	 8WMyiV3Kpwp/sE8iRNHr/u28r6KDdq3eILtvyc+TGFb2XiwEnIGy4CP5OrvKzdNQlmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959920;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=OpIqeG90Jbt16RgcQVSDHLdPEatN9Qe5N4AbpgBY8TY=;
	b=d5cof5RlJQOCRu0CvubsZUIm4ojyrPcInnLOdI229I5gGDJ0tJBlrIdveXv3ZIeq8r9s
	 CNn2lv6YL6eQEAhAGwuiOfIaF+b/rcunFZB9SYT95Dl+wnT5lcsUwbHShp0pZOCVGUeBc
	 Y7k0aCgdzJsIp9VTpadrxlPL7ehnlPftZNYj/0ZHHb48FxB5/7apsAzatxNiWGMlRgcsG
	 fcbzOYZLakNFJYFlRtg7do07Ahd/lPCAPosmN8r0fnj6OwI3Ik4zUY6p358HEMWWc1idw
	 CIlvTrD6pcmvqhdUNBzFHZBzJDiilfZnBNGikZk5XHgnBt6E5IOfRnF1A8eATvkb8Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=I5D+t6bH;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF3F606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:45:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCF3F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=I5D+t6bH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Op
	IqeG90Jbt16RgcQVSDHLdPEatN9Qe5N4AbpgBY8TY=; b=I5D+t6bHcSdYkFCoBf
	KoxZo+sSNZF7SzV/wI79/5Olksncma5z16GZxb7lfXGTMHPgpUshbXygLuZfj6T5
	rnMWVMiDNqZcZ0lrKsH3lAtcPGquqfM3+26EZMjPKPd9I5dIbsJZ75gwBvniNdkm
	AljGbL8bxmwdqxZh117M5GUhQ=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3XzJWLAxrhynYLw--.41943S2;
	Sun, 29 Nov 2026 21:44:56 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: cw00.choi@samsung.com,
	krzk@kernel.org,
	lee@kernel.org,
	beomho.seo@samsung.com,
	jaewon02.kim@samsung.com
Cc: linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] mfd: max77843: Unregister the charger client on probe failure
Date: Sun, 29 Nov 2026 21:44:16 +0800
Message-Id: <20261129134416.1727318-1-haoxiang_li2024@163.com>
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
X-CM-TRANSID:_____wD3XzJWLAxrhynYLw--.41943S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kr4xWF17WF18KFy5uw15urg_yoW8JFyUpa
	yDGayjyryaqr4UKF1DAr4rXFyrW392k34xuFW8Za4aqr1YvryakFyDt343KFyUGFW8tF1x
	tr43t348ZFyDKaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEpVbDUUUUU=
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7Rj+bWsMLFhIuAAA3F

max77843_chg_init() allocates a new i2c device but this
device is not unregistered if something fails later.
Add a goto label to unregister this device to prevent
a potential resource leak.

Fixes: c7f585fe46d8 ("mfd: max77843: Add max77843 MFD driver core driver")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/mfd/max77843.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/mfd/max77843.c b/drivers/mfd/max77843.c
index d38f1da5e080..781b374ab736 100644
--- a/drivers/mfd/max77843.c
+++ b/drivers/mfd/max77843.c
@@ -143,20 +143,22 @@ static int max77843_probe(struct i2c_client *i2c)
 				 (unsigned int)~MAX77843_INTSRC_MASK_MASK);
 	if (ret < 0) {
 		dev_err(&i2c->dev, "Failed to unmask interrupt source\n");
-		goto err_pmic_id;
+		goto err_chg_i2c;
 	}
 
 	ret = mfd_add_devices(max77843->dev, -1, max77843_devs,
 			      ARRAY_SIZE(max77843_devs), NULL, 0, NULL);
 	if (ret < 0) {
 		dev_err(&i2c->dev, "Failed to add mfd device\n");
-		goto err_pmic_id;
+		goto err_chg_i2c;
 	}
 
 	device_init_wakeup(max77843->dev, true);
 
 	return 0;
 
+err_chg_i2c:
+	i2c_unregister_device(max77843->i2c_chg);
 err_pmic_id:
 	regmap_del_irq_chip(max77843->irq, max77843->irq_data_topsys);
 
-- 
2.25.1

