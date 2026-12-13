Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797205495;
	b=2zx9mTvXowQF4sZ5kxhEG3PyhiLR47/jkwTyFN+bDidBf78JnSdBfxbAgterCc1iE7yQ
	 B+7hQa83VDqu6IDzteozbZxY4/dpzu6V/7BLBzN54axWYsAiJWt5qexfx1mCiuQ2+WTkU
	 g4HPUcmtVizdokwY5lb75Yzwp1Mnc8LXY7ENeCim1a5UQVS3p/XsjYilfLaGSltPLNbiK
	 G5HKwmYYxwcu3ZcKNraBDl/T+lQIRaJuub8bNAFqQtGfDXWSsvxSJWJALskCo3eMag3bb
	 mUBtYNbCgu61qrds6nNl0/RR47BbwvbyCpwb/YgASb59kz02/yHph7E3LHIwydTBUGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797205495;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+oTBwXiPDjSA22I1lBalpSs9XjVCG6zLyN9J/7XSlMg=;
	b=faMIVaNiMfoHS6CuWSkZ6X0Y0VVlnKxZFRviVTd01NKw84drpIMmuULccslBIWSVCF32
	 ZXm7Buj2pd/NWzGqadnsnLsrPjbNTpauORCpLttIXWXECAz3LpBzD7z0XPlO1p7uM4ZAL
	 SjpFhCJHarTE7H/xM6CqFnZowPGsaYWrzFNJT44tmHOrhvVc14RN22ZZY29fEdhVD4Wc7
	 7YrOFKna4VZrchdLAmelUT9X9ek9D+Qer8fH/OUv208d6KerNHyF9e/Dzzu/CP6RFNT6E
	 azLA42B+pLn6NDErTUL42iQum2k4vOVAmV/YFQckf4T8jog5kvmiz2rmYB7PRL4Afmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BA75mP2H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 023DC606A336;
	Sun, 13 Dec 2026 23:44:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BA75mP2H
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797205494;
	b=iEBXVPyTRrJhvPmac/hZkgmM29sk+th7dMqZf8/UfJ4PNZN2AKukY3WVlHRXZk+m4fOT
	 qL5PYT5ayWsUoA7+8NYqv1Q5Sj+igTYWZ7q7NzLUrXYgbFnuaeixUzKbd6k3JY3+dzX91
	 krULsnWjgcNyH8O3Npv5EBpGglVVMDsC75IkZ0VxWhtrdXvTYMT6ehloD6n/adioJhgmj
	 uPCMUcqQwqZ7epN8kPhKYYMdXD63AOH9JRKQ8G0HDfEOoRAFr6NwYuo+K2JfClqD8lskB
	 R12YM09XL4CXDeD5pkjI4R9H+McigRD1GQQ/K5B61V7uOlXgOImgG6j44koz24eRvAA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797205494;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+oTBwXiPDjSA22I1lBalpSs9XjVCG6zLyN9J/7XSlMg=;
	b=xvTTZlQdQSdQE608IUH4E15Svb+edltPBQ6243KysdEew4z/8IDdeIgzIYG2jH+IK0mv
	 +aOujqsBPmLewCPWvNIJUzg6cxQJW6cedHOFoG2mGl633T6tPMoZfyrZzWGrHNDaFRnHz
	 OQd4VWZxWOywIJsvZ09oVwi6QhwmJOVKFT/HZYPTyV7akYK95ycCYwutPmClgI7XnSeA4
	 KTGFjpqY7JqosVOI9F2yuhYwj+8ZfzlY12+l5tcHrSxivEKOZEWu4mHprsTYAWAWMYO0p
	 FvX50Ou+6aPfjkSJz6D7DFgMIO4uJXMP+PfwvK4qgs/4hM5JsocTmxpzB8wqbjheOCQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 74B781F01563;
	Sun, 13 Dec 2026 23:44:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797205494;
	bh=+oTBwXiPDjSA22I1lBalpSs9XjVCG6zLyN9J/7XSlMg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BA75mP2HSP8ZkJ/mqUKR7wTFMhYiR/HCD4UlCsYlFDexTnHVrGa8t4Qw7SvQVXyyT
	 875Ja6vtHxoCLRe6Rur+/b8vOsmbGSMp0JbqG+f4nLc633jq8KtF53B+Dxzy9r9SKz
	 1bbZRlLfxVUi36mOXIWFcdJcGd3yPkoXjV9pFOKtEe7wRogQFkHD4AyNAmdwUHwiDX
	 voCO7Kmld+eDeNl+AxMLTj4/7+XJEaqXxJNM/DGtsqqeIGeOuXPqDKkBvNbFYr01g5
	 r4ifIHyvLJ6Zp+MYwdXYXkb7eR+xJ6AGACcTuUQJC8lCR84wMsyqdZvcn0eurCsp3F
	 uPZZD5M0fko4Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EF58E5377F;
	Sun, 13 Dec 2026 23:44:52 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 23:44:50 +0000
