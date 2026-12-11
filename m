Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990507;
	b=xydFF9WQScUS6acrzuKqd3G1mKFcHc10UbgUlT4jIkqIQI8XTKYRKk36nxI98JbwVwJb
	 elZeyLEQiRPbZhJqvP4LXqp1xsi1JmUVtz80RzJyPOBmjEXswm+nvW8lx916wnhEPdwLN
	 OvyB8Jg7UNOsHiEkYtnZV31dpo71zUJypR73mRRq31c6hEi/lTBatHSt179liSMxURY1F
	 DUBDBl9MWhJKT3nx5O1fZ1xZe1aGIZv85sWhILWMLd3Up8JHG0Xf3uCriOvyRFaEHM+KF
	 Po7KVYn8s1JFGSfeOFDBYkPtfVo9gVo6aHv/s40jG9WoXr14/leFtb1RDbS7Su7gIKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990507;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=pBNpyy3amXYhgmVR1puInifB7iu6DtFXIgNxd1PdNtc=;
	b=txac2hZHNGCkK6CMTPtjv4XfRrS9IwBVzwgqZfk69Zp0q93lUdXkz0iYJhX61R5pL4RU
	 ktA4hjb36wz+zeQbSmR2zYDdQNg7GoF9ACh7pVR19a/MiqEuyfEMw9vu3io7jUqJ8UILM
	 P+LSRxMRqmNBp1IrIp3Xu1BQDAIaCkIqrOM1p4nNEgB5yo7Bttyl9oOZ++NOcTtv+Rhes
	 KC+U+fqDcPb+fIb66TGGcOvm0KoZ/4T2yRmu2PqLJtGDzCNyeGPD1aIodNpn0FLckwP3e
	 TK1pFkkrFgJVRAjNCJUtiOYXWCI3NEU31QSkhU5VPoqdlDvxzxeMi3Hfcyh/CKlPt8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ptOYpoi8;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A18606A338
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:01:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0A18606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ptOYpoi8
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 3DEDC4E41968;
	Fri, 11 Dec 2026 12:01:45 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 14D1C60223;
	Fri, 11 Dec 2026 12:01:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1D73B11ED00CA;
	Fri, 11 Dec 2026 13:01:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796990504; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=pBNpyy3amXYhgmVR1puInifB7iu6DtFXIgNxd1PdNtc=;
	b=ptOYpoi8s4w9cvJG+4mQ2+GHm2yxc4f+z+3KXovfXbX8fqDwdAk/QyWTFBMvLANU9sweW1
	bJfe0sKgCY90vDVLo+aiPKFqM/Pupjj2EdjOqhqWUPRd6NZqdN1xkl0XWnRy/xHfaem74S
	KiXdFHXa0kCrnvnOS82mMkohB1e//tcOoqQjNSmlDh84DOYhZVyqj7R6w7P2szRhEIATcR
	cLWUwuwwhkHY+hD0h69J5BP6+X0GRNZySomABRAmBdk0m8sn8K839ENNwPcUuVYgQRq+SY
	UIuxjp8itnQfh7uo3/IgTaGUHj+6jdtPNS7uS2ziYHRLoSzB/s4rKBA3RfAGBQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Fri, 11 Dec 2026 13:01:15 +0100
Subject: [PATCH 05/13] mtd: spi-nor: winbond: Add support for W25H12RV-M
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
Message-Id: <20261211-winbond-upstreaming-spi-nor-w25h-v1-5-73aedf953359@bootlin.com>
References: <20261211-winbond-upstreaming-spi-nor-w25h-v1-0-73aedf953359@bootlin.com>
In-Reply-To: <20261211-winbond-upstreaming-spi-nor-w25h-v1-0-73aedf953359@bootlin.com>
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>, 
 Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Steam Lin <STLin2@winbond.com>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Miquel Raynal <miquel.raynal@bootlin.com>
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

W25HxxRV devices are Winbond new automotive 3.3V SPI-NORs. The -M
variants use a different JEDEC ID (EF90xx) than the -Q ones which share
the W25QxxRV IDs (EF40xx).

16 bytes chunks are protected against single errors. In case a
non-aligned or repeated write happens, ECC is locally disabled until
the next erase.

Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
No available part to test.
---
 drivers/mtd/spi-nor/winbond.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/mtd/spi-nor/winbond.c b/drivers/mtd/spi-nor/winbond.c
index 324a1f9aa238..6c217653a806 100644
--- a/drivers/mtd/spi-nor/winbond.c
+++ b/drivers/mtd/spi-nor/winbond.c
@@ -552,6 +552,10 @@ static const struct flash_info winbond_nor_parts[] = {
 		/* W25H64RV-M */
 		.id = SNOR_ID(0xef, 0x90, 0x17),
 		.flags = SPI_NOR_QUAD_PP | SPI_NOR_HAS_LOCK | SPI_NOR_HAS_TB | SPI_NOR_HAS_CMP,
+	}, {
+		/* W25H12RV-M */
+		.id = SNOR_ID(0xef, 0x90, 0x18),
+		.flags = SPI_NOR_QUAD_PP | SPI_NOR_HAS_LOCK | SPI_NOR_HAS_TB | SPI_NOR_HAS_CMP,
 	}, {
 		/*
 		 * Catch all entry to make sure all chips solely relying

-- 
2.56.0

