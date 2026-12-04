Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.21.23.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408965;
	b=Dj6IDXjx6fw367s1CBSGiw9UCNRPEMIWz28u+X5O+VRdHY+rKbSSZ+IByhu/gG8SazxL
	 f5HlHOcIPPW9W0OQZqjEntkC4csZL3UqRuTSpDC91ZdiLwMjP0E1hwNNfJHrfzpwu4Xm8
	 jkQhUiSUSGaoabM+4eBQRpN1UG2/EIMSFsTVoaC/Z4+0S1Rf3zBHADLyKeHtNsKHcASo0
	 Yx1NJ1e9kodjKwXCb2Gc8+W63YprNbRZSvdzhU8thS+Jctuj3YBf26rwdjBHH5muvkwkl
	 G4RG6teSMZ9jprCqjnz1751z/Pi4at2/SoAXUJcp63W8nRHmLAyCm7z2K6d1xjbvf1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408965;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:From:
	 To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Dr1ObVqZfeeD5LypLVXrgGWtWVdf5vEniRS7JoO/+dY=;
	b=qQOyzP30jHn+HxA1WbGe7DdK9kskk/c32ch7/hPSCV5/fp7viOeJ7RWehqJ9gp0IN31j
	 YDngkzE/MEvGr79SIyZXAoLOLHTFCP+9DOQcrFmYbkTGe90eRiooOiUGebHTN2UPEsaAc
	 2s26Cuxr0BJMWShRTwEONOKGgth31W+FK3eM17QDCSD61MRLPqrMLCSxgh+CeKaV+f8iY
	 thc4lMCMAkQeuxMduLjpWASkErjwcmtfUjqfxaan+iA2kn+1juG/kmnHq/S1c6b2Rp+Dj
	 XIZ+klA6RClG+fdSvo7FQux47iDl14zwopDJmgvfBQMJiSepHCl+zj2NmwwvtriCfgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=disroot.org;
	spf=pass smtp.mailfrom=disroot.org;
	dkim=pass header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=eUFkD1W7;
	arc=none smtp.remote-ip=178.21.23.139
