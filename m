Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043967;
	b=20qj1TZ34Z46Hsni5zMjzRhuRjb3YjxfA7F7ZErp8XpDVjYXpwyuHVMfkKXXZA/xtxh4
	 9jlZEuB15jIfCcbQ5r2AEKKJffOdaBPWiB1/ifbN9DD9TQzYQj8rHg/C8A/xQltwwsGzq
	 pAvQIvK13PxGTS5NF857/4zpNZMt/w+AzCiH5gQm7iqd4YeQp7B+5B9Pg+EbwVS7AATJA
	 Y7AN7ECoy+3ORIxS0rTthrRQJdahTyag2HLwtdFfPPhUPteZbtV0SFq+r7S03T8LK1yIM
	 7vWXPD5Yii/zMwy5nUjn08LP3xtH30q+nZ4RDk1FO7Zvbv2Re5s0seY+oG7YeX6tvrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043967;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=NLAUSBn7u3ll/ZXknMk683esG2rIeeTEBdnVOi+Tmxk=;
	b=LddMcWdhbmsn43zy1Wxf1edXppUCsf4ok0PV53hm2fHJZe6gNGVcgbOoZmfUeU+8+m2D
	 yEa3cgjP2mClXhyBvrF1WoIiVPgQRKw4/IuZPb+kS/RzqoK5EiPtsDgF53HaQrVCNlMGD
	 sfi0yEzrZ5CoQULqgsu4jJ7Gh3Xpg1VZ3bM2/3lEBNDfG6gA4GoB3tqWER7s+ggP1ANrp
	 GGataWLM+OWTY2P7u7VbcXKb5dKfh6dyJUSJjZAImUSq5gCXrr3N6d2XCSecJymV/TgD3
	 nm62y13BseYe5LYlResyWH4o+GC8vH1335LyaHbC2a1tu3ejci8IQ145/6l93Ch/lWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BvukanQX;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A77F0606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:06:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A77F0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BvukanQX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=NL
	AUSBn7u3ll/ZXknMk683esG2rIeeTEBdnVOi+Tmxk=; b=BvukanQXeoSrPEbNoq
	nk6zZxMVtkTW1HDNz0wf/vutvuP4jngbphfFK4aXf3Ld2YNPgC5oBthLjiWKtT/Y
	/ngSfdDU5yQrWKXbSDds/cYEGijwbPN4417XDI/VsZMZWoGPAx52tunIPuEtPdti
	bpV8nxLVFmEAkQyOAayz7xUNY=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgD3HyB9dA1roMAkIg--.35938S2;
	Mon, 30 Nov 2026 21:05:02 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: chunkuang.hu@kernel.org
Cc: p.zabel@pengutronix.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	dri-devel@lists.freedesktop.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	hppiscas@163.com
Subject: [PATCH] drm/mediatek: dp: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:04:59 +0800
Message-ID: <20261130130459.78998-1-hppiscas@163.com>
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
X-CM-TRANSID:PSgvCgD3HyB9dA1roMAkIg--.35938S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrKw4DJr13uF4xGF4kXrW5Jrb_yoW8Jr13pr
	Z7K34UAFWxJ3yYqF4UAFy8uFWrC3Z2gFW7Gr12qwsxWa45CFyakasYvay7KryUArs7Cry7
	t34kK347tFWUZrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRZ0eDUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7h5aI2sNdH46mwAA3E

mtk_dp.c initializes an MMIO regmap using devm_regmap_init_mmio(),
but DRM_MEDIATEK_DP does not select REGMAP_MMIO. The driver can
therefore be enabled without the required register-transport
implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: f70ac097a2cf ("drm/mediatek: Add MT8195 Embedded DisplayPort driver")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/gpu/drm/mediatek/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/mediatek/Kconfig b/drivers/gpu/drm/mediatek/Kconfig
index ad8c8b8..31f2aad 100644
--- a/drivers/gpu/drm/mediatek/Kconfig
+++ b/drivers/gpu/drm/mediatek/Kconfig
@@ -27,6 +27,7 @@ config DRM_MEDIATEK_DP
 	select DRM_DISPLAY_HELPER
 	select DRM_DISPLAY_DP_HELPER
 	select DRM_DISPLAY_DP_AUX_BUS
+	select REGMAP_MMIO
 	help
 	  DRM/KMS Display Port driver for MediaTek SoCs.
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

