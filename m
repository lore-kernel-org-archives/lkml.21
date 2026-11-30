Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044311;
	b=VlfhUHc3SWYE19GrRnmfWh1kDBzTunceQdANyp6IPn2bpstYIjpDzjhKx7hIPFb0ApaV
	 f5l3t0deUGtjSkZh9pLTqI4DslJr/qIJY43Ki4iyYT9l4p9kNuMafPbH3ZKiElTml8Iou
	 nX5m214fHtbfV5XVIFgOJHec2gB9DurpisWvVm5ekREaGLv4Yz0r8QdwY7OeTK1YlW4rV
	 UZUrL5mTv7uEw7F1GD0JlcihSt2gndh7iW+v7xjc2T/voJ2a369UqB8r99Ou7wfBVWNyr
	 NbNZRZ+GKwb32t5soRIRwv7clWX5kBC333GdRaxYCBWy4KBeD+DrtpcdLt6uyPD3TXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044311;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=wPlAWlobTgS5comk4lolmRLKbynt7gcCXpDbq4B5zss=;
	b=tqidV/RfJYYoFHqYdXGjUVSxkVCKEkAcRC0aQQfbPqugke0DKnPGXiDFJcNPjQ7o1Pfu
	 5FJq8CQe8AzL467VYlADiJmuKGTGpdlkg4+Czf1H6o24gtf9j7DLcwlqebiG9CwiYfQc8
	 zmsZj9L1RRc1RNr2Y485VH2+YCKpii8mmGMleRrnMvK6I8oD572TX54sdnwyM465B/ZAs
	 QPBimjAmDXxSz2BLfNbv3OVuJjpM8UqQm/RE8YfDzc0WKmTpi55Z9SctUvO8Zc4GiMXuf
	 1+lo5esl5BF5TL0WobYtulPK0yyZHCHEDQMtUW68sLv9QxMmBX26Qiap53UVJvPp/SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OKcr59A8;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6611C606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6611C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OKcr59A8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=wP
	lAWlobTgS5comk4lolmRLKbynt7gcCXpDbq4B5zss=; b=OKcr59A8iftByC4YUg
	hiC7/gl5dQX8qNJeiWJ8YKcfEC6kt399MWxuk1e7F/1qtLhaz+G3vIOAlcQBXO3K
	9dX3bsGB0sg3uFP951KEedceIz+l51cjkWXOXYx+2RNAdTqO0S4UXCaEkd/kyjqb
	DAAoSRy60pkNGtwF3Q2hDtyfg=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wDnvz3jdQ1r+VhqMA--.53238S2;
	Mon, 30 Nov 2026 21:11:00 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: vkoul@kernel.org
Cc: neil.armstrong@linaro.org,
	mani@kernel.org,
	Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com,
	linux-phy@lists.infradead.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] phy: freescale: imx8qm-hsio: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:10:57 +0800
Message-ID: <20261130131057.80313-1-hppiscas@163.com>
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
X-CM-TRANSID:_____wDnvz3jdQ1r+VhqMA--.53238S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrKw4DZFy3KFyfJr1DXw1kXwb_yoW8JrWDpF
	Z7K348Jrn2qrWjkFsrZFWkGFyrWanFqrWUGw1kK345u3W5AFyjga1qvayagFyqqr4fCr43
	tFWkGF1fAay5ZwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRPEf5UUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7QS0fWsNdeSv4QAA3Z

phy-fsl-imx8qm-hsio.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but PHY_FSL_IMX8QM_HSIO does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 82c56b6dd24f ("phy: freescale: imx8qm-hsio: Add i.MX8QM HSIO PHY driver support")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/phy/freescale/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/freescale/Kconfig b/drivers/phy/freescale/Kconfig
index 7557b62..11a5188 100644
--- a/drivers/phy/freescale/Kconfig
+++ b/drivers/phy/freescale/Kconfig
@@ -41,6 +41,7 @@ config PHY_FSL_IMX8QM_HSIO
 	tristate "Freescale i.MX8QM HSIO PHY"
 	depends on OF && HAS_IOMEM
 	select GENERIC_PHY
+	select REGMAP_MMIO
 	help
 	  Enable this to add support for the HSIO PHY as found on
 	  i.MX8QM family of SOCs.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

