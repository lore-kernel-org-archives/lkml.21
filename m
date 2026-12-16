Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417523;
	b=E8p7Iui3CSEafoLdI4oFkl5E9VU5codCe4Ija1HCdwHGkf/zjoHFccUgzsJS3mYNKhoS
	 KMcxt4aD1eU+Gym1K4picbedyxyvTi9R6LcAvSOMKXmifwWq8SdcO01kHsWFSXCPyAMSQ
	 a/zzwWglf1WlB4hiomJ4yyefivkVtrWAxXgnc+mzHyZXhYNZUmqESFayi1MsWYdQYhrZ4
	 AYZeLFwoXiQ2yq6njkQqdD05j9Dw80hCB7BOAAmVo2C1dHqLIxuY9wGzz4ymvK2OMDN95
	 Ft1hsjOxFoa363Fk4plBtIrqzZ6wiXQngf3KM/V3XbNqCVTbnxpwGbbpw1OW8/2X4Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417523;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=nMp+OBczJyQGULV85NFOKHncU5lclPIWMrtyMRMoPYw=;
	b=UDcRRuOBEMG2OVqqCliRMi6Dfq8CLmdse80KJEEJyWR7euGTqhXBfLuilN6PWhXnFpCF
	 G3O0nXAWVhdn+7mz4pn7WcclK9N/JNMPB4Y1F0frat6U1iZAARw77cGoKINLoR9nR1QgR
	 gLLX6E/Osx82yZgxSvOvc5YPqHTnvGIJNaIWTvb+fcR7X4raeEiw2BXcXs8rNEoYPly5M
	 Sa+HxWefHcjiBNpX4GsPClV3c7NRE5lUxZOlAMH931+YATDrfcQsPNHZ46E1O6FDwlxZ8
	 d0JGH7c10oC7q6GTdEiHIQNHIpeaIs2HHkHdOaMm/2sjMgxrf10BEFzSDn+W7tCZyFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CwTe2FSL;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72418606A68F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:38:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72418606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CwTe2FSL
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 1615A4E419E0;
	Wed, 16 Dec 2026 10:38:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DFED360887;
	Wed, 16 Dec 2026 10:38:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 18945103C1F06;
	Wed, 16 Dec 2026 11:38:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797417515; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=nMp+OBczJyQGULV85NFOKHncU5lclPIWMrtyMRMoPYw=;
	b=CwTe2FSLT2vAaZ32gu9wdGADMb0qXOl+rmNQzqgWBjB9mvPsV4P9wQT9bA2E1l5gTSRMUM
	eS4VzCv8/mb7K0NrtvELXkJn2o1LG/Xv+sFb2MOIAuNST62RwiprcC2RBZzWSYQJKlhh1n
	io4QxdWM6lCr5ioSGwjZ4NCGqWXNeiQoBEp1Ws5Ye/Zb4NVmTfRnkDQ2J2ENOddpCIo7rW
	mNMuejZcu6GC3Jsf5xRzKA4lgF2AKrJcReNVxI/4bkp/xXs/TtGVa2lyGKWgNwjTuFLmkh
	oBfjlOQ7owOKNn/l2KyUYYx6aXzBW2KZa+sz1LSIhl4XlCuIQdXb6aJcSvAn0Q==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Wed, 16 Dec 2026 11:38:22 +0100
Subject: [PATCH v2 01/13] mtd: spi-nor: winbond: Prepare introduction of
 W25HxxRV parts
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
Message-Id: <20261216-winbond-upstreaming-spi-nor-w25h-v2-1-3be65906a0e1@bootlin.com>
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

W25HxxRV devices are Winbond new automotive 3.3V SPI-NORs. The -Q
variants share the JEDEC ID of the W25QxxRV family (EF40xx), but report
a newer SFDP revision (minor 0Ch versus 0Ah), which allows
discriminating them. The -M variants have their own JEDEC ID (EF90xx).

They also feature the same on-chip ECC as the W25QxxPW family. 16 bytes
chunks are protected against single errors. In case a non-aligned or
repeated write happens, ECC is locally disabled until the next erase.
Add a match helper and apply the ECC configuration fixup to the
W25HxxRV-Q chips only, leaving the non-ECC W25QxxRV parts untouched.

Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
 drivers/mtd/spi-nor/sfdp.h    |  1 +
 drivers/mtd/spi-nor/winbond.c | 30 ++++++++++++++++++++++++++++--
 2 files changed, 29 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/spi-nor/sfdp.h b/drivers/mtd/spi-nor/sfdp.h
