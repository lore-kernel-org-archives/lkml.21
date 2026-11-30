Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044170;
	b=GRz0r2bvKpBiSnJyid8mv8AGYVAXoYmIb4CV+fEs6qbZA1jhNprIbO5vVJ2Ht1sAP3zy
	 ww+4ZwgwmWoXO9sGVONB+3gKn8r/aaL8Dmb1c8X1Tb+eM/Z9h4zRBQWuR0dGf3TAwb9cF
	 u0if4SSgW9NiV2AT6C8UOwVmDa/GYceQmFwkHhYai20Lqm9gzyD9URsgSkyhCHJt5RO3a
	 Ndq2+jNHIhKkblQmDXfmPr+4jzPIlljmHvufH6A3Jc32fdXtD1vkYG8jYsdYdluIzMfP/
	 tF8VRFVrouBT99+sherY3knAaUCcCckt4NK0uPgcGQljeDuLu3t8k+QveHWwIbf7nMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044170;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=r9HmxwHklseeQZG3Vw4hBjpgsHiU5Hpwmk7f/oYLR58=;
	b=2I8KtmeJlEf6RnlECCKsnZGCNvpeL13JSwoHQ6nzoohW0b8i8S0b4uP5D6WkFCBjAMF2
	 WikgfGYBnvaMZQ0oN+7YG6hvJ2wZT0IvaObolJMLs5eey07ftrR9dWki6aqb72L8BLFi8
	 T6hE+baErNLB5u2fBYUf7UQl/2CHUSEVQXxW8fCxjJKEXUeE7f3eUvyyI1jgn+CURiqPw
	 gLTVvQZmnoCWEft8mYbPl9gy5MPsxNf8OTsSnYBch5U6OPjKWEFFafGKNA2R/4BE/Aca9
	 CJX73yIgxyLJs8nZOXp0nLkyxFiulNI6ZEF2We/nMzpEyzYczpy1AidigAQSgr4LZTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XkF+xXHV;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A71606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36A71606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XkF+xXHV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=r9
	HmxwHklseeQZG3Vw4hBjpgsHiU5Hpwmk7f/oYLR58=; b=XkF+xXHVzYydYVDnvR
	zMmTne1vlzrFpGPCGe7nUP2vMrAayfFYbAsi5v0XoQ/Aerkq9jsUPhtfTuJl+PLb
	WdpC6eLu4b2h4ClAM3KosDJfqH7VSqd1/rEb0kE+eLc6Twq/3PMPDlGAebcZ/FW0
	k20Rq5rCGycuW8eHWtlMcUTeM=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3XyledQ1rS1yXLQ--.54608S2;
	Mon, 30 Nov 2026 21:08:47 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: miquel.raynal@bootlin.com
Cc: richard@nod.at,
	vigneshr@ti.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] mtd: nand: realtek: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:08:44 +0800
Message-ID: <20261130130844.79829-1-hppiscas@163.com>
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
X-CM-TRANSID:_____wD3XyledQ1rS1yXLQ--.54608S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrKw4fZFWrAry5uF1fWw1kAFb_yoW8Jr1fpr
	Z2ga48Cr1xGrWFya1jvay2kFWrJw1vqFW2kF1rt34q93WkZFya9390qay7Ga45AFs7JrWj
	qr9Yg3ZYv3WDArUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRyGQ3UUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7h+SW2sNdV9kAQAA3R

ecc-realtek.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but MTD_NAND_ECC_REALTEK does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 3148d0e5b1c5 ("mtd: nand: realtek-ecc: Add Realtek external ECC engine support")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/mtd/nand/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mtd/nand/Kconfig b/drivers/mtd/nand/Kconfig
index 1e57c8d..1d256d9 100644
--- a/drivers/mtd/nand/Kconfig
+++ b/drivers/mtd/nand/Kconfig
@@ -66,6 +66,7 @@ config MTD_NAND_ECC_REALTEK
         depends on HAS_IOMEM && HAS_DMA
         depends on MACH_REALTEK_RTL || COMPILE_TEST
         select MTD_NAND_ECC
+	select REGMAP_MMIO
         help
           This enables support for the hardware ECC engine from Realtek.
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

