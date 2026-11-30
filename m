Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044208;
	b=uKzx2VYaKANwk+fOY5U5kaozY5oAG/NwuwF9KOsqUAo3QRqVy21AK4W5DwJHmSlrq+kR
	 uvuAh3c44LD/2kkkQg8cr6drIWgPQmkYAYHa/L5GZ/fQvTAlhBsAByjEn8cQZhbxCnrcX
	 R/tfvEsdOvLNp6WEX6NYycTL7UB8n9BuU4rOKWmA2DtlMF9KG4IFXaslpXZ6tKODiYRei
	 PDB2GSFRtuL1GtUWMQrPCiAqORHRhZI2ttv9aJc1zjxP4cvpE/ItQfDAw8xfxospUBXbG
	 KUeAKevLPZEBrlw431/E8gB4178fmTc4Hknzge1j22Ev/SAhWsGwdVxbFmGWxv1QV1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044208;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=pskixPq36HpF2KYlrkCkht1irgRh7XtwIxtMm2N+piE=;
	b=UoYmQBdai9pWwROO9NdK+9zFmHLaQPNh5DaWe7NAl12Q3x5pt0Loz12EZf9gbnYSwe2D
	 IWBlh960cNbSSflLmUT5P/mRvbB8Woub6BZAw8a24VsqX35wgeFh7D4htfc4BjKR12MdZ
	 Ky3dGwn2ST3zMwntbkfJNw+uVUW4hrN9gUlN0IKSqXZSpzPWy2PKQFDh2cK5GzscntIYs
	 0uWGw7NxrhrNxgh9wq+Ejnj/Sw5e0G8ssJrI7z6H2mZaYy4Yz4VJOmZg6z6o1FdhBnx9P
	 aVzPLrUZCArXO49MxmodMTUp9wfBrALRqYztIkSrNn33pbGeZNHFeuFy+ijIIFWAjVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=X6IheAe2;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C75606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00C75606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=X6IheAe2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ps
	kixPq36HpF2KYlrkCkht1irgRh7XtwIxtMm2N+piE=; b=X6IheAe2Ace7vwQ74n
	omhwqgH5A1aunjBYmV7q1wfFzp1XVZIx9Cp8C8mcsOe+shNqVDx/NkrOKlLyYOpa
	AcF600aDk0UxUYuAQWqiNilDsJE8iVztyRbY2A/A6kxbIPO2BntuXR9RZzzZ7n9T
	ysfEOb1b8j9lholzHs9EL0Xb8=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wDnL4WRdQ1ryboPLg--.20679S2;
	Mon, 30 Nov 2026 21:09:38 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: vkoul@kernel.org
Cc: neil.armstrong@linaro.org,
	mani@kernel.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] phy: eswin: eic7700-sata: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:09:35 +0800
Message-ID: <20261130130935.80028-1-hppiscas@163.com>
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
X-CM-TRANSID:_____wDnL4WRdQ1ryboPLg--.20679S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrKw4DZFy3ZF47Wr18Gw47XFb_yoW8JryUpr
	ZrKa4UAr1kt3y2ka1UtFyI9Fy5Jan2gFWakFWkGwn8uF98Za4S9w4FqanxXa4vyrs7Ar4a
	qr9Yga43A3WUArDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRyGQ3UUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7hKfaGsNdZJszgAA3o

phy-eic7700-sata.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but PHY_EIC7700_SATA does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 67ee9ccaa34a ("phy: eswin: Create eswin directory and add EIC7700 SATA PHY driver")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/phy/eswin/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/eswin/Kconfig b/drivers/phy/eswin/Kconfig
index cf2bf2e..973e908 100644
--- a/drivers/phy/eswin/Kconfig
+++ b/drivers/phy/eswin/Kconfig
@@ -7,6 +7,7 @@ config PHY_EIC7700_SATA
 	depends on ARCH_ESWIN || COMPILE_TEST
 	depends on HAS_IOMEM
 	select GENERIC_PHY
+	select REGMAP_MMIO
 	help
 	  Enable this to support SerDes/Phy found on ESWIN's
 	  EIC7700 SoC. This Phy supports SATA 1.5 Gb/s,

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

