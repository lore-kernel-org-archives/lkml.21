Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902665;
	b=zS0AVeNDcfshig6iEzMMwmqR0Lxgsr4Oxd9C9hAhsuogHBwVxeY/u+oIM+kFWL4KeCoL
	 a497t9BHN2X0aYp7PJ4OFwC7n21ueYJaaWh2TcJFpsLGtLt7xFZd18zjZxADDOCJGiZ8W
	 3nEMe1KzYCUFq+kvecRj2CMuQ9FZ5zttOlY2iiM3AXGMr/YO4zk6Sk4LN/7jeDXqWxXQg
	 RbLGZHyLxDGUxCP9e+Hq1NteCjADwuiSObjEdAr5mnHBHURsb5TELweXMc9BcMTmNxFa6
	 ZDXqUdV+VYEHa5uzNHSWR7XQzfXvFWV/DH44gfYZAqAoicH3tIAJFzkGxPsUVG6goug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902665;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=gSbquskPr2xnl5LHMoYgUCPaLe0pbEOItLQXRXsn1y8=;
	b=CeZr8vvkMDlZEmlpNs983yKKGeHAEqoiyIWh7rbRvNfvO6yDX2OQ8Kk2DIFVBRL2ENhs
	 CxLQOMd7i3jSLTzC+WqtgCFrB69Su5MmRBiHRPdXbbpyYSQns60ltj9eBeTap9mUpDyV6
	 arSJBV1u5k1ujnUH6Q0S4p8LRxalH0UJLy77Liyhs0fOPJCGuxJ0TI+b3xWhVq17Sw2Vw
	 CAn0YyW1ECd4ozI5h1YyotirEUs5KHpDyXH3HZhKrblgJUqTi1bN6l3UKrBoOYxpjohQj
	 pMr44eXWmkdufHPvnwwSRSsH8Wmq0/GMPxwkIntMmRmE6sAHGb86fNTsR8vnfFFeNyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=BkaNnDPb;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 195C5606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 195C5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=BkaNnDPb
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id CA3371A1A13;
	Thu, 10 Dec 2026 11:37:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9F875604ED;
	Thu, 10 Dec 2026 11:37:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 45A0411ED1F9B;
	Thu, 10 Dec 2026 12:37:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796902662; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=gSbquskPr2xnl5LHMoYgUCPaLe0pbEOItLQXRXsn1y8=;
	b=BkaNnDPbxuceBjCwj/S/Xp3+/jvrDZjOPqpQviZ83CFY9yHLG3LN5nTdXOfnUAYDQx1bok
	MUJxKz0o7pDqhNQV0GyrOwq6/sPSOkQFVLez3zWKDnZ2aG6e4x84e1YBzlZatgc88OQIOF
	Ql8m33u0aiA97pncOSQWojPmG7yCnlvffyEK5UpuDlK9COpNjft3hq1m5DH6X4uRVENPR8
	jNecJi+24u4GXwNI47fiFnXaKU+qgvH5Yowfa4PIgC7rhbSuVWoAyHAqqPWUkvbkGxAQed
	4c31hFoRgJQE7kdSouBR/dbbEgqgwY4qJ34WkNI03PQyPapyWekXtffYFb6kdg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Thu, 10 Dec 2026 12:37:24 +0100
Subject: [PATCH v4 4/4] mtd: rawnand: cadence: Serialize the bounce buffer
 resize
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
Message-Id: <20261210-perso-upstreaming-rawnand-fixes-v4-4-242fb5974d29@bootlin.com>
References: <20261210-perso-upstreaming-rawnand-fixes-v4-0-242fb5974d29@bootlin.com>
In-Reply-To: <20261210-perso-upstreaming-rawnand-fixes-v4-0-242fb5974d29@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Niravkumar L Rabara <niravkumarlaxmidas.rabara@altera.com>, 
 Piotr Sroka <piotrs@cadence.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Miquel Raynal <miquel.raynal@bootlin.com>
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

The ->attach_chip() hook may replace the controller driver buffer. This
has always been done without any paricular care (now with krealloc(),
formerly using kfree() and kmalloc()). On a multi-chip controller, chips
are registered as soon as they are scanned, offering an access to the
driver's buffer while a second chip could be attached and force resizing
of the buffer. In case the former chip is already in use, an UAF may
happen.

Serialize the resize with cdns_ctrl->controller.lock, which is already
taken around every data transfer.

Fixes: ec4ba01e894d ("mtd: rawnand: Add new Cadence NAND driver to MTD subsystem")
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
 drivers/mtd/nand/raw/cadence-nand-controller.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/mtd/nand/raw/cadence-nand-controller.c b/drivers/mtd/nand/raw/cadence-nand-controller.c
index 49c500118819..3e49a1ccdfd0 100644
--- a/drivers/mtd/nand/raw/cadence-nand-controller.c
+++ b/drivers/mtd/nand/raw/cadence-nand-controller.c
@@ -2976,13 +2976,17 @@ static int cadence_nand_attach_chip(struct nand_chip *chip)
 	if ((mtd->writesize + mtd->oobsize) > cdns_ctrl->buf_size) {
 		u8 *buf;
 
+		mutex_lock(&cdns_ctrl->controller.lock);
 		buf = krealloc(cdns_ctrl->buf, mtd->writesize + mtd->oobsize,
 			       GFP_KERNEL);
+		if (buf) {
+			cdns_ctrl->buf = buf;
+			cdns_ctrl->buf_size = mtd->writesize + mtd->oobsize;
+		}
+		mutex_unlock(&cdns_ctrl->controller.lock);
+
 		if (!buf)
 			return -ENOMEM;
-
-		cdns_ctrl->buf = buf;
-		cdns_ctrl->buf_size = mtd->writesize + mtd->oobsize;
 	}
 
 	/* Is 32-bit DMA supported? */

-- 
2.56.0

