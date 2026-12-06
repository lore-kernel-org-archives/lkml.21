Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796588137;
	b=Kp5A74s3lcotV7/H4wVJGgOBGB3Tgqqa+vLP67A8gzb6vIYU4jQt0a5qBMQfb9clrSDV
	 Z0irF018PW+/VFq6fJBE5761iW0L2kaMR0jZQNuqF04SuWOKt9dB7BkMj07M+jsLILWPb
	 qbPuewbAXB4T6JB7RsQJ1RffEA42YTgzsmMyCRLkIliwBi9we53obfRrESj6wDpWoemci
	 gZQzR06JI6lKNNzvuzpr1sQwQDB9rzmdfqspCiqwbwYB8rIqhEzxwpyHW8i17jQ5pIxQ1
	 8TbXVe2b2q18fXxRaJBd6vlmUblH/TkK0iKqTZI2pv/SbQI2rS0RgA2BfTU1/ef9pMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588137;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rPs6t4XQ7ej2IEfTyx7fj9DmxqRm/g+0dowyT5ysus8=;
	b=nzXUg2yyCjBv/mhcWS+ndYPKxzGVtvjdpubFqw6ibaKUMDo2h8z/R4PauaJn0c1DhTKI
	 F9yZ5W87erlqwb6kI4vVv8pRvC7LXvuXSNY3awGluiieOkJ6YRunZ30+YuZy5LTaIPxEo
	 pT89RRu5HaQafBq9wJdgmXtGLo55g/qnybUouXYspNgAmL9vOEFTECpkXU31C095wJ3RZ
	 mop+dyT2npYB3lIOa2cN9EDIYJjwU5dO1GN1D+MIEXFmV1isQiCNbfnVTiSgLuD9i9Ls+
	 bBawclCLQt1VKG3ne+JpgJusAbuPYjNDxyOn90ILpBOwuann76ZFXP15XgIOHuMAVyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="d6JHsrN/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 739E3606A333;
	Sun,  6 Dec 2026 20:15:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d6JHsrN/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796588137;
	b=DegLTC0P21rpm52UrspOlrqgevDIUSt70fHOY+yk5godMEw+cXqSI8jT3noLXTSsMBvn
	 CjirXzmdKpUbtLRX3hzDfyHxdwmGFt8xUFeVzQ9Z1nbvRjZLq/84NlqjzVRpMCJY4V7YS
	 uvODU9t8En4DoqXhuB+YK4jZy4Bvfs1dAVnwvM4l/mBfhAOd6Q/774IZzJVuYIZ7cixWu
	 MFEmW/6GWoBDjp+7VU5SZftH72aU+UC95ZZShz3zfO6LQqeOSYrOWSyz70ujwVk+jVxRn
	 l3cWdfMraN9ITYHSgumpSdq+j9apenQXK+21wKFe1rERSyKFSF3Ognx3hbFN49h179Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796588137;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rPs6t4XQ7ej2IEfTyx7fj9DmxqRm/g+0dowyT5ysus8=;
	b=fVocANPTj28NVZAtlBlnVVw/TgWjk253b+SPA3acas3CujxYUKERU8YCt+L1FGnrbbAW
	 cTCABBt1KygmBEPUtN7HBrtARnwBaTJyT35tiiHRJb9h85mYwnAL5hy17O7fNi6mnIVym
	 R000qUS0U2Hu6/1GB9+q7xOYE1gyE3Vm6hXmqzMe0VNT5wAe5r2jf5zNbVnbhXhhU+VLo
	 /O/Fh0aigeB1qOrjwfbOgOLVru5L9Jg/9lxsJtw4UohMuF5gXkyaOGEoFDk4GGwIB2RJG
	 7uyLs+P3F7lXUbB0EFutyADNDUcFZJDBd81ZK0gRldH27lGHgJcwEeh78YApi9m50OQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 97B7A1F00A12;
	Sun,  6 Dec 2026 20:15:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796588137;
	bh=rPs6t4XQ7ej2IEfTyx7fj9DmxqRm/g+0dowyT5ysus8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=d6JHsrN/Vj8paRp3M0Bn5KA20JKSaNSQlzneFnCESCoR0IUmIsVvAU9lWlT/teDFE
	 E54OVe4vPtGidFEcqam9DvAcFXCcGxvtLSurlRnZZSmchq030SdvvWL7nEYdh4rObw
	 Fm+rfgM12h0FiUnxhHJpPcL8rz9YkwQarmEVceBpQmKZr0Vw4kgOAJhf4RAh72JC0S
	 eXLwXfz2Y2Pg1+XvGXfJ8ezq6+OmfvfamnlMuon7FoO7eG7uj7vX3b8xU5ctLTkLl+
	 5B7VoK2q4Kr/jOmQ+qra6TEzkLqQLzKlR7kGm0Do0VDZsEvYscHd6l7Yo4TpWmYDUN
	 5/3R4eWJkASDw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 24EDA5090C;
	Sun,  6 Dec 2026 20:15:36 +0000 (UTC)
