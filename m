Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415137;
	b=u68pkpdkAf7MaeiiqUu/NrBwRGlha1PEmxbzDPIfFdcAncwyRNeTnKX0LYoWh8iBI5si
	 njc5P3AsJDlVOgaPkB4UuMmGWKWp0kdKc5Np44s/8G/qOzutwKfsvAPtKi0sbT057rfOL
	 9BRRIcTPGHVkJVDwx828/jzMGa4dC65yyTidnD4PzapXFQE1X5hME+E5QnGR4Aaxmpwj7
	 QoOOmp6fEBiT3pCr2Dzr0D5g1uya5pJ4hPsPlv3whc6BcTg6ao9XhMja8acAiRJJ937zF
	 NikazasRIje1LmTb5MEsoODq3bseSx2jgFr5LOPPTjhkzMoeIWLDjLK9clA83rXNhgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415137;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=yKfuMyjTRivNAjZ7wDOjn64HZLBiCiOwlPT06qLhlMQ=;
	b=M3UXZFmIOnwHSYf1vv7Cj7aaRdCl+i0xjxG/yGSGZBhpM0wWmH6Jafmay0EkO0yPv+Ut
	 Bbaf8pKkR9qojWzxILptgcjtYbfJn2+ux+8khzQyCQRMPvcsfxUmnRwQkEOPPRpnBia1v
	 t0DzPFsEgwRli8zz++LL6Gy1qcZlxFwQWhdnkeaSwLAm9Vlcp5Ewhir095vMI2CghDrP1
	 oWd1I3XcSuR6lxL+4wHaRSGh+cryj4o0EN1Vi86f29eXxHHNmtKSPndnVHOMOyrzFjWyS
	 zyZPkZb1Ax1pVJRKOw3w/fIuqsmsciqAVu6ktfOpTkTCFiqdDy8z7TezDtgojHuPBCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=m0KQUCPN;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15BCD606A681
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:58:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15BCD606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=m0KQUCPN
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id D026F1A1ADF;
	Wed, 16 Dec 2026 09:58:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9F7ED60887;
	Wed, 16 Dec 2026 09:58:55 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8256F103C1094;
	Wed, 16 Dec 2026 10:58:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797415134; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=yKfuMyjTRivNAjZ7wDOjn64HZLBiCiOwlPT06qLhlMQ=;
	b=m0KQUCPNVg1M/GvbH8cUE1qm6ULcGCVLREng/Cr6UJaSJQZILeKhmrZurgLI19YJAdevLJ
	R516lTJDKAP73IIj0qb7Ruv0ePxXNFtXIi8vavpXhCCGf3IZkJKD5mmRL7UcglIfHE7BT8
	mNdYtpQ+lTUsmHUkYJRONA000qCWnSOvjgNXr9ZNLKztJx2yrWLx+COsMUwTf7Ib4ZYp+d
	C3HV3X8O88jmaIpYpW9OQSd8jRf6vI/uTIbYzEUVZ7Cwm5LhdDHPxYng3JoMe/LEQ4IZEI
	P0HlkK76X5M7huRZYbwz1xvSpp9Dkf41/7L1YCPTcUbsE1awzeJAIDOT3lZiSQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Wed, 16 Dec 2026 10:58:29 +0100
Subject: [PATCH v5 4/5] mtd: rawnand: cadence: Scan all chips before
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
Message-Id: <20261216-perso-upstreaming-rawnand-fixes-v5-4-bf3743f7ce32@bootlin.com>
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
main buffer for page data, which may, in a very tiny window, lead to UAF
bugs.

Scan all chips first and register them in a second loop.

Fixes: ec4ba01e894d ("mtd: rawnand: Add new Cadence NAND driver to MTD subsystem")
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
 drivers/mtd/nand/raw/cadence-nand-controller.c | 27 ++++++++++++++++----------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/drivers/mtd/nand/raw/cadence-nand-controller.c b/drivers/mtd/nand/raw/cadence-nand-controller.c
index 49c500118819..40dcb0c4cd49 100644
--- a/drivers/mtd/nand/raw/cadence-nand-controller.c
+++ b/drivers/mtd/nand/raw/cadence-nand-controller.c
@@ -563,6 +563,7 @@ struct cdns_nand_chip {
 	struct nand_chip chip;
 	u8 nsels;
 	struct list_head node;
+	bool registered;
 
 	/*
 	 * part of oob area of NAND flash memory page.
@@ -3074,14 +3075,6 @@ static int cadence_nand_chip_init(struct cdns_nand_ctrl *cdns_ctrl,
 		return ret;
 	}
 
-	ret = mtd_device_register(mtd, NULL, 0);
-	if (ret) {
-		dev_err(cdns_ctrl->dev,
-			"failed to register mtd device: %d\n", ret);
-		nand_cleanup(chip);
-		return ret;
-	}
-
 	list_add_tail(&cdns_chip->node, &cdns_ctrl->chips);
 
 	return 0;
@@ -3095,8 +3088,10 @@ static void cadence_nand_chips_cleanup(struct cdns_nand_ctrl *cdns_ctrl)
 
 	list_for_each_entry_safe(entry, temp, &cdns_ctrl->chips, node) {
 		chip = &entry->chip;
-		ret = mtd_device_unregister(nand_to_mtd(chip));
-		WARN_ON(ret);
+		if (entry->registered) {
+			ret = mtd_device_unregister(nand_to_mtd(chip));
+			WARN_ON(ret);
+		}
 		nand_cleanup(chip);
 		list_del(&entry->node);
 	}
@@ -3105,6 +3100,7 @@ static void cadence_nand_chips_cleanup(struct cdns_nand_ctrl *cdns_ctrl)
 static int cadence_nand_chips_init(struct cdns_nand_ctrl *cdns_ctrl)
 {
 	struct device_node *np = cdns_ctrl->dev->of_node;
+	struct cdns_nand_chip *entry;
 	int max_cs = cdns_ctrl->caps2.max_banks;
 	int nchips, ret;
 
@@ -3125,6 +3121,17 @@ static int cadence_nand_chips_init(struct cdns_nand_ctrl *cdns_ctrl)
 		}
 	}
 
+	list_for_each_entry(entry, &cdns_ctrl->chips, node) {
+		ret = mtd_device_register(nand_to_mtd(&entry->chip), NULL, 0);
+		if (ret) {
+			dev_err(cdns_ctrl->dev,
+				"failed to register mtd device: %d\n", ret);
+			cadence_nand_chips_cleanup(cdns_ctrl);
+			return ret;
+		}
+		entry->registered = true;
+	}
+
 	return 0;
 }
 

-- 
2.56.0

