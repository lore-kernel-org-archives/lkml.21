Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045764;
	b=JOXrOztXmIgxO6xW1+BDJK35iA+qpkeWYGnlDyfe9OWQVp7L61v3yIBP/jfp+IJPks3Z
	 R6+e8ElORU/wNkPn+QB7rAJ7DiL5fWmSubj4CqEbs2PteTNwsxjqMNHvAtZPpiRKdL+SV
	 /JmZYPagiH5Xa2lW1oGPs5tzh1Hib6YjOlD2DMJ7LNt0BfVvdq5OYl/csf4v2BhfEqL7R
	 h170XQsIlOWYBWuvp/kg389uy1Y2IalsCx90fvsUhlv8QCpC3b0r5klg7iF0V4AWJQ/3C
	 MjdOd00tuRXYpKK3J2WQ2O383LWnGugRmSleRvVbz/3uCv+va/jI6eSe5yVNv0OKXjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045764;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=M5otlbrEGD1UwPXdHe4rYoxVko/U6k007h600jT+LM0=;
	b=q1pDpZ4sYEzsKTrMQYywbsXFk5ItV9jnM8y8XyMY9a7dKOTsFRg0th5B/hyUByvi3bBM
	 RK5eRrcdma0w+3AOSqfpJeUBt8GuyKL89RdkoyDaHx8i/VQT/7mGygiBIV5pdIg38K+Y4
	 d0lN71Qdlko6kMvexwv86I9IwZ/leFlbzfQp6+WPc97eIeitEaQGXMRMKpTP30uDbZZJl
	 vxAIcohzlCvzRyWcH8TmhGtOtf3kkMLLrDOltal77zzmcXx08ufGL6c5JNdSZWVdCyRi7
	 jPPz4qurKOP1uFDYH8YBX7Lrk+XI0eXg8w+V9tbpL24HWX5XQXQAlMnYSi7/lsSEGCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FvMyezb+;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B97606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:36:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3B97606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FvMyezb+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=M5
	otlbrEGD1UwPXdHe4rYoxVko/U6k007h600jT+LM0=; b=FvMyezb+gSUUpozNkK
	GA37h/pis5MbK8bCJKHaDUQ8zynWik9Wh8b1sXHaLIwpThXvdifRJvCDqIrbXrZd
	XOXYkScfqbWLPSedajFkszH0hL46LupOzg3InP6DYmyvE6RV1LZZU0ROtaPrl9tR
	6PNjU1YJTndAB26b9AfxuDQyw=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3HzCFew1rAINuMA--.55562S2;
	Mon, 30 Nov 2026 21:35:02 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: chunfeng.yun@mediatek.com
Cc: vkoul@kernel.org,
	neil.armstrong@linaro.org,
	mani@kernel.org,
	chunkuang.hu@kernel.org,
	p.zabel@pengutronix.de,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-phy@lists.infradead.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] phy: mediatek: dp: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:34:59 +0800
Message-ID: <20261130133459.85739-1-hppiscas@163.com>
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
X-CM-TRANSID:_____wD3HzCFew1rAINuMA--.55562S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7JF1rJF13AFyDXryfZr4ktFb_yoW8Jr4DpF
	Z3Ka48AryIqrWUJr4UAa4UCFy5Cwn3XrW3tF12gws09a45A34S9ay0yay2yayjyrs5C3ya
	qasYga97JF4DAr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JU5HUhUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gYe5msNe4Z1+gAA3E

The device-tree probe path creates its own register map with
devm_regmap_init_mmio(), but PHY_MTK_DP does not select REGMAP_MMIO.
The legacy platform-data path receives a regmap from its parent, but
that runtime alternative does not remove the MMIO initialization
reference from the driver object.

Select REGMAP_MMIO so the PHY driver has the backend required by its
device-tree probe path without relying on another driver to enable
it.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 5cba2e8177fa ("phy: phy-mtk-dp: Allow probing with devicetree match")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/phy/mediatek/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/mediatek/Kconfig b/drivers/phy/mediatek/Kconfig
index 9beffd1..7cfc732 100644
--- a/drivers/phy/mediatek/Kconfig
+++ b/drivers/phy/mediatek/Kconfig
@@ -108,5 +108,6 @@ config PHY_MTK_DP
 	depends on ARCH_MEDIATEK || COMPILE_TEST
 	depends on OF
 	select GENERIC_PHY
+	select REGMAP_MMIO
 	help
 	  Support DisplayPort PHY for MediaTek SoCs.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