Received: from layka.disroot.org (layka.disroot.org [178.21.23.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 251B5606A338;
	Fri,  4 Dec 2026 18:29:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 251B5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=disroot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=disroot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=eUFkD1W7
Received: from mail01.layka.lan (localhost [127.0.0.1])
	by disroot.org (Postfix) with ESMTP id DCF2382FC1;
	Fri, 04 Dec 2026 19:29:23 +0100 (CET)
X-Virus-Scanned: SPAM Filter at disroot.org
Received: from layka.disroot.org ([127.0.0.1])
 by localhost (disroot.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KQYaJqRjDwqi; Fri,  4 Dec 2026 19:29:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=disroot.org; s=mail;
	t=1796408963; bh=PCZJpCL2Rkkq7mOMlZbvCws0PQTOA+AqG6xsGjA48eI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eUFkD1W7JSr5cHUBU0O2letDLhFJy2BQbzWmnNJUu8cjmZjqoRiJEzpobFuCodMX3
	 FGA2ntVLBOsK3VCr3nana6wrpAUcDGZi9JnlpGKaRmgTmw3noe1XdrF38pB8JH0vnY
	 0M9pPfBEaqbI11WHe3AdQKPJ44JPHhmPzk03LIY+MphgJQOAoecib1cUygNrKCM6oc
	 EgriK9iXlVJudFaK+pW7AyCa2UN4F0PuAA4AmzFQDPxTVIWhS9SSmPZ3YeEskN/baO
	 UVG20uiggEkv6x5Q+Nh+hI/jgLtO3j90cwlrTQZ4CqjTBxfYsxHUq7Cf2eIt9dYY4O
	 0XfY7OFevYH9w==
From: Rustam Adilov <adilov@disroot.org>
To: Linus Walleij <linusw@kernel.org>,
	Luiz Angelo Daros de Luca <luizluca@gmail.com>,
	=?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Rustam Adilov <adilov@disroot.org>
Subject: [RFC PATCH net-next 6/6] net: phy: realtek: add support for RTL9607C internal PHYs
Date: Fri,  4 Dec 2026 23:25:20 +0500
Message-ID: <20261204182553.33952-7-adilov@disroot.org>
In-Reply-To: <20261204182553.33952-1-adilov@disroot.org>
References: <20261204182553.33952-1-adilov@disroot.org>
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

The phy id is 0x001ccac0 for RTL9607C-VA and 0x001cc981 for RTL9607C-VB.

It has the same interrupt handling as on RTL8366RB and a very similar
cable test procedure as RTL8224 PHY.

Just like with RTL8365MB-VC PHYs, RTL9607C's internal PHYs have no MMD
registers and stuff like EEE live in the switch's OCP address instead
and the C22 indirect-MMD is not implemented by this hardware.

But unlike in rtl8365mb phy driver, point the read_mmd/.write_mmd to
rtlgen_read_mmd and rtlgen_write_mmd as it handles the OCP address
conversion using the MDIO_MMD_VEND2 which the mdio bus will happily
take.

Signed-off-by: Rustam Adilov <adilov@disroot.org>
---
 drivers/net/phy/realtek/realtek_main.c | 133 +++++++++++++++++++++++++
 1 file changed, 133 insertions(+)

diff --git a/drivers/net/phy/realtek/realtek_main.c b/drivers/net/phy/realtek/realtek_main.c
index 80efaaddc986..5b01fb1af3fd 100644
--- a/drivers/net/phy/realtek/realtek_main.c
+++ b/drivers/net/phy/realtek/realtek_main.c
@@ -232,6 +232,10 @@
 #define RTL9000A_GINMR				0x14
 #define RTL9000A_GINMR_LINK_STATUS		BIT(4)
 
+#define RTL9607C_SRAM_RTCT_FAULT(pair)		(0x802b + (pair) * 4)
+#define RTL9607C_SRAM_RTCT_FAULT_MISMATCH	(BIT(1) | BIT(2))
+#define RTL9607C_SRAM_RTCT_LEN(pair)		(0x802d + (pair) * 4)
+
 #define RTL_PHYSR				MII_RESV2
 #define RTL_PHYSR_DUPLEX			BIT(3)
 #define RTL_PHYSR_SPEEDL			GENMASK(5, 4)
@@ -3175,6 +3179,109 @@ static int rtl8365mb_read_status(struct phy_device *phydev)
 	return genphy_read_status(phydev);
 }
 
+static int rtl9607c_pair_len_get(struct phy_device *phydev, u32 pair)
+{
+	int ret;
+
+	ret = rtl8224_sram_read(phydev, RTL9607C_SRAM_RTCT_LEN(pair));
+	if (ret < 0)
+		return ret;
+
+	return ret * 5 / 4;
+}
+
+static int rtl9607c_cable_test_result_trans(u32 result)
+{
+	if (!(result & RTL8224_SRAM_RTCT_FAULT_DONE))
+		return -EBUSY;
+
+	if (result & RTL8224_SRAM_RTCT_FAULT_OK)
+		return ETHTOOL_A_CABLE_RESULT_CODE_OK;
+
+	if (result & RTL8224_SRAM_RTCT_FAULT_OPEN)
+		return ETHTOOL_A_CABLE_RESULT_CODE_OPEN;
+
+	if (result & RTL8224_SRAM_RTCT_FAULT_SAME_SHORT)
+		return ETHTOOL_A_CABLE_RESULT_CODE_SAME_SHORT;
+
+	if (result & RTL8224_SRAM_RTCT_FAULT_BUSY)
+		return ETHTOOL_A_CABLE_RESULT_CODE_UNSPEC;
+
+	if (result & RTL9607C_SRAM_RTCT_FAULT_MISMATCH)
+		return ETHTOOL_A_CABLE_RESULT_CODE_IMPEDANCE_MISMATCH;
+
+	return ETHTOOL_A_CABLE_RESULT_CODE_UNSPEC;
+}
+
+static int rtl9607c_cable_test_report_pair(struct phy_device *phydev, unsigned int pair)
+{
+	int fault_rslt;
+	int ret;
+
+	ret = rtl8224_sram_read(phydev, RTL9607C_SRAM_RTCT_FAULT(pair));
+	if (ret < 0)
+		return ret;
+
+	fault_rslt = rtl9607c_cable_test_result_trans(ret);
+	if (fault_rslt < 0)
+		return fault_rslt;
+
+	ret = ethnl_cable_test_result(phydev, pair, fault_rslt);
+	if (ret < 0)
+		return ret;
+
+	switch (fault_rslt) {
+	case ETHTOOL_A_CABLE_RESULT_CODE_OPEN:
+	case ETHTOOL_A_CABLE_RESULT_CODE_SAME_SHORT:
+	case ETHTOOL_A_CABLE_RESULT_CODE_IMPEDANCE_MISMATCH:
+		ret = rtl9607c_pair_len_get(phydev, pair);
+		if (ret < 0)
+			return ret;
+
+		return ethnl_cable_test_fault_length(phydev, pair, ret);
+	default:
+		return  0;
+	}
+}
+
+static int rtl9607c_cable_test_report(struct phy_device *phydev, bool *finished)
+{
+	unsigned int pair;
+	int ret;
+
+	for (pair = ETHTOOL_A_CABLE_PAIR_A; pair <= ETHTOOL_A_CABLE_PAIR_D; pair++) {
+		ret = rtl9607c_cable_test_report_pair(phydev, pair);
+		if (ret == -EBUSY) {
+			*finished = false;
+			return 0;
+		}
+
+		if (ret < 0)
+			return ret;
+	}
+
+	return 0;
+}
+
+static int rtl9607c_cable_test_get_status(struct phy_device *phydev, bool *finished)
+{
+	int ret;
+
+	*finished = false;
+
+	ret = phy_read_mmd(phydev, MDIO_MMD_VEND2,
+			   RTL822X_VND2_C22_REG(RTL8224_MII_RTCT));
+	if (ret < 0)
+		return ret;
+
+	if (!(ret & RTL8224_MII_RTCT_DONE))
+		return 0;
+
+	*finished = true;
+
+	return rtl9607c_cable_test_report(phydev, finished);
+}
+
 static struct phy_driver realtek_drvs[] = {
 	{
 		PHY_ID_MATCH_EXACT(0x00008201),
@@ -3521,6 +3628,32 @@ static struct phy_driver realtek_drvs[] = {
 		.soft_reset		= genphy_c45_pma_soft_reset,
 		.suspend		= genphy_c45_pma_suspend,
 		.resume			= genphy_c45_pma_resume,
+	}, {
+		PHY_ID_MATCH_EXACT(0x001ccac0),
+		.name		= "RTL9607C-VA Gigabit Ethernet",
+		.flags = PHY_POLL_CABLE_TEST,
+		/* Interrupt handling analogous to RTL8366RB */
+		.config_intr	= genphy_no_config_intr,
+		.handle_interrupt = genphy_handle_interrupt_no_ack,
+		.suspend	= genphy_suspend,
+		.resume		= genphy_resume,
+		.read_mmd	= rtlgen_read_mmd,
+		.write_mmd	= rtlgen_write_mmd,
+		.cable_test_start = rtl8224_cable_test_start,
+		.cable_test_get_status = rtl9607c_cable_test_get_status,
+	}, {
+		PHY_ID_MATCH_EXACT(0x001cc981),
+		.name		= "RTL9607C-VB Gigabit Ethernet",
+		.flags = PHY_POLL_CABLE_TEST,
+		/* Interrupt handling analogous to RTL8366RB */
+		.config_intr	= genphy_no_config_intr,
+		.handle_interrupt = genphy_handle_interrupt_no_ack,
+		.suspend	= genphy_suspend,
+		.resume		= genphy_resume,
+		.read_mmd	= rtlgen_read_mmd,
+		.write_mmd	= rtlgen_write_mmd,
+		.cable_test_start = rtl8224_cable_test_start,
+		.cable_test_get_status = rtl9607c_cable_test_get_status,
 	},
 };
 
-- 
2.56.1

