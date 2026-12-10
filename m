Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896812;
	b=V22uU2qvOe9cEglXW97upmJgCt5uikpvo/VHGemETVxA5JOmcHPvU2iDUjTLtmhnB8+b
	 uccPdHRsl2+mw2P3jWdUmly9pHbjSHCdT3gYP4EzO6RADhQhwBZ0oKl489fwyDWhPtMLH
	 ljta8w40smbx3BmoW1LUEx78mfXwfoQgn1PvoreDhpx953wYZH+ruyQ2hv4pH5aPYPzJ3
	 DEOntzHatPGhM8aU5iGmg/At+svcuzDJlYqf3IYHzBKI1I2YSW0Q9DgVxTrNUaF1MgYpl
	 Hiq3Sxj8l0IbB9IVQnRvGdrRrEFYT0NRdokeOC/pKhaeJ4lLc/BqUEydWzmkmzrp0iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896812;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status;
	bh=8E+1tarePwCL9UgRnYAH9yzOlcc9fiGoyt4LNdxpozc=;
	b=sdRBmsmptiqst9NkyG77f0NlYkrEnW+03Q+QHvmJgQedsYbrCLJR1qKrLFyVfXV0OIxn
	 roXxgmyB0nexbr5uAauygo2UBOzyeg39E/RIN02HQARKAnEHT/vQhReVlqtZHXWguD7Vj
	 llY2hVzpM6bLDsHk32sMjOHHA70cnduNCd7FLDBE949/Lk1heYbwTml/o8JX/0slF6x1m
	 oztMF6J4CGaBgdEB+sUMDSEeiAoi5SgT8qbJ88cttBH7d8Y41r7ng6lVvgeFHvn9uKnQw
	 Aww5ITfZQhNirQUS/GKGSaQdZqC6+8EbpNpNUq0in4O8QXUKxheGcuNlL9f0sLemc4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jmu.edu.cn;
	spf=pass smtp.mailfrom=jmu.edu.cn;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE68A606A329;
	Thu, 10 Dec 2026 10:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE68A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jmu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jmu.edu.cn
Received: from Vostro-3710.lan (unknown [IPV6:240e:3bc:2e87:7d50:d6f3:9330:c5d5:9c1])
	by smtp.qiye.163.com (Hmail) with ESMTP id 707265bec;
	Thu, 10 Dec 2026 18:00:05 +0800 (GMT+08:00)
From: Chukun Pan <amadeus@jmu.edu.cn>
To: SkyLake Huang <SkyLake.Huang@mediatek.com>
Cc: Andrew Lunn <andrew@lunn.ch>,
	Qingfang Deng <dqfext@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Daniel Golle <daniel@makrotopia.org>,
	"David S . Miller" <davem@davemloft.net>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	Chukun Pan <amadeus@jmu.edu.cn>
Subject: [PATCH net] net: phy: mtk-2p5ge: silent LED error in no pinctrl
Date: Thu, 10 Dec 2026 18:00:00 +0800
Message-Id: <20261210100000.332060-1-amadeus@jmu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa25f6552c603a2kunm8c84bf597ba09
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGENCVklJTxhOQ01JSU9MSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJT0seQUgZGEFJHkNMQUwfTktBH00dSEFCSEhLQRhOH05BQh
	hKWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0NMVUpLS1VLWQY+

Some devices do not connect the LED to the PHY, therefore the
LED's pinctrl does not exist. Ignore error logs in such cases.

Fixes: 26948c243041 ("net: phy: mediatek: add driver for built-in 2.5G ethernet PHY on MT7988")
Signed-off-by: Chukun Pan <amadeus@jmu.edu.cn>
---
 drivers/net/phy/mediatek/mtk-2p5ge.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/phy/mediatek/mtk-2p5ge.c b/drivers/net/phy/mediatek/mtk-2p5ge.c
index d1fb94406857..75f854a2ac81 100644
--- a/drivers/net/phy/mediatek/mtk-2p5ge.c
+++ b/drivers/net/phy/mediatek/mtk-2p5ge.c
@@ -362,7 +362,7 @@ static int mt798x_2p5ge_phy_probe(struct phy_device *phydev)
 
 	/* Switch pinctrl after setting polarity to avoid bogus blinking */
 	pinctrl = devm_pinctrl_get_select(&phydev->mdio.dev, "i2p5gbe-led");
-	if (IS_ERR(pinctrl))
+	if (IS_ERR(pinctrl) && PTR_ERR(pinctrl) != -ENODEV)
 		dev_err(&phydev->mdio.dev, "Fail to set LED pins!\n");
 
 	priv = devm_kzalloc_obj(&phydev->mdio.dev, struct mtk_socphy_priv);
-- 
2.34.1

