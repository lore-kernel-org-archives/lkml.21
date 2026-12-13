Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.21.23.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184148;
	b=Bo6TJ6ZwHejv/9IN2Hd7LeexuSmM4TmqyarwUF8/gmfb8yJRnfqeRB/6OhaNaEOJVcbF
	 wn9+Qqv55yQu0urJ/2GHc2yBesvS3HxY1GcKHkXdCrRMqOvzff06Zo09EUtqa9YBsAXn8
	 JQNtrUt1sOb/X0Roc84rqdJxU7BLgSSXhTlfrgyx7sid7pGCguIcwDn17rZ+9GYbSD/W4
	 61qaPsLJ3avUt47pF7U26bseLESNhXDjka4ACK1t9X5wCzFd53kTMOexRJwKo2+Hm67dy
	 8MRnddtHfTwuLZDma7p7CWUTHObXKv0DlsbrTTMUbtZLQSAsJlJQtcakIRZ5cX739zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184148;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:From:
	 To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kXMqLNxA1bgYIn7CXptTKNe3tH3X9H/xhNh8ghhD8HA=;
	b=zPtbCTe+XSVJQrriYlhVD7vYRqgOOA1wiH4yZvScO1mamWLerzwtrNxLIZOejx23yKvT
	 fle8L/KTHa49fQluN9drt9iVdSozZRov/z2qyc+52jgK4N5aufEJDn7yrjFBjDzyMhl2y
	 Vrqr5wO+WB9fhMJRmvJQQTROVB9EvYfv1jomhy6mFWneiYHnYywDXhkSjuoDZCF6do6Dk
	 3Hz/HR17oPRUpGWz8/biQBJy42egkhsS5fAOdpcLEB5uhMMC0DqwP9wJuX0Egwu5m7yFN
	 lFntECO83J0L9E1jOhJxOnNoZJwGhLZ4tV3NzVoUE6hogqiQpHTRssBZahlUkY1qB7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=disroot.org;
	spf=pass smtp.mailfrom=disroot.org;
	dkim=pass header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=lNWNYAfl;
	arc=none smtp.remote-ip=178.21.23.139
Received: from layka.disroot.org (layka.disroot.org [178.21.23.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B35BC606A330;
	Sun, 13 Dec 2026 17:49:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B35BC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=disroot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=disroot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=lNWNYAfl
Received: from mail01.layka.lan (localhost [127.0.0.1])
	by disroot.org (Postfix) with ESMTP id 534F382A47;
	Sun, 13 Dec 2026 18:49:06 +0100 (CET)
X-Virus-Scanned: SPAM Filter at disroot.org
Received: from layka.disroot.org ([127.0.0.1])
 by localhost (disroot.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OY1mdQYXK20P; Sun, 13 Dec 2026 18:49:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=disroot.org; s=mail;
	t=1797184145; bh=tC5DvljFWD9IUcbz8S8tOBAmfZcYhuTzElOSE8gRHm4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lNWNYAflnPh4WEy+oX62IXW47GrzeDabLqs0eZcdzl5q+zxBvTND/dZ4SE4xC74VC
	 Ypwi26a14kug91pNEdsi219KviCWMVjLgBv+OI6C1PtHcRupAN/pWPeehgKmUIU6tW
	 p+Ji6MWnLJkk5cbVQ1TDjX6LCzH3aaqXfKhj/TFJKH2lVOgOcDeKaSwfxFDDP9XJGw
	 13WFrk9wwgFmcV7+ky8jypBovbJjl8KRyOz9+Uk8Vgt+k/cyFGPgLLrnK1gfTdNm1c
	 ITyxXTVtWDQjMDQuGGC0RiTXvdG+X0PIK0RDySaxuLUjxHVoWB1PqN8SBMtACZPlwI
	 GrFBd1lQf+VjA==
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
Subject: [RFC PATCH v2 net-next 5/6] net: phy: realtek: use mdio.addr instead of 0 in rtlgen_read/write_vend2
Date: Sun, 13 Dec 2026 22:47:16 +0500
Message-ID: <20261213174812.54542-6-adilov@disroot.org>
In-Reply-To: <20261213174812.54542-1-adilov@disroot.org>
References: <20261213174812.54542-1-adilov@disroot.org>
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
index 460184e1e6d5..124da01b5ec7 100644
--- a/drivers/net/phy/realtek/realtek_main.c
+++ b/drivers/net/phy/realtek/realtek_main.c
@@ -1758,13 +1758,14 @@ static int rtlgen_read_status(struct phy_device *phydev)
 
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