Subject: [PATCH RFC net-next v5 1/8] net: phy: add a driver for the MT7620
 embedded PHYs
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-mt7620-dsa-rfc-draft-20261208-v5-1-04f79bebed10@gmail.com>
References: <20261213-mt7620-dsa-rfc-draft-20261208-v5-0-04f79bebed10@gmail.com>
In-Reply-To: <20261213-mt7620-dsa-rfc-draft-20261208-v5-0-04f79bebed10@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, 
 SkyLake Huang <SkyLake.Huang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Vladimir Oltean <olteanv@gmail.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, 
 "Chester A. Unal" <chester.a.unal@arinc9.com>, Felix Fietkau <nbd@nbd.name>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 =?utf-8?q?Ar=C4=B1n=C3=A7_=C3=9CNAL?= <arinc.unal@arinc9.com>, 
 Landen Chao <Landen.Chao@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797205491; l=7964;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=RqvgC1+wGCZteWxSFJAHUJ9JCK9eb+xmLwT2QTtprzQ=;
 b=/8GiXCn2kNXdk+vseG1JzuNs/IJxsw8PQGNufK44Qf25zGIcL9eaEvC7ERpH5GPvO/SLYRw0H
 Ajwr277Hq+uCD0wGWeu+gVAV5N9w7IerXBKlnMV9en1AITW963LOu5n
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

The five Fast Ethernet PHYs embedded in MT7620 need a set of analog
tuning values that depends on the SoC package, written partly to global
registers behind PHY address 1 and partly to each PHY.

Serialize package tuning with the package lock and mark it complete
only after successful programming. A later initialization can retry
after an MDIO error. Hold the bus lock across page selection, tuning
and restoration. Use phylib paged accessors for the per-port settings
and identify the package from the SoC information.

The tuning values come from the Ralink initialisation sequence used by
OpenWrt's gsw_mt7620.c (John Crispin, Felix Fietkau and Michael Lee).

The ID matches the PHYs observed on an MT7620A ECO 6; other revisions
have not been verified.

OpenAI Codex (GPT-6) assisted with the implementation, tests and
changelog in response to Sashiko review.

Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 MAINTAINERS                            |   1 +
 drivers/net/phy/mediatek/Kconfig       |  10 ++
 drivers/net/phy/mediatek/Makefile      |   1 +
 drivers/net/phy/mediatek/mt7620-ephy.c | 173 +++++++++++++++++++++++++++++++++
 4 files changed, 185 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index c2ea536541a3..1ac12680208d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17054,6 +17054,7 @@ M:	Qingfang Deng <dqfext@gmail.com>
 M:	SkyLake Huang <SkyLake.Huang@mediatek.com>
 L:	netdev@vger.kernel.org
 S:	Maintained
+F:	drivers/net/phy/mediatek/mt7620-ephy.c
 F:	drivers/net/phy/mediatek/mtk-2p5ge.c
 F:	drivers/net/phy/mediatek/mtk-ge-soc.c
 F:	drivers/net/phy/mediatek/mtk-phy-lib.c
diff --git a/drivers/net/phy/mediatek/Kconfig b/drivers/net/phy/mediatek/Kconfig
index 3b9cf82c0cb2..5bec73ec6491 100644
--- a/drivers/net/phy/mediatek/Kconfig
+++ b/drivers/net/phy/mediatek/Kconfig
@@ -21,6 +21,16 @@ config MEDIATEK_GE_PHY
 	  common operations with MediaTek SoC built-in Gigabit
 	  Ethernet PHYs.
 
