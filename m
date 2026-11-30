Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044778;
	b=CTArtO9mRiaoMZ9rZ4lkG60XabX9ESUgvI+7xBFjIjrZ5PFMDV/T3UZn8iVQ9Mu99SrA
	 pS+37MFspr52RPemEvauLiS00IIrTwclvFg5g93KlzO0GJydHPPJC5f6eq4TifLm6jixd
	 4QIPN/v4ChpllOpTh7Fn/KWZ3qjKnJz94kgxRBjJLAmYS1mQUpwfS3NKEso3NQ3Zl/Y9V
	 mtnSzZB0+bRbZvNgyhTl9FtYEp69RQ6yeFayUd8IFX7dTzpFJQDe3P8Z7eu441WI2dbPk
	 X8fyvRiOy2Nfhg+WT6bBOFBwYKhhsljRRq7Zf4wpBL5d4xeCSPrWcMZqwivfHtZ3Z6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044778;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=4v7jsDr8fTJd6IqJAh3hw6ztDeL1xrf3Xe7V5tDGYdI=;
	b=COrFMv2K0+71kqUe4Z0So2UR5XiDVut3M7F6/uRC5cD1VCxikse+fH2l3gE860uoxd1u
	 rYNxr/V38S0TaNEU5QRQFEoE9mHKGYI/ILBmLTioCcLUOqBTpxfLOeL+n9DrW464XAN7b
	 bp64ebZ21tM7RXWpV6/vXEE5StOfd7L3ahK/EcGJWog+soaPftvb5vlcCIHy1p7bw5nK1
	 qjvjgKXMD3IRs7PfmcX0ckrfVHUmhKUq+z5GXu80a4APECIwg6D3TIjjti/3NFan2npn3
	 jEEQYfKwTTu1p/SYVsV9q5riSVJ7PLU22H/vCIE+G3qbfXzqb7FXxO22Sle/6jiphFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="f5Gm/3a8";
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB870606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB870606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=f5Gm/3a8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=4v
	7jsDr8fTJd6IqJAh3hw6ztDeL1xrf3Xe7V5tDGYdI=; b=f5Gm/3a8SgM48k/yzG
	vzaUM3i5PkkDIN0s5fdEz5lHwRy9lIZ5kA4vSB1r3P8dqF4/EH077ogBq3BwGVHt
	/yxVfqeoJOBZyVk9D5+ew6yRpk/sHaXYR+Q4/1fS5SR0nnArNM9SCkFR8iwsCpip
	iVRAv5OhTZ/TlmKoVW09cDnmU=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD33yTLdw1rjPNqLQ--.61437S2;
	Mon, 30 Nov 2026 21:19:08 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: p.zabel@pengutronix.de
Cc: Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com,
	linux-kernel@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	hppiscas@163.com
Subject: [PATCH] reset: imx8mp-audiomix: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:19:06 +0800
Message-ID: <20261130131906.82444-1-hppiscas@163.com>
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
X-CM-TRANSID:_____wD33yTLdw1rjPNqLQ--.61437S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKw4DZFW8tFyDGrW8ZrWfuFg_yoWkuwb_Wa
	yvvr1xJa1qgr98CFnFqFs3ZrZYya98Wr1xJan5tas3uay7ZF1F9rs0gr1Fvw17Ga18XF98
	XwsYyFW29w17JjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRiv31JUUUUU==
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gwv92sNd8zPYgAA3K

reset-imx8mp-audiomix.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but RESET_IMX8MP_AUDIOMIX does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 6d6818abec26 ("reset: imx8mp-audiomix: Switch to using regmap API")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/reset/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
index eda9c69..1fe8bde 100644
--- a/drivers/reset/Kconfig
+++ b/drivers/reset/Kconfig
@@ -156,6 +156,7 @@ config RESET_IMX8MP_AUDIOMIX
 	depends on ARCH_MXC || COMPILE_TEST
 	select AUXILIARY_BUS
 	default CLK_IMX8MP
+	select REGMAP_MMIO
 	help
 	  This enables the reset controller driver for i.MX8MP AudioMix
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

