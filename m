Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.71.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796443275;
	b=ZUj5qs9dwuIS1oyYPnSjSBeRPQbkfjv3VUJXmfZWmianuydKIDNH8/gfnkHEPS36aMeP
	 fFlJWCBRNZa2Iw0LTsQ0V4REjy6+dHvK6qixbr+0BVDdCUGFywUkfKSOXnivZN9XISouH
	 fYmyEErFujQzlIJQnmjimWQrMhPe4rFEGdjacAOEK/Jwtt7NYssY26ffb4WRt5eLhXVpQ
	 0p99xe1aJy8lt4cGZjmB4Rv+Z16Z3htRoO04lJquKgb86n6ekS8RO2H+YJFWzkKgvS25o
	 BTlfFodOwrBb6aQXnl3O6MkMzyPSRc7btv4hxclIg9Kq4TmCSpLj1ulixxcXymxt8uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796443275;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Report-Abuse:Feedback-ID:X-smtpcorp-track;
	bh=b+ZH53UDBohQD6mkIJNy7FFRiebuEG25N+jG/kxWIxA=;
	b=Azn6eWxggegD3yBNA21IZ5gTx/2yRwbZ+lCKAIaubFfEQWNLaMmz6AVHl+JLmUuAhas1
	 BSTsG5S7B6mYqi4cHqWzEOMhI4IZq5R8bF/zeCem1OSS/WDDy8QxMC2fPwPIuAYcWSBXv
	 21/KkWxHVvEuBVZcDhc7CX838Q9n9SYV7JAYHI9yLbndNC9J/irqzo12S+CDERC5gqDZl
	 9MEGex24KmBdz3Xu252iV5SciyiLMQDZkE0nMiI7L7ZyUo9dg7hqC5xTBDsS4zpXwgZ5C
	 uoukkskywBkZdHAESrwVf/PdyMYTFAPOCkHWK21ojF3hTsR3QfNaEYa9ya9KneGTz7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dilluti0n.com;
	spf=pass smtp.mailfrom=em840244.dilluti0n.com;
	dkim=pass header.d=dilluti0n.com header.i=@dilluti0n.com header.a=rsa-sha256 header.s=s840244 header.b=iCFdi075;
	arc=none smtp.remote-ip=170.10.71.231
Received: from a5i231.smtp2go.com (a5i231.smtp2go.com [170.10.71.231])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5150606A33C
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 04:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5150606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dilluti0n.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em840244.dilluti0n.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dilluti0n.com header.i=@dilluti0n.com header.a=rsa-sha256 header.s=s840244 header.b=iCFdi075
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dilluti0n.com;
 i=@dilluti0n.com; q=dns/txt; s=s840244; t=1796443269; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=b+ZH53UDBohQD6mkIJNy7FFRiebuEG25N+jG/kxWIxA=;
 b=iCFdi075Fpo4gFGqkf0+iYwE+ZeWwO+sQ7mbjaRUlrGcpe0uTHoTIK/uxkTNZ/tmM0Crw
 M4ZbYY7huQXbaoRIU2gyqJQ7TZcpNF32h2c8fWz/bbn+QIy8W1MKMnXVi4CwBSh+T5UqcB2
 FMPOeDtnUN/Ss1/R4B4Jd+cLB7y+u/CLHlV/zd4nev60gP+7GD8RX4Kuzm73FEinR++A2Zf
 zurZzGtvSiG0m1u5w2POwARlEPZEZo8gjYRn0GI+BXQLxREFawwFnFOJot59GwsjLfscSk5
 WaS+GgW73PI9UIx8CVUbUTDsgVm3d7VyGwRmCaKbGSMckFQ3jawLH/s0miLw==
Received: from [10.40.244.132] (helo=dilluti0n.com)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.1)
	(envelope-from <hskim@dilluti0n.com>)
	id 1xZgxL-AIkwcC8mars-59DJ;
	Sat, 05 Dec 2026 04:01:03 +0000
