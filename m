Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045707;
	b=IGeY1D8q8WVkR7dcquzf2KTR1HSYOPJvasO/9v/RuSaNN22YsejG1SxkXEbkdDlk/EKP
	 ZSV3aj0cHg/5IXRNRHxP02ZBVrpF9R+q0Z/3r7/17AjkfagjSg/BG1Yy/ImpeK3IFz4Jy
	 Yer3kCw92EPCY3uR9RUWR/BeS/GY44Q7VpHhJapKsnw+DkQ31Cx170+/HECUwIiNCKeQQ
	 7D/oe5PAGlKTWgV7WyVc6aOdzRYcISfrBb3WFHkrZRe3iSCb0TB7q/OdLsVxgb0W89KIR
	 /sH4sn1APiHpz4IX6md4cZ4xBmzhDS6xstV9BdxMpC6WPVbxGMZ2Fo4csICLzaxqCOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045707;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=llDggxype5KbLSiynB4bvtZrKcBazAKI83DSyFtSGKk=;
	b=5sdbLuFQR2XHUWTgXWBEpolbZnqohHKyC7VGHuNbKB+znirTmSWJvbRCDR9OynI417/s
	 IDlKhUmt9SavN2pHiFDFS0f77TNH7ON4qRovRnxKD3PHS1a/NwCSZFju46KL7DRBzDyiV
	 QqVSgHo55pk42TNqj8gBJzgsCebVoO68LG5u29wxqAeOauFEPs3B27tucSe+iCGQZAdId
	 cLTxeXPQMrK0zX0Q8oaa4sdXJhU6mWr9FCDQUUZ+xB1TFG7AjGbpkaWd4Wlpn/rZUTPRU
	 SkZczsAaneiI4J0Iq+XpgtxSbBfYSaqPNZn5+MBRuFz01naOzouoMuY1LxKtVGrvPOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZJOSLoip;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44BE5606A31C;
	Mon, 30 Nov 2026 13:35:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44BE5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZJOSLoip
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ll
	Dggxype5KbLSiynB4bvtZrKcBazAKI83DSyFtSGKk=; b=ZJOSLoip0JnZ5P1rVy
	WnWmQFYwE61+zdEFiNgHoXy+38S5tcT0UZl9ICG+hzGTpkryFDs1ri2oRqHTuZ4k
	edRm0odfQyye9N7//UgzlTNrshwh6Gp5Qh5asslpZ41xzxQvmEFwl3X2MEnKopkw
	TbhS/ZfJ5bs6oi9ZzDD/y4e4U=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3Xzszew1r2kVuMA--.59088S2;
	Mon, 30 Nov 2026 21:33:40 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: bp@alien8.de
Cc: tony.luck@intel.com,
	kflin@nuvoton.com,
	yschu@nuvoton.com,
	andrew@codeconstruct.com.au,
	avifishman70@gmail.com,
	tmaimon77@gmail.com,
	tali.perry1@gmail.com,
	venture@google.com,
	yuenn@google.com,
	benjaminfair@google.com,
	linux-edac@vger.kernel.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] EDAC/npcm: Select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:33:37 +0800
Message-ID: <20261130133337.85474-1-hppiscas@163.com>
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
X-CM-TRANSID:_____wD3Xzszew1r2kVuMA--.59088S2
X-Coremail-Antispam: 1Uf129KBjvdXoWruw17CFykuF4UGF1UZw4fZrb_yoWkuFg_uF
	ZYqF47Ja1q9rWDCrnrXF4SvrWFkan5ur17JanFgwn3ZryfZFZ2qrs0kFWqqw17Gw4UGFn0
	q39YyrWxCw17JjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7VUUgdjtUUUUU==
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7RQK0msNezSW6wAA31

npcm_edac.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but EDAC_NPCM does not select REGMAP_MMIO.
The driver can therefore be enabled without the required
register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: d244c610f1d9 ("EDAC/npcm: Add NPCM memory controller driver")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/edac/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/edac/Kconfig b/drivers/edac/Kconfig
index 4c70729..7e6f17d 100644
--- a/drivers/edac/Kconfig
+++ b/drivers/edac/Kconfig
@@ -550,6 +550,7 @@ config EDAC_ZYNQMP
 config EDAC_NPCM
 	tristate "Nuvoton NPCM DDR Memory Controller"
 	depends on (ARCH_NPCM || COMPILE_TEST)
+	select REGMAP_MMIO
 	help
 	  Support for error detection and correction on the Nuvoton NPCM DDR
 	  memory controller.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

