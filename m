Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032821;
	b=zXhdam7DkVVhZ73y2UkLbUkhkJkd/+9DDQ0JXq7lqlH5+79e67nItFOLKryRy3fm5Pfm
	 Qn626rmudgXpNWSG0XjzZohD4RVArC+N5Hyx9uMmlbigg8/K59yB5Mn6aDa86IhNV7yMn
	 QN8zW5TUtZe2UHUY1vl4vo9sJi3USVeXwQ+5yaFCO8l38qBy17bKW5Aro0NNM6keyoiHc
	 no6O8mBxT/HN5EB5J6r5geaYP/v7I6KBrirunQrYjINWH1Vu3RaRSvCap7lnFHQA2n+iV
	 RhSvfa926E+q41qZsaZptyS/MNd9wuyeuw9Fe60v2MYgTHz+S74kZ1PNyD3tE0pz51g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032821;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status;
	bh=BGQ40LJIWVvTCM3Da0P8I8vjrrk9JBF/B040Fb4DP5E=;
	b=z+EToEC5BdMIFmxxroc+miI+7yriYYMjPH3SFuSrpd1mwkoBkjAEYzzIA4bCxPmApKFB
	 KzOvhS9IO4exzKzcSra80F+nKVkMKgiDRlBudbFRdjPQvXzT8XCrRW4yVfzafwQW9kKKn
	 1bAYr5JP2qZ/qkWP/ixKW8ylTIOqnxMCE4QWHbXZH/zM8Ra+wuX6plGxiqL8tXk+sms+H
	 qQBbjc4NYe5+ZaRp4L19RP5U+VuKxqUevDsURMWoplADjMw2qzYT4iTsWbDNy37uyOx+K
	 QRumVaFkmE7td9nkGSDX9MsNNNRLvyDd/Lk1NgXEXo0kKi6MbHnjUCRwqffl6P3es2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jmu.edu.cn;
	spf=pass smtp.mailfrom=jmu.edu.cn;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 986D1606A31C;
	Mon, 30 Nov 2026 10:00:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 986D1606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jmu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jmu.edu.cn
Received: from Vostro-3710.. (unknown [14.220.232.40])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56806b043;
	Mon, 30 Nov 2026 18:00:09 +0800 (GMT+08:00)
From: Chukun Pan <amadeus@jmu.edu.cn>
To: Frank <Frank.Sae@motor-comm.com>
Cc: Andrew Lunn <andrew@lunn.ch>,
	Paolo Abeni <pabeni@redhat.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	Chukun Pan <amadeus@jmu.edu.cn>
Subject: [PATCH net-next v3 1/2] net: phy: motorcomm: add led_brightness_set for YT8521
Date: Mon, 30 Nov 2026 18:00:00 +0800
Message-Id: <20261130100001.3346131-1-amadeus@jmu.edu.cn>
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
X-HM-Tid: 0aa22be5caa003a2kunm2291d12143cc9e
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTkxLVhgdHR9NTB0ZTEIYTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKT1VJSUtVSUhJVU9LWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+

Add support for manual brightness setting on YT8521/YT8531 PHY.
Switching to the netdev trigger will disable led forced mode.
Testing with netdev and heartbeat on the Radxa E20C (YT8531).

Signed-off-by: Chukun Pan <amadeus@jmu.edu.cn>
---
Changes in v3:
  Use GENMASK() to describe the FORCE_MODE field
Changes in v2:
  Fix macro definition location
  Add missing checks for using ytphy_read_ext()
  Clear force led status in led_hw_control_set()
---
 drivers/net/phy/motorcomm.c | 49 +++++++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/drivers/net/phy/motorcomm.c b/drivers/net/phy/motorcomm.c
index a87e83fdf590..e0c6477a53e4 100644
--- a/drivers/net/phy/motorcomm.c
+++ b/drivers/net/phy/motorcomm.c
@@ -271,6 +271,10 @@
  */
 #define YTPHY_WCR_TYPE_PULSE			BIT(0)
 