index 1e49ed548a7e..1cf02d141a72 100644
--- a/drivers/mtd/spi-nor/sfdp.h
+++ b/drivers/mtd/spi-nor/sfdp.h
@@ -13,6 +13,7 @@
 #define SFDP_JESD216A_MINOR	5
 #define SFDP_JESD216B_MINOR	6
 #define SFDP_JESD216F_MINOR	10
+#define SFDP_JESD216H_MINOR	12
 
 /* SFDP DWORDS are indexed from 1 but C arrays are indexed from 0. */
 #define SFDP_DWORD(i)		((i) - 1)
diff --git a/drivers/mtd/spi-nor/winbond.c b/drivers/mtd/spi-nor/winbond.c
index 51f6bcd3f8e5..df1d4c7a95f6 100644
--- a/drivers/mtd/spi-nor/winbond.c
+++ b/drivers/mtd/spi-nor/winbond.c
@@ -43,6 +43,22 @@ static bool is_w25qxxrv(const struct spi_nor *nor)
 	return sfdp_h->minor >= SFDP_JESD216F_MINOR;
 }
 
+static bool is_w25hxxrv(const struct spi_nor *nor)
+{
+	struct sfdp_header *sfdp_h = spi_nor_sfdp_get_header(nor);
+
+	/*
+	 * W25HxxRV chips are the automotive counterparts of the W25QxxRV
+	 * family. Their -Q variants re-use the same JEDEC ID as W25QxxRV.
+	 * Chips are very similar, but the W25HxxRV family features on-chip ECC.
+	 *
+	 * They can be distinguished based on their SFDP minor revision:
+	 * W25QxxRV: JESD216F, minor revision == 0Ah
+	 * W25HxxRV: JESD216H, minor revision >= 0Ch
+	 */
+	return sfdp_h->minor >= SFDP_JESD216H_MINOR;
+}
+
 static bool is_zd25q128c(const struct spi_nor *nor,
 			 const struct sfdp_parameter_header *bfpt_header)
 {
@@ -71,6 +87,11 @@ static bool winbond_rv_match(const struct spi_nor *nor)
 	return nor->sfdp && is_w25qxxrv(nor);
 }
 
+static bool winbond_w25h_q_match(const struct spi_nor *nor)
+{
+	return is_w25hxxrv(nor);
+}
+
 static bool is_w25qxxpw(const struct spi_nor *nor)
 {
 	struct sfdp_header *sfdp_h = spi_nor_sfdp_get_header(nor);
@@ -239,8 +260,9 @@ static const struct spi_nor_fixups winbond_nor_partname_fixups = {
 static int winbond_nor_ecc_configuration_post_sfdp_fixups(struct spi_nor *nor)
 {
 	/*
-	 * PW chips feature automatic error correction. Non 16-byte aligned
-	 * writes work, but disable error correction on the region until next erase.
+	 * Chips featuring automatic error correction protect 16-byte chunks.
+	 * Non-aligned or repeated writes work, but disable error correction on
+	 * the region until the next erase.
 	 */
 	nor->params->writesize = 16;
 	nor->params->flags |= SNOR_F_ECC;
@@ -669,6 +691,8 @@ static const struct spi_nor_fixup winbond_fixups[] = {
 	{ .id = SNOR_ID(0xef, 0x40, 0x19), .fixups = &w25q256_fixups },
 	{ .id = SNOR_ID(0xef, 0x40), .match = winbond_rv_match,
 	  .fixups = &winbond_nor_partname_fixups },
+	{ .id = SNOR_ID(0xef, 0x40), .match = winbond_w25h_q_match,
+	  .fixups = &winbond_nor_ecc_configuration_fixups },
 	{ .id = SNOR_ID(0xef, 0x40, 0x21), .match = winbond_jv_match,
 	  .fixups = &winbond_nor_multi_die_fixups },
 	{ .id = SNOR_ID(0xef, 0x40, 0x22), .match = winbond_jv_match,
@@ -688,6 +712,8 @@ static const struct spi_nor_fixup winbond_fixups[] = {
 	  .fixups = &winbond_nor_ecc_configuration_fixups },
 	{ .id = SNOR_ID(0xef, 0x80), .match = winbond_pw_match,
 	  .fixups = &winbond_nor_partname_fixups },
+	{ .id = SNOR_ID(0xef, 0x90),
+	  .fixups = &winbond_nor_ecc_configuration_fixups },
 };
 
 const struct spi_nor_manufacturer spi_nor_winbond = {

-- 
2.56.0

