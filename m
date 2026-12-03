Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796268726;
	b=daFUYd2iezkvT+jdRsNghOPyv959C1pzG/WjFHV0owiSzBYwNUb6otksRYo+SDpye2Xi
	 PBjdAcwyPn2rxn/O1a7OA+dC9CcTrAaF+dp8dCrz8YZL7gKJZLlXpyDwRX9zedNfUeH5B
	 +YfpejZxdI/dx1lygBe36YjT3/YZ51RVM1cys5uaF12/MLFoEO3UNZnXr0cg9wcLaj55O
	 Phf/TokGOfZRNuFs6TtOTGA+Dq6vaSbTmZ/POE01EugqOGvg8yhy42+TaGE7iXYVRolxt
	 BXDWyoq9nMEgz506fLoC4wu7bqw/JyCZlHxc/zz03detwv7st8XdEJiKdau1Xd11tFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268726;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=CZmObGf8BpAqS3syfTOnuHGAkenKqyh8aMf39c9YeU8=;
	b=TKttdaB5oliBbO23ohOAJG4HpkHKL75PmOyCWcriljI90EhoZBdlD9eMJBFf/rVj2xws
	 N+86C38f5MTClFXR8KaO1AU+542YANmWeH9ol/WMDwmmwQMsXBMmtyOShUIOObZjFIFMw
	 +8dQMOSPOjgGzPHPw1dKmPhCbtkAZIf3UPB45mabIFNeol2e64ziUGw2sm1MR9K0yTqmI
	 /oUCJkecubDwFESPdlmYP0k2oTL00Sq36WrfTNp48Uz1iRuCBJLPoIADwgTtBy2dAtmjF
	 hEymk1wvJtDh3XAlvr+5OEyqevH+6c6eC2lhZltzSXxmqoaFexTQl7fQmFkxscoytNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AeVuU0CX;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE0FE606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 03:32:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE0FE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AeVuU0CX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=CZmObGf8BpAqS3syfTOnuHGAkenKqyh8aMf39c9YeU8=;
	b=AeVuU0CXkuQpxXUVTtW08F1agWsSWSQDWv3FkW/9alOQSDlB+WVgEm9VGF7kdi
	Ou0+J2p7/dcAhtO6kcyqvpeN/c63H3iVTPq49SsW2iuk38HledRurayIFGhjw1/x
	l6wZX1FNnOfB1nWFq1x/odO8c34RW2VFo+pZ7uEcRxVt8=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wCnQzeX4hBrAbUEMA--.33804S2;
	Thu, 03 Dec 2026 11:31:36 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: miquel.raynal@bootlin.com
Cc: Pengpeng Hou <hppiscas@163.com>,
	richard@nod.at,
	vigneshr@ti.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Andrew Davis <afd@ti.com>
Subject: [PATCH v2] mtd: nand: realtek: select REGMAP_MMIO
Date: Thu,  3 Dec 2026 11:31:33 +0800
Message-ID: <20261203033133.56889-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
Content-Type: text/plain; charset="utf-8"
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
X-CM-TRANSID:_____wCnQzeX4hBrAbUEMA--.33804S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cry5AF47Ww1fGryDJF43Wrg_yoW8Cr1Upr
	Wvka4j9r4xGrWrG3yY93WUCFWrGwsxtryUuan5J34Ivas8Za45Ca90qay2q3WDA393u3yj
	qryrWFnY9a1DA3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pR-zVUUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7Ri9hmsQ4phnRwAA3v

The Realtek ECC engine uses devm_regmap_init_mmio() but does not select
REGMAP_MMIO. Select the backend so the driver can link without depending
on another driver to enable it.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 3148d0e5b1c5 ("mtd: nand: realtek-ecc: Add Realtek external ECC engine support")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
Changes since v1:
Use Kconfig tab indentation throughout the affected entry, as Andrew
Davis suggested.
Previous version: https://lore.kernel.org/r/20261130130844.79829-1-hppiscas@163.com

Codex assisted with patch preparation and the changelog.
Current review: Codex (Assisted-by: gpt 5).
Static review only; this revision was not built.

 drivers/mtd/nand/Kconfig | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/mtd/nand/Kconfig b/drivers/mtd/nand/Kconfig
index 1e57c8de857825d7ff87519b5b0d9a768aa293cc..7a7e8854a2bf7ec0120eaf56e23252e863344aac 100644
--- a/drivers/mtd/nand/Kconfig
+++ b/drivers/mtd/nand/Kconfig
@@ -62,12 +62,13 @@ config MTD_NAND_ECC_MEDIATEK
 	  This enables support for the hardware ECC engine from Mediatek.
 
 config MTD_NAND_ECC_REALTEK
-        tristate "Realtek RTL93xx hardware ECC engine"
-        depends on HAS_IOMEM && HAS_DMA
-        depends on MACH_REALTEK_RTL || COMPILE_TEST
-        select MTD_NAND_ECC
-        help
-          This enables support for the hardware ECC engine from Realtek.
+	tristate "Realtek RTL93xx hardware ECC engine"
+	depends on HAS_IOMEM && HAS_DMA
+	depends on MACH_REALTEK_RTL || COMPILE_TEST
+	select MTD_NAND_ECC
+	select REGMAP_MMIO
+	help
+	  This enables support for the hardware ECC engine from Realtek.
 
 endmenu
 

base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790