+#define YTPHY_LED_GENERAL_CFG_REG		0xA00B
+#define YTPHY_LED_FORCE_EN(x)			BIT((x) * 3 + 2)
+#define YTPHY_LED_FORCE_MODE(x)			GENMASK((x) * 3 + 1, (x) * 3)
+
 #define YTPHY_PAD_DRIVE_STRENGTH_REG		0xA010
 #define YT8531_RGMII_RXC_DS_MASK		GENMASK(15, 13)
 #define YT8531_RGMII_RXD_DS_HI_MASK		BIT(12)		/* Bit 2 of rxd_ds */
@@ -1775,6 +1779,44 @@ static int yt8531s_config_init(struct phy_device *phydev)
 	return phy_restore_page(phydev, old_page, ret);
 }
 
+static int yt8521_hw_led_on_set(struct phy_device *phydev, u8 index,
+				bool value)
+{
+	int reg, val;
+	u16 mask;
+
+	val = ytphy_read_ext(phydev, YTPHY_LED_GENERAL_CFG_REG);
+	if (val < 0)
+		return val;
+
+	mask = YTPHY_LED_FORCE_EN(index) | YTPHY_LED_FORCE_MODE(index);
+	/* 0: force OFF, 1: force ON, same as the value */
+	reg = (val & ~mask) | (value << (index * 3));
+	if (value)
+		reg |= YTPHY_LED_FORCE_EN(index);
+
+	if (reg == val)
+		return 0;
+
+	return ytphy_write_ext(phydev, YTPHY_LED_GENERAL_CFG_REG, reg);
+}
+
+static int yt8521_led_brightness_set(struct phy_device *phydev, u8 index,
+				     enum led_brightness value)
+{
+	int ret;
+
+	if (index >= YT8521_MAX_LEDS)
+		return -EINVAL;
+
+	/* clear HW LED setup */
+	ret = ytphy_write_ext(phydev, YT8521_LED0_CFG_REG + index, 0);
+	if (ret < 0)
+		return ret;
+
+	return yt8521_hw_led_on_set(phydev, index, (value != LED_OFF));
+}
+
 static const unsigned long supported_trgs = (BIT(TRIGGER_NETDEV_FULL_DUPLEX) |
 					     BIT(TRIGGER_NETDEV_HALF_DUPLEX) |
 					     BIT(TRIGGER_NETDEV_LINK)        |
@@ -1801,10 +1843,15 @@ static int yt8521_led_hw_control_set(struct phy_device *phydev, u8 index,
 				     unsigned long rules)
 {
 	u16 val = 0;
+	int ret;
 
 	if (index >= YT8521_MAX_LEDS)
 		return -EINVAL;
 
+	ret = yt8521_hw_led_on_set(phydev, index, false);
+	if (ret < 0)
+		return ret;
+
 	if (test_bit(TRIGGER_NETDEV_LINK, &rules)) {
 		val |= YT8521_LED_10_ON_EN;
 		val |= YT8521_LED_100_ON_EN;
@@ -3266,6 +3313,7 @@ static struct phy_driver motorcomm_phy_drvs[] = {
 		.soft_reset	= yt8521_soft_reset,
 		.suspend	= yt8521_suspend,
 		.resume		= yt8521_resume,
+		.led_brightness_set = yt8521_led_brightness_set,
 		.led_hw_is_supported = yt8521_led_hw_is_supported,
 		.led_hw_control_set = yt8521_led_hw_control_set,
 		.led_hw_control_get = yt8521_led_hw_control_get,
@@ -3288,6 +3336,7 @@ static struct phy_driver motorcomm_phy_drvs[] = {
 		.get_wol	= ytphy_get_wol,
 		.set_wol	= yt8531_set_wol,
 		.link_change_notify = yt8531_link_change_notify,
+		.led_brightness_set = yt8521_led_brightness_set,
 		.led_hw_is_supported = yt8521_led_hw_is_supported,
 		.led_hw_control_set = yt8521_led_hw_control_set,
 		.led_hw_control_get = yt8521_led_hw_control_get,
-- 
2.34.1

