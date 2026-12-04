Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349571;
	b=xVBsPmbpasqRwiPC4IJc2jqN3PEb+aSbVWZDOZkGwcs9aPC10y6OHaerviUHzHUACKBA
	 rtYjqCFQYfr2GceGiX04FFxfDMsRLwfH740Z1kUOjrAuOPN9cgrSRgXC5EVpLlpW5LRzb
	 ZjH7XXAeHa7tAbPNTnO/pj6Q2RhqfvNR4o6GhBkajVGVzwjB/jwD8tgSGZEWtGOflrhHX
	 OnbKpZ5TkKAFOUW0k10twppyDUf+m5+v5K/PHXSsvrHJaHzzvETU+HL901h6JAWTZ2JIq
	 NEhPKwKNGPPbU1ipsCRlTMlCay3bco4TT+IC1Gil9W+fNea7UrlYaLCuYREesX+KRtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349571;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=P9jHVLtdsOzo6x6PkMoPQKOE3GKRCcSDGAKXbbt/sIY=;
	b=BzPEic43dVF4vFySQcspxkOoMe7MjwhbXJseFthmF1QUz22dGBqsSKb7/z0u9H/cQhh3
	 6/220i1w3fHxb3btwCJWe4DBb1KaMeIYJ5Am20I6Wskwy/1VrVkeR5tqWfRpuxGxV7fxZ
	 +1z2hhgto8HuPUwVICfLIclHiZ+GYNk7gHAaas1RcfQ3kjwkcg7Nbw53xStmR6fjqKpeg
	 QRSrdjzxQbQMX0b5rCOIwDyCeg/SMmTU7gUwtMWSrd730R5NO6kV9TtJPDkOySlUEY4tm
	 zvL4ZzdK1v/d+Ny8NdTQpm/7oc0/9ABFqUp6CTmAoGWXFnBCVZ3mkeZ8S6JzhWsOtdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="RRelZ6j/";
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D943F606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 01:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D943F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RRelZ6j/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=P9
	jHVLtdsOzo6x6PkMoPQKOE3GKRCcSDGAKXbbt/sIY=; b=RRelZ6j/eonvlsqX9Y
	k22utb/ZrsfI+tYE3URUNXgGAqwLi3I4Z00VQQVD+PwXdTEqzE1SqJt0feHKccgt
	0pjyFtueQRK83FqG/tDrYNBpaHidW1b5i207QJUdkzq50j0tJG3I4uhyVvPOuNJJ
	ngYE8aUiVV6NSCMTe2aK1hVfM=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wCnA2xQHhJr0ImvMQ--.21421S2;
	Fri, 04 Dec 2026 09:58:41 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: Richard Weinberger <richard@nod.at>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>,
	Hauke Mehrtens <hauke@hauke-m.de>
Subject: [PATCH] mtd: rawnand: xway: depend on MTD_RAW_NAND=y
Date: Fri,  4 Dec 2026 09:58:38 +0800
Message-ID: <179634951882.74470.11507529546459165045@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wCnA2xQHhJr0ImvMQ--.21421S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF48CF4DJF1UZw4DCw4rXwb_yoW8Ar1fpa
	yDJayUCr4DWF4FkwsFqa4fWFyrG3sxJ39093Z8WasY93W3ZFy8Zrs8tr17t3W0yF1xJw47
	ur9Yg3ZYkFy5ArUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRYjgwUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7hL6w2sSHlKTnQAA3+

The XWAY NAND controller uses built-in platform registration and calls
the raw NAND core. A boolean controller selected under a modular raw
NAND core cannot provide a working built-in driver.

Require MTD_RAW_NAND=y for MTD_NAND_XWAY rather than relying on how the
top-level MTD directory happens to be entered.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 73529c872a18 ("mtd: nand: xway: disable module support")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Starting from the MIPS XWAY defconfig with MTD=y, Kconfig previously
accepted the driver with MTD_RAW_NAND=m. After the change the driver was
disabled with a modular raw NAND core (also with MTD=m) and remained
selectable with both cores built in. This was a Kconfig test using the
kernel dummy cross tools; no target binary was built.

 drivers/mtd/nand/raw/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/nand/raw/Kconfig b/drivers/mtd/nand/raw/Kconfig
index 1f4053e531fd88e2c25df663e82b122e0dc09bab..64ebd3b7a7134efe3c06c3c1c5f170cc495c070c 100644
--- a/drivers/mtd/nand/raw/Kconfig
+++ b/drivers/mtd/nand/raw/Kconfig
@@ -285,7 +285,7 @@ config MTD_NAND_FSMC
 
 config MTD_NAND_XWAY
 	bool "Lantiq XWAY NAND controller"
-	depends on LANTIQ && SOC_TYPE_XWAY
+	depends on LANTIQ && SOC_TYPE_XWAY && MTD_RAW_NAND=y
 	help
 	  Enables support for NAND Flash chips on Lantiq XWAY SoCs. NAND is attached
 	  to the External Bus Unit (EBU).

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

