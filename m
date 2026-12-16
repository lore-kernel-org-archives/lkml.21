Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415140;
	b=ewtUmou7M8X7hWi5qkHJn1K61Sv/dcWucRjH97m+uSqrnADESkfq7+ybI89SPrdSEvGQ
	 wOmw2B4p5Ksj1aznVJ8CN6FeoJ7GfUmKI7Qo/yajseA6jbKJQnFnnARmybRZfs8CG21o0
	 tKdbL2YdDBdgpAUZ2kwy72kprsWxlm9zgVzll3MyJ21DPVKTImLCiuHo1Pf9CimDGaxjm
	 t+FP+4S/jbx2EP863iBPBo75JHa4JfftVB37/x9LxUxBLQ+namXC8brknFVgwTh3EurTD
	 0RXYA6/DRtWh4Z1Kr20wy+6xcnrdJRSYvXLMM9Reu5Q09liguPRfYw9AkRyF2cfXu5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415140;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=3dKIWvF6lEnt4W4QGSzfxKWRHjb911pG2No7oqEA/Yw=;
	b=1KzHeHKdFPvDonGppc1nA6V0E7BTsQmJp/ZBw9aQFU9YVNjWDxJ81hy7d+9TI/fn1eYt
	 QqTxOUBqzWXkQ6NpMV/r6VbWQCPQqHr4WCMAuvjKSXIZWLMfAJ+GkJRzcplXzDPUptroQ
	 rYgJ4IbVkUj3IL55clrXuxL818ZKQbOjVkJov8+BtNi9j8JU78vc2ax+ORAygn0OGWKkz
	 5nouKbLeIr4AHfrLihrFxUC4BernSAexWpP7hR0Gzx4tpzqs9sfHBsv15ahhAtoefpyxf
	 8kJhsSunHwoLmAGR1a85QkQafxTAsygb1cTRMKuCSqXnQKGQPiDzm3fs1DIhOXvzZJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mcTm75DI;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 311CC606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 311CC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mcTm75DI
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 2403DC0728F;
	Wed, 16 Dec 2026 09:59:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 17EF460887;
	Wed, 16 Dec 2026 09:58:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 20AAA103C1EEE;
	Wed, 16 Dec 2026 10:58:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797415136; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=3dKIWvF6lEnt4W4QGSzfxKWRHjb911pG2No7oqEA/Yw=;
	b=mcTm75DIvdoM3h9JAqRzPgtK22n0vD2UB944ey7V43zJ//wEuPKlRjNmMaHfZI/ZZTNaqa
	9BbmLv2KOOp8JGC9VFHQQhN4O4uHPjRFhZOFz/fBhuYuuwZPkfvTUaZIVU/VkaXLM/bny8
	0hX2Itbdux5oIPawIKs2XK++NIQHzMY6l9E4CoaYgrVLc8PeiAU1Ax0zimGUAJ3zHsWOMn
	5M6d9cZUKuFLao+waKM2XA1OBBD4QpNgv8GES54d4l9NQc5H05G03SE247osN2OsubkRuu
	MqTxw3ZTC0wp7puBU+ouIthFIjfiHLPIOMG9PlOqQn0zUeuI9FCI3uGLIGJZ0w==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Wed, 16 Dec 2026 10:58:30 +0100
Subject: [PATCH v5 5/5] mtd: rawnand: nuvoton: Scan all chips before
 registering them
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-perso-upstreaming-rawnand-fixes-v5-5-bf3743f7ce32@bootlin.com>
References: <20261216-perso-upstreaming-rawnand-fixes-v5-0-bf3743f7ce32@bootlin.com>
In-Reply-To: <20261216-perso-upstreaming-rawnand-fixes-v5-0-bf3743f7ce32@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Niravkumar L Rabara <niravkumarlaxmidas.rabara@altera.com>, 
 Piotr Sroka <piotrs@cadence.com>, Jacky Huang <ychuang3@nuvoton.com>, 
 Shan-Chun Hung <schung@nuvoton.com>, Hui-Ping Chen <hpchen0nvt@gmail.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Lee Jones <lee@kernel.org>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Miquel Raynal <miquel.raynal@bootlin.com>
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

In a situation where the controller drives several chips, the first one
to be attached is exposed while the next one is still being scanned and
attached.

The scan and attach paths modify controller-wide resources such as the
main buffer for page data, which may, in a very tiny window become UAF
bugs.

Scan all chips first and register them in a second loop.

Fixes: 5abb5d414d55 ("mtd: rawnand: nuvoton: add new driver for the Nuvoton MA35 SoC")
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
 .../mtd/nand/raw/nuvoton-ma35d1-nand-controller.c  | 24 ++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c b/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
index 1a36b227ddeb..0fb83ef66c0c 100644
--- a/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
+++ b/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
@@ -86,6 +86,7 @@
 struct ma35_nand_chip {
 	struct list_head node;
 	struct nand_chip chip;
+	bool registered;
 
 	u32 eccstatus;
 	u8 nsels;
@@ -906,12 +907,6 @@ static int ma35_nand_chip_init(struct device *dev, struct ma35_nand_info *nand,
 	if (ret)
 		return ret;
 
-	ret = mtd_device_register(mtd, NULL, 0);
-	if (ret) {
-		nand_cleanup(chip);
-		return ret;
-	}
-
 	list_add_tail(&nvtnand->node, &nand->chips);
 
 	return 0;
@@ -925,8 +920,10 @@ static void ma35_chips_cleanup(struct ma35_nand_info *nand)
 
 	list_for_each_entry_safe(nvtnand, tmp, &nand->chips, node) {
 		chip = &nvtnand->chip;
-		ret = mtd_device_unregister(nand_to_mtd(chip));
-		WARN_ON(ret);
+		if (nvtnand->registered) {
+			ret = mtd_device_unregister(nand_to_mtd(chip));
+			WARN_ON(ret);
+		}
 		nand_cleanup(chip);
 		list_del(&nvtnand->node);
 	}
@@ -934,6 +931,7 @@ static void ma35_chips_cleanup(struct ma35_nand_info *nand)
 
 static int ma35_nand_chips_init(struct device *dev, struct ma35_nand_info *nand)
 {
+	struct ma35_nand_chip *nvtnand;
 	struct device_node *np = dev->of_node;
 	int ret;
 
@@ -944,6 +942,16 @@ static int ma35_nand_chips_init(struct device *dev, struct ma35_nand_info *nand)
 			return ret;
 		}
 	}
+
+	list_for_each_entry(nvtnand, &nand->chips, node) {
+		ret = mtd_device_register(nand_to_mtd(&nvtnand->chip), NULL, 0);
+		if (ret) {
+			ma35_chips_cleanup(nand);
+			return ret;
+		}
+		nvtnand->registered = true;
+	}
+
 	return 0;
 }
 

-- 
2.56.0

