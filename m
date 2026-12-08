Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724349;
	b=f/5EbMyfLtcMA4C+gFdms2pr82WHmbGKFvBXSK65z+0C5Q4nIkMn5GQLoN5Lqlh8jgGw
	 +Vzdv91za24k/e9oRe+BU+d8yT/l/sHxCaZQ+JgBAXrsU+eX7gXh8VBpwSMLI9jBhLXZh
	 70+zNkKirJU/Ch3U43w7VWdwAgVekgiWZDOz4hrPeZkdo20WiJBtVd6RdqqYUUR8Q2znh
	 LvRU1FNqruQ6bapOsM1++Jy8xzmI1/jPg4F4k59st+U2tR483U4ZqMDMa4T2Vxy10QTP2
	 C3lEdSmtSF6dHdzUAOo/K4jki89Xmc0sg0X4ZC8FdOAmbZ7z91MEnzQeiHg1nco9SCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724349;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=DwurBwhAvJ3CMDShiLvR8LOZUDHusUs99xfFFUDJihY=;
	b=KYAqrp8fsctEri4evahzzpD2xHUf5IBZoK1MWke3Q/DVaNWeG4vdemRnYOJ8RuuAukft
	 MUyCu6aP5S+Jx9ptz0okVpi4OhyZcMdI96gc984fDFwnNibIrJ2aJ6dEaguQXkLCCtmlL
	 FEOi0crBAR8QYrQniBYgoiyzxkgA4JcJ8V4Ssbd5Nin2unkqVNIorPLRf8W+Q4yyeM4m8
	 aJ2ZgqcyHFF5BIpGKqNF1pjxPPVnDe3mGJk+pYDo01n3QdLCWd4PhTHiN1D4K1F2G7uom
	 0RC06/9ixN2/fSg+N/dpJAM8wxj05rPi8LZ89xVvKyYXcDeTCcbzy11ipYXT/LmNJdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=s7NJ+pOZ;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E88606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 10:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1E88606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=s7NJ+pOZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796724349; x=1828260349;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=AplxTGk/0nudpijpvfEGnNtXzSEZmXgUVAQcy3rfe1I=;
  b=s7NJ+pOZmTsAjBwkJMh4/jtwTrhm1zhVMGphhJNtmpfSxgoByG2NcMgF
   mjq7OCiTsAigM1VtRdSoMNI+2sEgy3D3WFA0Rox0qRd3/oya6Io3X41JT
   uZZwt+HtxyI/LH/4slan2gsAu0EOkMi9QSxpAyYxxB5kMMYEiHL5jY19r
   i160RVZoc9fLsRtsEUhiIq/jRWo40ykOiMS6nCqpxV8oQLrQbH4bFS5QY
   2fazN0nf3k+GhLZL44vO7xfVDlUeZXbjK9Y8ryWwHilHoSddxFfG5DsWm
   DNlMFo3H2U2O0Wvw5apQXKzogYzaufJ+2CLmjp6bzMuJX9gAaZPDTzXJY
   w==;
X-CSE-ConnectionGUID: Qs2GVqvsS/qK6SJXzEVbMA==
X-CSE-MsgGUID: O4aLjmh1RfuYKiSialM2jg==
X-IronPort-AV: E=Sophos;i="6.29,85,1794898800"; 
   d="scan'208";a="299017002"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 03:05:42 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.87.71) by
 chn-vm-ex2.mchp-main.com (10.10.87.31) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Tue, 8 Dec 2026 03:05:41 -0700
Received: from archlinux.mchp-main.com (10.10.85.11) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Tue, 8 Dec 2026 03:05:39 -0700
From: Mihai Sain <mihai.sain@microchip.com>
To: <pratyush@kernel.org>, <mwalle@kernel.org>,
	<takahiro.kuwano@infineon.com>, <miquel.raynal@bootlin.com>,
	<richard@nod.at>, <vigneshr@ti.com>
CC: <linux-mtd@lists.infradead.org>, <linux-kernel@vger.kernel.org>, "Mihai
 Sain" <mihai.sain@microchip.com>
Subject: [PATCH] mtd: spi-nor: Use device-specific logging in spi_nor_check()
Date: Tue, 8 Dec 2026 12:05:28 +0200
Message-ID: <20261208100528.1744-1-mihai.sain@microchip.com>
X-Mailer: git-send-email 2.56.1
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
Content-Type: text/plain

Replace pr_err() with dev_err() when reporting missing SPI-NOR
controller operations.

Using device-specific logging associates the error message with
the corresponding device, providing better context when
diagnosing configuration issues.

Signed-off-by: Mihai Sain <mihai.sain@microchip.com>
---
 drivers/mtd/spi-nor/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/spi-nor/core.c b/drivers/mtd/spi-nor/core.c
index c8aac8da0fea..8af1eab9c9b5 100644
--- a/drivers/mtd/spi-nor/core.c
+++ b/drivers/mtd/spi-nor/core.c
@@ -2116,7 +2116,7 @@ static int spi_nor_check(struct spi_nor *nor)
 	     !nor->controller_ops->write ||
 	     !nor->controller_ops->read_reg ||
 	     !nor->controller_ops->write_reg))) {
-		pr_err("spi-nor: please fill all the necessary fields!\n");
+		dev_err(nor->dev, "please fill all the necessary fields!\n");
 		return -EINVAL;
 	}
 

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.56.1

