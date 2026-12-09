Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826885;
	b=qLeG5Ab0N/IjSss9rBOVUtfOtO+ZMdZ8az0gOYF1GV2VPaE23wKK6YFLtTMO9XgyzDq0
	 ikz3+SUTWCHuDm1lOU7JfWaDzmHP7Lr7SR1h9VP29LSnFBBKAkgS8ELqhGd8eXTDbKI6V
	 QFXkk/dz8IZHQgFDomjpKX1U/sxM1npocoRA74L7AlGAUae8lfWAz9gTo10BNpnD4VLHv
	 nynYbc0XCCFSpj5qsZCw1/DBdkmM/2uyxvj7eECbo7m5GllaAmfhn4e6hoFOUt4Gf22eI
	 84Eozd8tyFo8fedQ4xqS+PxZ5BPW/9Z/OwSkrMDFtjmPLKn7Ee+/g57bbO2B74i0H4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826885;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=xSQmn5RH4rdFMAn2+G9FzqlFnRGlZdzEcrMAOaCozUg=;
	b=zH6Um0qn1/TOT/LDANin0Lht3Vn+nG4lp2k1V5SHA038KuV+XAW4XPd8nn3+nhGXVZoS
	 hTkmIWueQOHjIf79DNuOL7RHaPsB/O46HyYvcn7eOKWD7bKSvMp43aTmd2niP7yxXbX42
	 feMDTbhgYTho1aWtrDMrPqpcsCsa5hQUukbsHWCzZ4mrhNN4P9tXolaCXBtKt4kF2tGj+
	 5psnP9CT+f6wa9TWYvEPnMCtTxSUvYXbpdHKBYvmpTbc1gOHylG1KHVjClLc1DE/jPVeu
	 Vv907mvI7M0rIXXtbzR2L0rHMJNpzIxYs317EAgOFf9l560xGRb7qh1DFhMVn4LOZ6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=FCCZ3PEC;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E03B1606A688
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E03B1606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=FCCZ3PEC
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 8986F4E4192F;
	Wed,  9 Dec 2026 14:34:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5F18D601DE;
	Wed,  9 Dec 2026 14:34:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5197C11ED19EB;
	Wed, 09 Dec 2026 15:34:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796826882; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=xSQmn5RH4rdFMAn2+G9FzqlFnRGlZdzEcrMAOaCozUg=;
	b=FCCZ3PEChqK2aWwUVmHzJxs9igNatQ8bbbBMjtFPJxhHa/gDcd11zTztHUWLOUoCqiBFcr
	50Pw9vN8n33w9lQ91RRNeASNL0nlHBgY5ewRa90t+7eg9aaxijbr0WBV4HxaCSTBotgjpb
	vGqkAMTW5Dekk2UGG17pVebs5PxXRTMBYaru/w/+QzmtTJ71z5IW5WdBJkLynXc1wW8ynO
	q0VLTREro9uzSnkk+CtwLWGNZHPwhG4sqQQ2KkRENJ963Zdud0BOJmKL/wwl3z9x6cg72K
	N+0IOAaM2HhB2TrvGpksHodl94YEAUDmgnpLz0dvjbERs9tN9wk+fOfGo25vEQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Wed, 09 Dec 2026 15:34:33 +0100
Subject: [PATCH v3 2/2] mtd: rawnand: cadence: Resize the bounce buffer
 before the BBT scan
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
Message-Id: <20261209-perso-upstreaming-rawnand-fixes-v3-2-84d26960c071@bootlin.com>
References: <20261209-perso-upstreaming-rawnand-fixes-v3-0-84d26960c071@bootlin.com>
In-Reply-To: <20261209-perso-upstreaming-rawnand-fixes-v3-0-84d26960c071@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Niravkumar L Rabara <niravkumarlaxmidas.rabara@altera.com>, 
 Piotr Sroka <piotrs@cadence.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Miquel Raynal <miquel.raynal@bootlin.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

The bounce buffer is allocated with a default size and only resized to
the actual page + OOB size once all the chips have been
scanned. However, the bad block table is scanned during nand_scan(),
before that resize happens, using the same bounce buffer. Chips with a
page + OOB size larger than the default size may therefore overflow the
heap buffer.

In practice, this default is safe since it is set to 16kiB and I
currently know no chip with a bigger page size, but chances are that
this is not a future-proof bet, so let's resize the bounce buffer
whenever we attach a chip whose geometry needs a bigger buffer.

Fixes: ec4ba01e894d ("mtd: rawnand: Add new Cadence NAND driver to MTD subsystem")
Cc: stable@vger.kernel.org
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
 drivers/mtd/nand/raw/cadence-nand-controller.c | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/drivers/mtd/nand/raw/cadence-nand-controller.c b/drivers/mtd/nand/raw/cadence-nand-controller.c
index 6828fced8291..3511eb2b95f4 100644
--- a/drivers/mtd/nand/raw/cadence-nand-controller.c
+++ b/drivers/mtd/nand/raw/cadence-nand-controller.c
@@ -2970,8 +2970,17 @@ static int cadence_nand_attach_chip(struct nand_chip *chip)
 	chip->ecc.read_oob_raw = cadence_nand_read_oob_raw;
 	chip->ecc.write_oob_raw = cadence_nand_write_oob_raw;
 
-	if ((mtd->writesize + mtd->oobsize) > cdns_ctrl->buf_size)
+	if ((mtd->writesize + mtd->oobsize) > cdns_ctrl->buf_size) {
+		u8 *buf;
+
+		buf = krealloc(cdns_ctrl->buf, mtd->writesize + mtd->oobsize,
+			       GFP_KERNEL);
+		if (!buf)
+			return -ENOMEM;
+
+		cdns_ctrl->buf = buf;
 		cdns_ctrl->buf_size = mtd->writesize + mtd->oobsize;
+	}
 
 	/* Is 32-bit DMA supported? */
 	ret = dma_set_mask(cdns_ctrl->dev, DMA_BIT_MASK(32));
@@ -3136,8 +3145,11 @@ static int cadence_nand_init(struct cdns_nand_ctrl *cdns_ctrl)
 	if (!cdns_ctrl->cdma_desc)
 		return -ENOMEM;
 
-	cdns_ctrl->buf_size = SZ_16K;
-	cdns_ctrl->buf = kmalloc(cdns_ctrl->buf_size, GFP_KERNEL);
+	/*
+	 * Allocate a scratch buffer for the identification phase. It gets
+	 * resized to the actual chip geometry in ->attach_chip().
+	 */
+	cdns_ctrl->buf = kmalloc(SZ_16K, GFP_KERNEL);
 	if (!cdns_ctrl->buf) {
 		ret = -ENOMEM;
 		goto free_buf_desc;
@@ -3194,13 +3206,6 @@ static int cadence_nand_init(struct cdns_nand_ctrl *cdns_ctrl)
 		goto unmap_dma_resource;
 	}
 
-	kfree(cdns_ctrl->buf);
-	cdns_ctrl->buf = kzalloc(cdns_ctrl->buf_size, GFP_KERNEL);
-	if (!cdns_ctrl->buf) {
-		ret = -ENOMEM;
-		goto unmap_dma_resource;
-	}
-
 	return 0;
 
 unmap_dma_resource:

-- 
2.56.0