+config MT7620_EPHY
+	tristate "MediaTek MT7620 Fast Ethernet PHYs"
+	depends on SOC_MT7620 || COMPILE_TEST
+	select PHY_PACKAGE
+	help
+	  Support for the five integrated Fast Ethernet PHYs in MT7620.
+	  The driver configures shared analog registers and per-port tuning,
+	  selected by the SoC package reported by the MT7620 SoC information
+	  driver.
+
 config MEDIATEK_FE_SOC_PHY
 	tristate "MediaTek SoC Fast Ethernet PHYs"
 	depends on SOC_MT7620 || COMPILE_TEST
diff --git a/drivers/net/phy/mediatek/Makefile b/drivers/net/phy/mediatek/Makefile
index 6f9cacf7f906..4980f085ab9c 100644
--- a/drivers/net/phy/mediatek/Makefile
+++ b/drivers/net/phy/mediatek/Makefile
@@ -3,4 +3,5 @@ obj-$(CONFIG_MEDIATEK_2P5GE_PHY)	+= mtk-2p5ge.o
 obj-$(CONFIG_MEDIATEK_FE_SOC_PHY)	+= mtk-fe-soc.o
 obj-$(CONFIG_MEDIATEK_GE_PHY)		+= mtk-ge.o
 obj-$(CONFIG_MEDIATEK_GE_SOC_PHY)	+= mtk-ge-soc.o
+obj-$(CONFIG_MT7620_EPHY)		+= mt7620-ephy.o
 obj-$(CONFIG_MTK_NET_PHYLIB)		+= mtk-phy-lib.o
