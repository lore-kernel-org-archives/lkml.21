Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382459;
	b=vU2aN4cNIJzQ5BO9s/7f0wE1lgGUJrXrLtB83947nt1l+1SdBthg+VkUFOvVo8Zp/gFo
	 J9N4iX0/Troi76aJH6czWlLJQBVDTUZsp9FDcmjVsF1eyl5hDtYNwP9USoF+eR/wEjI9Z
	 p0Xw6TphB22FyjWixLpxUFeo9OBbc6bu5YAcMZ6WSstKNVZKr+Bv6gU1AxphVv4/jOHDU
	 oDiIsjngzWFoxmTKoUiDY2iMNQ+uoGWFW4W1QRbXpNqo5NiCsf3Vd6qfTsIxcFqRO8DAe
	 j/UXHr9oEBLaXo2v8uiQ3bDv6dtgS9qSoliXYWamtKNtjP4nNbpUDngq/3xLApsQ0uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382459;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=9ay772sD9IaexDkxaEL7kut+HSXbut9md5ttDEXyuKE=;
	b=AlxR/MbhOu/s/4EEHIwyZ7330a6D5AywbRWT2dsxWBrD9LX/1DEHEBojhV8q/KOsQkHL
	 n0oFFCXWJgR8DCD5wImjwnZrRDdChsHdw/k3YRxI7GoW6e0dxoV9SAnA5q3Knkv8AF0MH
	 TFCvVvqH/hti2+MQtJos0/AYXJkjI+XS46QFhP3+/aKr7fFYCYn1CNdThImfjacrRvDHj
	 kwowcHvnwyG0FGRWpd1ipfPNXI44J7C5jUOf5lejnbb5APM7Bo2LTzKuahV/uX6CudH3I
	 MsLuxsLdmQ8h9l0Susm7A/GA7HnfUq75kAU9BHa2+L+nPxLKiPUgcARq7HlzNUeNw0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vMiYb70D;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A41A606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:07:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A41A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vMiYb70D
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 0ED6D1A1947;
	Fri,  4 Dec 2026 11:07:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D4564603C4;
	Fri,  4 Dec 2026 11:07:37 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1D9DB11EA191D;
	Fri, 04 Dec 2026 12:07:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796382454; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=9ay772sD9IaexDkxaEL7kut+HSXbut9md5ttDEXyuKE=;
	b=vMiYb70DGXvFt+6Be5YZP5cEWUjD0OuwA3av7J47wrKTdclzhwlBy/TDM0XDCluaKz52q6
	VhTvhEPn2e4yG95vWVMGNzbluNKqWW1avhDB885TD3vdYoRAHzku0dmkHFbV6heAekLXou
	1qo+k6za2h6xs0wWMJNRqAFNZefC9DQ2RwGMkOmqRzdYXV2MXsOAIot7BiuvgZjts7UzNf
	D/F0KYCdMzAsNVbq5nt6lH85yO2a92TzL1eaQpN2K6dqMYqV1XZR+tOcIgNTp7NvF7MLtV
	6YYWfTdXa4ZQ0oaSuufJxI3sFerIbwwoPop08QkEdJODbrwat9FxmgIppnlOTw==
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
To: davem@davemloft.net,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Jakub Kicinski <kuba@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Russell King <linux@armlinux.org.uk>,
	=?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Heiner Kallweit <hkallweit1@gmail.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	thomas.petazzoni@bootlin.com,
	devicetree@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Christophe Leroy <christophe.leroy@csgroup.eu>,
	Herve Codina <herve.codina@bootlin.com>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	=?UTF-8?q?K=C3=B6ry=20Maincent?= <kory.maincent@bootlin.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	=?UTF-8?q?Nicol=C3=B2=20Veronese?= <nicveronese@gmail.com>,
	Simon Horman <horms@kernel.org>,
	marcin.s.wojtas@gmail.com,
	Daniel Golle <daniel@makrotopia.org>,
	Dimitri Fedrau <dimitri.fedrau@liebherr.com>,
	Frank Wunderlich <frank.wunderlich@linux.dev>,
	Pietro Ameruoso <p.ameruoso@live.it>,
	Aleksei Sviridkin <f@lex.la>
Subject: [PATCH net-next 07/12] net: phylink: Factor out phylink_clear_phydev()
Date: Fri,  4 Dec 2026 12:06:16 +0100
Message-ID: <20261204110622.1106492-8-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204110622.1106492-1-maxime.chevallier@bootlin.com>
References: <20261204110622.1106492-1-maxime.chevallier@bootlin.com>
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
X-Last-TLS-Session-Version: TLSv1.3

When disconnecting from a PHY, phylink first clears its internal
references to it, then calls phy_disconnect().

For PHYs that sit behind a mux, we'll only need the first part, as the
mux is the one that attaches and detaches the PHYs from the netdev.

Split that out in phylink_clear_phydev(), in preparation for the phy_mux
support. No functional change intended.

Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/phy/phylink.c | 28 ++++++++++++++++++----------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 6f5af388210d..03e255f5ceb1 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -2553,14 +2553,7 @@ int phylink_fwnode_phy_connect(struct phylink *pl,
 }
 EXPORT_SYMBOL_GPL(phylink_fwnode_phy_connect);
 
-/**
- * phylink_disconnect_phy() - disconnect any PHY attached to the phylink
- *   instance.
- * @pl: a pointer to a &struct phylink returned from phylink_create()
- *
- * Disconnect any current PHY from the phylink instance described by @pl.
- */
-void phylink_disconnect_phy(struct phylink *pl)
+static struct phy_device *phylink_clear_phydev(struct phylink *pl)
 {
 	struct phy_device *phy;
 
@@ -2579,10 +2572,25 @@ void phylink_disconnect_phy(struct phylink *pl)
 	}
 	mutex_unlock(&pl->phydev_mutex);
 
-	if (phy) {
+	if (phy)
 		flush_work(&pl->resolve);
+
+	return phy;
+}
+
+/**
+ * phylink_disconnect_phy() - disconnect any PHY attached to the phylink
+ *   instance.
+ * @pl: a pointer to a &struct phylink returned from phylink_create()
+ *
+ * Disconnect any current PHY from the phylink instance described by @pl.
+ */
+void phylink_disconnect_phy(struct phylink *pl)
+{
+	struct phy_device *phy = phylink_clear_phydev(pl);
+
+	if (phy)
 		phy_disconnect(phy);
-	}
 }
 EXPORT_SYMBOL_GPL(phylink_disconnect_phy);
 
-- 
2.56.1