Received: from localhost (<unknown> [10.42.0.2])
	by dilluti0n.com (OpenSMTPD) with ESMTP id fb293030;
	Sat, 5 Dec 2026 04:00:49 +0000 (UTC)
From: Hee-Suk Kim <hskim@dilluti0n.com>
Date: Sat, 05 Dec 2026 13:00:38 +0900
Subject: [PATCH net-next v2 3/4] net: phy: realtek: add Giga Lite support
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-giga-lite-v2-3-5b84410edb9f@dilluti0n.com>
References: <20261205-giga-lite-v2-0-5b84410edb9f@dilluti0n.com>
In-Reply-To: <20261205-giga-lite-v2-0-5b84410edb9f@dilluti0n.com>
To: netdev@vger.kernel.org
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Daniel Golle <daniel@makrotopia.org>, nic_swsd@realtek.com, 
 Andrew Lunn <andrew+netdev@lunn.ch>, linux-kernel@vger.kernel.org, 
 javen <javen_xu@realsil.com.cn>, 
 =?utf-8?q?Bj=C3=B6rn_T=C3=B6pel?= <bjorn@kernel.org>, 
 Hee-Suk Kim <hskim@dilluti0n.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4668; i=hskim@dilluti0n.com;
 h=from:subject:message-id; bh=1PYQcajNv+CbBLu9Mm+LucsNq814swKnIgLb46aiUQ0=;
 b=owGbwMvMwCncbZ4x63W37CbG02pJDNnCPfml+3POTlsU/uWSZpGN5vNl8+2yfHTVXzDMvzKzW
 uLqosMiHRtZGIQ5GSzFFFlu+s/+n67ufW5q9gwnmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 EMjQMWLg4hSAqV5uxthww0JJr29xTVfIuYnbMzzm9R5/5pwud8wtkyHL94zMU4Mti/+19ihaPdc
 2zEtQ6JFdwcTYcP1X1nOd9cuy9/xu/RiQ5S2l7qFUo7s+11e30Y370EP/fYnt0gzs2T6/zVuK/a
 p9zKoA
X-Developer-Key: i=hskim@dilluti0n.com; a=openpgp;
 fpr=3D4686CAC75A49A69E49692099A8DC6DA49AB13C
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 840244m:840244atORciv:840244sYa62LPwhl
X-smtpcorp-track: LKmardHSYXE7.6xnaCpDD_QXy.uHDQzQ5i9IO

Giga Lite is a Realtek proprietary mode which runs at 500 Mbps over two
pairs. Expose it as 500baseT2/Full on the generic FE-GE PHY when the MAC
driver sets RTL_PHY_F_GIGA_LITE, and report SPEED_500 for it.

The PHY enables Giga Lite when page 0xa42, reg 0x14, bit 9 is set, and
negotiates it on its own regardless of the C22 advertisement. With the
bit set, the link came up at Giga Lite even when only 10/100 was
advertised. So set the bit only when autonegotiating with
500baseT2/Full advertised, and clear it otherwise, so that the
advertisement set with ethtool is respected.

500baseT2/Full is advertised by default. It is added in config_init()
rather than get_features(), as dev_flags is not yet set when the PHY is
probed.

Signed-off-by: Hee-Suk Kim <hskim@dilluti0n.com>
---
 MAINTAINERS                            |  1 +
 drivers/net/phy/realtek/realtek_main.c | 52 ++++++++++++++++++++++++++++++++++
 include/linux/realtek_phy.h            | 10 +++++++
 3 files changed, 63 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index bfa5a7248973..07e4c8f80682 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -10066,6 +10066,7 @@ F:	include/linux/phy_fixed.h
 F:	include/linux/phy_link_topology.h
 F:	include/linux/phylib_stubs.h
 F:	include/linux/platform_data/mdio-bcm-unimac.h
+F:	include/linux/realtek_phy.h
 F:	include/net/phy/
 F:	include/trace/events/mdio.h
 F:	include/uapi/linux/mdio.h