diff --git a/drivers/net/phy/mediatek/mt7620-ephy.c b/drivers/net/phy/mediatek/mt7620-ephy.c
new file mode 100644
index 000000000000..bc1e84ad0bed
--- /dev/null
+++ b/drivers/net/phy/mediatek/mt7620-ephy.c
@@ -0,0 +1,173 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * MediaTek MT7620 integrated Fast Ethernet PHYs.
+ * Tuning values from the Ralink initialization sequence used by OpenWrt
+ * gsw_mt7620.c (John Crispin, Felix Fietkau and Michael Lee).
+ */
+#include <linux/module.h>
+#include <linux/phy.h>
+#include <linux/sys_soc.h>
+
+#include "../phylib.h"
+
+#define MT7620_PHY_ID		0x03a29400
+#define MT7620_PHY_PAGE		0x1f
+
+struct mt7620_ephy_shared {
+	bool bga;
+	bool init_done;
+};
+
+static const struct {
+	u16 page;
+	u8 reg;
+	u16 bga;
+	u16 qfn;
+} mt7620_ephy_tuning[] = {
+	{ 0x4000, 17, 0x7444, 0x7444 },
+	{ 0x4000, 19, 0x0114, 0x0117 },
+	{ 0x4000, 22, 0x10cf, 0x10cf },
+	{ 0x4000, 25, 0x6212, 0x6212 },
+	{ 0x4000, 26, 0x0777, 0x0777 },
+	{ 0x4000, 29, 0x4000, 0x4000 },
+	{ 0x4000, 28, 0xc077, 0xc077 },
+	{ 0x4000, 24, 0x0000, 0x0000 },
+	{ 0x3000, 17, 0x4838, 0x4838 },
+	{ 0x2000, 21, 0x0515, 0x0517 },
+	{ 0x2000, 22, 0x0053, 0x0fd2 },
+	{ 0x2000, 23, 0x00bf, 0x00bf },
+	{ 0x2000, 24, 0x0aaf, 0x0aab },
+	{ 0x2000, 25, 0x0fad, 0x00ae },
+	{ 0x2000, 26, 0x0fc1, 0x0fff },
+	{ 0x1000, 17, 0xe7f8, 0xe7f8 },
+};
+
+static const u16 mt7620_ephy_local[] = {
+	0x1111, 0x1010, 0x1515, 0x0f0f, 0x1313,
+};
+
+static int mt7620_ephy_read_page(struct phy_device *phydev)
+{
+	return __phy_read(phydev, MT7620_PHY_PAGE);
+}
+
+static int mt7620_ephy_write_page(struct phy_device *phydev, int page)
+{
+	return __phy_write(phydev, MT7620_PHY_PAGE, page);
+}
+
+static int mt7620_ephy_init_shared(struct phy_device *phydev)
+{
+	struct mt7620_ephy_shared *shared = phy_package_get_priv(phydev);
+	int i, oldpage, ret, restore;
+
+	/* Global analog registers are accessed through PHY address 1. Keep
+	 * the bus locked across page selection, tuning and page restoration.
+	 */
+	phy_lock_mdio_bus(phydev);
+	oldpage = __phy_package_read(phydev, 1, MT7620_PHY_PAGE);
+	if (oldpage < 0) {
+		ret = oldpage;
+		goto unlock;
+	}
+
+	for (i = 0; i < ARRAY_SIZE(mt7620_ephy_tuning); i++) {
+		ret = __phy_package_write(phydev, 1, MT7620_PHY_PAGE,
+					  mt7620_ephy_tuning[i].page);
+		if (ret)
+			break;
+		ret = __phy_package_write(phydev, 1, mt7620_ephy_tuning[i].reg,
+					  shared->bga ? mt7620_ephy_tuning[i].bga :
+					  mt7620_ephy_tuning[i].qfn);
+		if (ret)
+			break;
+	}
+
+	restore = __phy_package_write(phydev, 1, MT7620_PHY_PAGE, oldpage);
+	if (!ret)
+		ret = restore;
+unlock:
+	phy_unlock_mdio_bus(phydev);
+	return ret;
+}
+
+static int mt7620_ephy_config_init(struct phy_device *phydev)
+{
+	struct mt7620_ephy_shared *shared = phy_package_get_priv(phydev);
+	int addr = phydev->mdio.addr;
+	int ret = 0;
+
+	if (addr >= ARRAY_SIZE(mt7620_ephy_local))
+		return -EINVAL;
+
+	/* Leave shared tuning retryable after an MDIO error. */
+	phy_package_lock(phydev);
+	if (!shared->init_done) {
+		ret = mt7620_ephy_init_shared(phydev);
+		if (!ret)
+			shared->init_done = true;
+	}
+	phy_package_unlock(phydev);
+	if (ret)
+		return ret;
+
+	ret = phy_write_paged(phydev, 0x8000, 30, 0xa000);
+	if (ret)
+		return ret;
+
+	return phy_write_paged(phydev, 0xa000, 16, mt7620_ephy_local[addr]);
+}
+
+static const struct soc_device_attribute mt7620_ephy_soc_match[] = {
+	{ .family = "Ralink", .soc_id = "mt7620a", .data = (void *)1UL },
+	{ .family = "Ralink", .soc_id = "mt7620n" },
+	{ }
+};
+
+static int mt7620_ephy_probe(struct phy_device *phydev)
+{
+	const struct soc_device_attribute *soc;
+	struct mt7620_ephy_shared *shared;
+	int ret;
+
+	soc = soc_device_match(mt7620_ephy_soc_match);
+	if (!soc)
+		return dev_err_probe(&phydev->mdio.dev, -ENODEV,
+				     "MT7620 SoC identification unavailable\n");
+
+	ret = devm_phy_package_join(&phydev->mdio.dev, phydev, 0,
+				    sizeof(*shared));
+	if (ret)
+		return ret;
+
+	shared = phy_package_get_priv(phydev);
+	phy_package_lock(phydev);
+	shared->bga = !!soc->data;
+	phy_package_unlock(phydev);
+
+	return 0;
+}
+
+static struct phy_driver mt7620_ephy_drivers[] = {
+	{
+		PHY_ID_MATCH_MODEL(MT7620_PHY_ID),
+		.name		= "MediaTek MT7620 PHY",
+		.flags		= PHY_IS_INTERNAL,
+		.probe		= mt7620_ephy_probe,
+		.config_init	= mt7620_ephy_config_init,
+		.read_page	= mt7620_ephy_read_page,
+		.write_page	= mt7620_ephy_write_page,
+		.suspend	= genphy_suspend,
+		.resume		= genphy_resume,
+	},
+};
+module_phy_driver(mt7620_ephy_drivers);
+
+static const struct mdio_device_id mt7620_ephy_tbl[] = {
+	{ PHY_ID_MATCH_MODEL(MT7620_PHY_ID) },
+	{ }
+};
+MODULE_DEVICE_TABLE(mdio, mt7620_ephy_tbl);
+
+MODULE_DESCRIPTION("MediaTek MT7620 Fast Ethernet PHY driver");
+MODULE_LICENSE("GPL");

-- 
2.53.0


