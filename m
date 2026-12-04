Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.21.23.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408960;
	b=OybWbJv5tej4oZkcQXytMuta3ReXQLCvquRP9r1sPvdPI/Msw9mdJOhs25MQ3roZCc0k
	 K9Qo0vxig/SqUTJ45C4z0KXOOFVHQmCR2ZK4YnDWJjxm1zck7ZKC0rJqu1bzThXbPjjVM
	 BeJkGIKRb1ABwZm37X93YHlLGBdF6DO84XF9AXwVB1vozDE5yI55D27reJldO0lNLlqYk
	 eCW0EytK1d464dHyB1gCug9JPhM/Q0rfenjbrGGZzVVyrAFQICrP9n4+jNt6or5X4+NQn
	 vfKhGji8TNMg14K1UtX2QGQxRKNfyk57xSozjUniLJJ7o7L9rClriwZFeu9+3d5te/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408960;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:From:
	 To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XZJlclmdSMdMNpq6hH4qy06uQEGlCCtIvSAHz0a2nNI=;
	b=2iPjXYs5t0QPktMiERmLOhrcu7EavUFYwxPBJXerQeD9bZn/z5qd3bH04H87kCzxUQi4
	 YOLm9Gmw020P7GpNWZkxLqGCkt8DkH4Mi0KQ3dOJx9ygjzAx6vjE8xZp0uZoB/HsmOh9a
	 mB1Z55TTpB2LjpSX6fIRb8L1WRBUb9Qd6tz2gAYZdmXgNZGtrXD8K+by6+xXdyWQ0rVYd
	 wGc4S3prHVBT4A8cgOGwfkActSxtWPnnBTuEI0SqJKe/LSkkPn0RKbm2jAdYhFm3f/RMA
	 GjmkGGwSdxOzvwm63oiPQ/yjxnZRCsr4qOznlcz3vbpbXEIyCHpMQnd5srUiO194BDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=disroot.org;
	spf=pass smtp.mailfrom=disroot.org;
	dkim=pass header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=edkFMCdI;
	arc=none smtp.remote-ip=178.21.23.139
Received: from layka.disroot.org (layka.disroot.org [178.21.23.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A108606A32F;
	Fri,  4 Dec 2026 18:29:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A108606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=disroot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=disroot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=edkFMCdI
Received: from mail01.layka.lan (localhost [127.0.0.1])
	by disroot.org (Postfix) with ESMTP id 1B4AB82F4B;
	Fri, 04 Dec 2026 19:29:19 +0100 (CET)
X-Virus-Scanned: SPAM Filter at disroot.org
Received: from layka.disroot.org ([127.0.0.1])
 by localhost (disroot.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TVJNNyUiQUVA; Fri,  4 Dec 2026 19:29:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=disroot.org; s=mail;
	t=1796408958; bh=ItZ5G9NjT48rznsJb1v1+e9GGVF4wmLAQ/SU+cbb9o4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=edkFMCdIQ0gCnqoIitnbt1jHlH/Lf/wF6l50lYUnRHDAAEfVQovOa6KpjCqs/WTK/
	 ksBHnog2CdFwvcFXcGzy0/0CwJ32aOCehkXY687CdQiNTQyK4Gc1gWtRwtGrLUUdl9
	 fiKdUx0jb9szRw2JDw2uoOEB6IPcC/ZSwU/JMRyBGclW9OuFGZ3b+zjIzq1ndaovaL
	 SQ6GesrRueRFGQvDxNequaxV3M8HP8xJ8m6oAa4iaND0A+Ul/fUre3rH+Q66104Ty0
	 Eg6bEP6QMyVMzO738RfXUWillHISoSDvXyyuKzLpRFAS2CxPWOsx4n+DBF1b7P4VRG
	 7xfcYQ+bAPrHA==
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
Subject: [RFC PATCH net-next 5/6] net: phy: realtek: use mdio.addr instead of 0 in rtlgen_read/write_vend2
Date: Fri,  4 Dec 2026 23:25:19 +0500
Message-ID: <20261204182553.33952-6-adilov@disroot.org>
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

Use the proper mdio.addr in rtlgen_read_vend2 and rtlgen_write_vend2
when passing addr to c45_read/write instead of hardcoded 0. That allows
mdio bus with multiple phy addresses like RTL9607C's internal mdio bus
to work properly.

Signed-off-by: Rustam Adilov <adilov@disroot.org>
---
 drivers/net/phy/realtek/realtek_main.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/net/phy/realtek/realtek_main.c b/drivers/net/phy/realtek/realtek_main.c
index a39ad18382f2..80efaaddc986 100644
--- a/drivers/net/phy/realtek/realtek_main.c
+++ b/drivers/net/phy/realtek/realtek_main.c
@@ -1757,13 +1757,14 @@ static int rtlgen_read_status(struct phy_device *phydev)
 
 static int rtlgen_read_vend2(struct phy_device *phydev, int regnum)
 {
-	return __mdiobus_c45_read(phydev->mdio.bus, 0, MDIO_MMD_VEND2, regnum);
+	return __mdiobus_c45_read(phydev->mdio.bus, phydev->mdio.addr,
+				  MDIO_MMD_VEND2, regnum);
 }
 
 static int rtlgen_write_vend2(struct phy_device *phydev, int regnum, u16 val)
 {
-	return __mdiobus_c45_write(phydev->mdio.bus, 0, MDIO_MMD_VEND2, regnum,
-				   val);
+	return __mdiobus_c45_write(phydev->mdio.bus, phydev->mdio.addr,
+				   MDIO_MMD_VEND2, regnum, val);
 }
 
 static int rtlgen_read_mmd(struct phy_device *phydev, int devnum, u16 regnum)
-- 
2.56.1