diff --git a/drivers/net/phy/realtek/realtek_main.c b/drivers/net/phy/realtek/realtek_main.c
index a39ad18382f2..bf62823252d9 100644
--- a/drivers/net/phy/realtek/realtek_main.c
+++ b/drivers/net/phy/realtek/realtek_main.c
@@ -14,6 +14,7 @@
 #include <linux/of.h>
 #include <linux/phy.h>
 #include <linux/pm_wakeirq.h>
+#include <linux/realtek_phy.h>
 #include <linux/netdevice.h>
 #include <linux/module.h>
 #include <linux/delay.h>
@@ -1708,6 +1709,9 @@ static void rtlgen_decode_physr(struct phy_device *phydev, int val)
 	case 0x0020:
 		phydev->speed = SPEED_1000;
 		break;
+	case 0x0030:	/* Giga Lite */
+		phydev->speed = SPEED_500;
+		break;
 	case 0x0200:
 		phydev->speed = SPEED_10000;
 		break;
@@ -1735,6 +1739,52 @@ static void rtlgen_decode_physr(struct phy_device *phydev, int val)
 	}
 }
 
+/* Giga Lite is a Realtek proprietary mode which runs at 500 Mbps over
+ * two pairs. It is negotiated on its own and does not depend on 1000baseT
+ * being advertised, so it is exposed as the 500baseT2/Full link mode.
+ *
+ * The PHY ID is shared by all PHYs integrated into the RTL8168 family, so
+ * the MAC driver tells us whether the chip supports it. dev_flags is not
+ * known before the MAC driver has attached, hence the link mode is added
+ * here instead of in get_features().
+ */
+static int rtlgen_config_init(struct phy_device *phydev)
+{
+	if (!(phydev->dev_flags & RTL_PHY_F_GIGA_LITE))
+		return 0;
+
+	/* Advertise it by default, but only the first time, so that the
+	 * user setting survives a later phy_init_hw().
+	 */
+	if (!linkmode_test_bit(ETHTOOL_LINK_MODE_500baseT2_Full_BIT,
+			       phydev->supported)) {
+		linkmode_set_bit(ETHTOOL_LINK_MODE_500baseT2_Full_BIT,
+				 phydev->supported);
+		linkmode_set_bit(ETHTOOL_LINK_MODE_500baseT2_Full_BIT,
+				 phydev->advertising);
+	}
+
+	return 0;
+}
+
+static int rtlgen_config_aneg(struct phy_device *phydev)
+{
+	int ret = 0;
+
+	if (phydev->dev_flags & RTL_PHY_F_GIGA_LITE) {
+		bool en = phydev->autoneg == AUTONEG_ENABLE &&
+			  linkmode_test_bit(ETHTOOL_LINK_MODE_500baseT2_Full_BIT,
+					    phydev->advertising);
+
+		ret = phy_modify_paged_changed(phydev, 0xa42, 0x14, BIT(9),
+					       en ? BIT(9) : 0);
+		if (ret < 0)
+			return ret;
+	}
+
+	return __genphy_config_aneg(phydev, ret > 0);
+}
+
 static int rtlgen_read_status(struct phy_device *phydev)
 {
 	int ret, val;
@@ -3286,6 +3336,8 @@ static struct phy_driver realtek_drvs[] = {
 	}, {
 		.name		= "Generic FE-GE Realtek PHY",
 		.match_phy_device = rtlgen_match_phy_device,
+		.config_init	= rtlgen_config_init,
+		.config_aneg	= rtlgen_config_aneg,
 		.read_status	= rtlgen_read_status,
 		.suspend	= genphy_suspend,
 		.resume		= rtlgen_resume,
diff --git a/include/linux/realtek_phy.h b/include/linux/realtek_phy.h
new file mode 100644
index 000000000000..7fcde616c070
--- /dev/null
+++ b/include/linux/realtek_phy.h
@@ -0,0 +1,10 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _REALTEK_PHY_H
+#define _REALTEK_PHY_H
+
+#include <linux/bits.h>
+
+/* phy_device::dev_flags */
+#define RTL_PHY_F_GIGA_LITE	BIT(0)
+
+#endif /* _REALTEK_PHY_H */

-- 
2.56.1