From: John-Michael Mulesa via B4 Relay <devnull+jmulesa.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 15:14:53 -0500
Subject: [PATCH net-next v2 2/2] net: phy: realtek: add support for the
 RTL8251B 5Gbps PHY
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
Message-Id: <20261206-rtl8251b-v2-2-754bb4264ad0@gmail.com>
References: <20261206-rtl8251b-v2-0-754bb4264ad0@gmail.com>
In-Reply-To: <20261206-rtl8251b-v2-0-754bb4264ad0@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Daniel Golle <daniel@makrotopia.org>, 
 Markus Stockhausen <markus.stockhausen@gmx.de>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, John-Michael Mulesa <jmulesa@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796588135; l=3457;
 i=jmulesa@gmail.com; s=20261206; h=from:subject:message-id;
 bh=4cOZns5y+QBAurM2/H/kgulGX4MrSQixMVGXOiatVa0=;
 b=br7hqS3qhSrtbYXJLk5LtWkxcARltbwGDeDX6Ix76/C2g4D0ly4W5sLosqQaMMuVuk1Kq8q/I
 gOfBH0k1Kt/AC4goiiNAHpVmp39pHQj3QEqRwmWibMrmAj0x3Z6yi1K
X-Developer-Key: i=jmulesa@gmail.com; a=ed25519;
 pk=hDIT5BRaH6tSc8yLh0uxKDfmJnrTP69RaxfO3tW+YME=
X-Endpoint-Received: by B4 Relay for jmulesa@gmail.com/20261206 with
 auth_id=1769
X-Original-From: John-Michael Mulesa <jmulesa@gmail.com>
Reply-To: jmulesa@gmail.com
Content-Transfer-Encoding: 7bit

From: John-Michael Mulesa <jmulesa@gmail.com>

The mass production RTL8251B reports the PHY ID 0x001cc86a, unlike the
RTL8251BE engineering sample (0x001cc862) the driver already supports.

On the Sirivision SR-S5G3008, an RTL9303 switch with eight RTL8251B,
the switch's MDIO buses run Clause 45 only and Clause 22 accesses fail.
Without a matching driver the PHYs bind to the generic Clause 45 driver.
As devices-in-package bit 0 is set, phylib then falls back to Clause 22
autonegotiation, which fails and leaves the PHY in the error state.

Add a Clause 45 driver built from the helpers the RTL8224 driver already
uses: standard MMD 7 advertisement and link status, with the 1000BASE-T
registers and the resolved speed read through the vendor register
mirror in MMD 31. Clear devices-in-package bit 0 in probe, because
phy_restart_aneg() also falls back to Clause 22 when it is set, which
breaks "ethtool -r" and EEE changes.

The driver doesn't configure the host SerDes. On this board it comes up
in USXGMII mode, which doesn't change with the link speed.

Tested on the SR-S5G3008 with OpenWrt's 6.18 kernel. All eight PHYs bind
to the driver. On the connected port the link comes up and passes ping
traffic at 5, 2.5 and 1 Gbit/s, and "ethtool -r" and EEE changes work.

The code and this changelog were drafted with the help of an AI coding
assistant (Claude, claude-opus-5-5).

Signed-off-by: John-Michael Mulesa <jmulesa@gmail.com>
---
 drivers/net/phy/realtek/realtek_main.c | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/drivers/net/phy/realtek/realtek_main.c b/drivers/net/phy/realtek/realtek_main.c
index ece327d3c..460184e1e 100644
--- a/drivers/net/phy/realtek/realtek_main.c
+++ b/drivers/net/phy/realtek/realtek_main.c
@@ -265,6 +265,7 @@
 #define RTL_8221B_VB_CG				0x001cc849
 #define RTL_8221B_VM_CG				0x001cc84a
 #define RTL_8251BE				0x001cc862
+#define RTL_8251B				0x001cc86a
 #define RTL_8261C				0x001cc890
 #define RTL_8261C_CG				0x001cc898
 #define RTL_8261CE_CG				0x001cc899
@@ -2924,6 +2925,23 @@ static int rtl8251be_c45_match_phy_device(struct phy_device *phydev,
 	return rtlgen_is_c45_match(phydev, RTL_8251BE, true);
 }
 
+static int rtl8251b_c45_match_phy_device(struct phy_device *phydev,
+					 const struct phy_driver *phydrv)
+{
+	return rtlgen_is_c45_match(phydev, RTL_8251B, true);
+}
+
+static int rtl8251b_c45_probe(struct phy_device *phydev)
+{
+	/* The PHY reports Clause 22 registers in devices-in-package, but the
+	 * MDIO bus may only support Clause 45. Clear the bit so that phylib
+	 * restarts autonegotiation through MMD 7.
+	 */
+	phydev->c45_ids.devices_in_package &= ~MDIO_DEVS_C22PRESENT;
+
+	return 0;
+}
+
 static int rtlgen_resume(struct phy_device *phydev)
 {
 	int ret = genphy_resume(phydev);
@@ -3409,6 +3427,15 @@ static struct phy_driver realtek_drvs[] = {
 		.resume		= rtlgen_resume,
 		.read_page	= rtl821x_read_page,
 		.write_page	= rtl821x_write_page,
+	}, {
+		.match_phy_device = rtl8251b_c45_match_phy_device,
+		.name		= "RTL8251B 5Gbps PHY",
+		.probe		= rtl8251b_c45_probe,
+		.get_features	= rtl822x_c45_get_features,
+		.config_aneg	= rtl822x_c45_config_aneg,
+		.read_status	= rtl822x_c45_read_status,
+		.suspend	= genphy_c45_pma_suspend,
+		.resume		= rtlgen_c45_resume,
 	}, {
 		.match_phy_device = rtl_internal_nbaset_match_phy_device,
 		.name		= "Realtek Internal NBASE-T PHY",

-- 
2.56.1


