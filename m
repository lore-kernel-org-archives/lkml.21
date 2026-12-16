Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417532;
	b=BkKlpL9geIH2UgJ4GiHsJsXcDYwwJ1QHx2wMsSL6jTQh0QWU5I7VPTcdaKYHSNMDso9y
	 e2wnYOxRSqjnMWD4J9CfHvYifyQHR1hGM05DqkvztxsHUrqFI7d1r9+fiu5eCNArLXGPk
	 LkBRCrJ+bGSZZa0b5Mo3i8LHHRVnIsDPLrdH2a6pF/DEu6VW5sw6wCPvBF/coTF+GaxSh
	 M6rjWEwZHOfcdl2Pz4b8TkAYhunbDQWq3ver7u4sDbQBauqr9ULyvH82y6zU+RYVhr4QD
	 aN/dYqfNYZFfMgBgGvSmM2JbnFZNmkMIkDVKiXCujCtmM/BkLCixPM1nuPavmE7KbOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417532;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=yF+g4o9jVkBDXRztD/CG0zI64cctqNo38mJskJtCkAU=;
	b=3uGlnAiZZG/fYEtOoL2cCOnvh6txqe7bWZEb01A/pWXWjHwDP+8pb84L7Cq1R7xkhYxU
	 7n+R7IYFpHtetGOlfSunWQhl68Qso8QtgbKCG9hNs2EKn0XHqYh3cUTByetV8weW6SDFy
	 17Yqb6k8YqG+wSrxbu/+eEZRZE9E7/XjrLS6zC4zhS+oQ1NHCQJ5gQheR03u9E5XSoYFE
	 g9iIYqxJqFG76vQ8kOp2xRE/0Ojuuyg/Fbfwd/Hk5jG0Fr56Pxsk6gtyW6Wh+gRaKs5rU
	 hGFwwUh/wPECAUbi4YzDMd7hG/edqRbLwIJQ9lCGjnVCuk+qGh+7thvMRQJSBfmVclA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=thNtxzJL;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B7CD606A68E
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:38:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B7CD606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=thNtxzJL
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 0A4C84E419E3;
	Wed, 16 Dec 2026 10:38:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CE5FC60887;
	Wed, 16 Dec 2026 10:38:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 28D23103C1EDE;
	Wed, 16 Dec 2026 11:38:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797417529; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=yF+g4o9jVkBDXRztD/CG0zI64cctqNo38mJskJtCkAU=;
	b=thNtxzJLoLK2ciExnjYdTS9EVVH3TrGzAx2olY8/ELF7sjWxGbVxWG+jmd+e4s8MLQlx6Q
	0cNmh11lyyUwna4gB0HxFv3USZj1NqLOFtLPPVBPXUB21Z4ozus1ox387v53pxhF9CqyPL
	xRYKxxB1kZXohRD1JRN4LtvVq+FxiGwQN3syB9a5PJw3rVAPswYrDc4NctNsE8XvDGkIlI
	hGS+5Hipee2w0fFNvQAGJQOiVVbR4POjxYkOnCoIVTfIX05zW0IsDCIvRIszClHLOY8GCQ
	wo3tVZSZDDEIK5fIw46yun7yd65hmHKJWDaGKvJzgmpZyaJLLGqChTS0IeYRvQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Wed, 16 Dec 2026 11:38:26 +0100
Subject: [PATCH v2 05/13] mtd: spi-nor: winbond: Add support for W25H12RV-M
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
Message-Id: <20261216-winbond-upstreaming-spi-nor-w25h-v2-5-3be65906a0e1@bootlin.com>
References: <20261216-winbond-upstreaming-spi-nor-w25h-v2-0-3be65906a0e1@bootlin.com>
In-Reply-To: <20261216-winbond-upstreaming-spi-nor-w25h-v2-0-3be65906a0e1@bootlin.com>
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
index 64fd44acf039..561e8b47ef8f 100644
--- a/drivers/mtd/spi-nor/winbond.c
+++ b/drivers/mtd/spi-nor/winbond.c
@@ -552,6 +552,10 @@ static const struct flash_info winbond_nor_parts[] = {
 		/* W25H64RV-M */
 		.id = SNOR_ID(0xef, 0x90, 0x17),
 		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_HAS_TB | SPI_NOR_HAS_CMP,
+	}, {
+		/* W25H12RV-M */
+		.id = SNOR_ID(0xef, 0x90, 0x18),
+		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_HAS_TB | SPI_NOR_HAS_CMP,
 	}, {
 		/*
 		 * Catch all entry to make sure all chips solely relying

-- 
2.56.0

