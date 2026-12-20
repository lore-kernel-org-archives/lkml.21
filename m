Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755914;
	b=3nQk3RMALOAcUAthoLbK1OUwsnXUqN+t1u6ImVPmguUaR9JHeaCAW7696g4WVn6vTBEy
	 PLKH0wXzFjupvDM54vr4BFVWcKzvBFhC9qpFcIy8Lh0FCOTU4/FKwV6cKlmxhUhelqdrk
	 WCpUv7964e7MFQdm2RNvd/ica5UkKEnnHmxyOfIcXomxvGEdE+P/veJaCZ/RKru8R/ggw
	 aUyS0By3qY0T8C2B8euIb35mqupdC86F5ud23aTEK8zA97nmc2KIxCX/7aLafFcUABJwl
	 68KaVdTwctOqV5+wkU+oKofYvaCxpfsk/nZp4J5HRA0PZAAOBfAr0d879eZ9/wf7e3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UlcUSNMKkk490UVcBNDGIP2US+5uIlqPKVbnIPmNqqU=;
	b=Ff00M0I9GgwzwagscVvkZqt+powaNRYieZ7aH5/n0rUxRLZIYI9B8sRT/InMPME3Q+P1
	 9Qai7ZPHDx8bTp+iTN4ioj4gosQCIQ2Xm090+LuQWX6YvVrGWLx9SwrE5XxzOyOKNPYwM
	 X3UTA5lta3S5FbgezROvcEQ2gg9YWSkee1diWiyxq2D4lrHWZPeGiw2FjfWua0ustCF0o
	 v6ERXzhh1zgKold0HhK3WpuNzrr6R6/2R77tblHOAbBa7mjyFHXCJVVhQFLcQCum0Zq4C
	 aDv0NrH2zbV7qm/nIjyc/7EKq2TKojpIZtbqNhvMVRxjYeg+/+RMRYJsP8C2Su8YIvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=pTIGggqN;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 707B8606A33E
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:38:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 707B8606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=pTIGggqN
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f715bcb8fcso2024425ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 00:38:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755914; x=1798360714; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UlcUSNMKkk490UVcBNDGIP2US+5uIlqPKVbnIPmNqqU=;
        b=pTIGggqNbsFplt4gbGGS29oSv+77xap5GiY2oPalQKU7X+RoVifRfDw3+iLPRmy9ML
         6VUyfZjNBN9TFLbMWUNvGGQ3t0ksAIwh/rk9HoYRUOuPV01xk8pExYiov4xTO9xLoRMg
         PUj2ojo1qpxIxfzYofoeAZcOQw6Wd7lnRB9D55sS214ygwVq+0q5iC7rK09gKbbYLCAG
         HJ6AFMLBSHOppqMEpEHx8/ybs3QAALGNY0x6RDU05zoHMFP88Ks1UxbS7xT7XZiyFozK
         4dCZbR1UOQ9GpAf0VNhiSGdtg3LctOOS6zZxAReWw4E3otU/KdY74YQBY4XGDvas9/TV
         fkQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755914; x=1798360714;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UlcUSNMKkk490UVcBNDGIP2US+5uIlqPKVbnIPmNqqU=;
        b=tud1sDA6o4oTXP+ap00aF2+qZKT7ekaIF8tDn3kXWeECp931n7pyUufw5IPI/SL1rZ
         H6qxaboZRdyWax2HA+LQC/2NhlWUQ5YrK3Sh5+/q+H0RgOsrOTQLwQh7CyM4d1OKirrX
         V8Vzp3jOBAcwyRq11Q4YRdBc4jvr1RYS01hDdEDGo7DvdmW6YNHxCoyD+MFGiTaJIwFo
         Ibo4VjkG7OomwapKr329c/dS+4IQFWD8Ssv1zfSqHVLUNn27uMWSjmZEBdxLMmy1acHr
         PZAstfK+0wvif6afUijNDAAAMjFW/Z6uQ2cQa4JvH4jZzqRKD6MWmBdUiprG98W7UrVw
         Y1pg==
X-Forwarded-Encrypted: i=1; AL+hErGjeAmsSAwtlzS497G9i5YGsFiY8HG7fPIIX1RiBpv9oftUqDPj3/baRxYL3ksleoyueCclNw53dCWnXdo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEc9qfFcV5vWit+/Jl0AHGPCXpOqfMHoo/ClB0LKSi29/EnMezX
	jCtw3uC4Dy34+gOivFn5gmZLnRIvel2U1YreXWCxKhqiRd2NLWDdRvreLSW7YL+dAVs=
X-Gm-Gg: AZFdTZePWz4VyrrlJUNCvSqGMYbd1Q/8LG4fstRpDJms8fgoWqCvI9ssTyUOSJGzwVX
	37zY+Ob33MTSeE9s5UG6MZl9P3YaimG6JOqeOGGwmNj44YE6E8FS64Vt1vcXRlgxQ1mMiIhrKyM
	zaCG55VmTz9ZttW+4sHyyLraPXPgsu8ftAi0ENvxJ6UNdap4EfCdgBlPDAgTpLcMvH/eygXTM51
	/qAatQ2ANEKhv6Y5m6MqNEJYj3rIEmAQ9kebBW6T+0LCRGaNdPXPk2ptCfp/vWgo2L96fmz85QF
	QbIDPP1q7vJmk+532t5H8egOh0CcqXH2hfgo75HRLFhT67kR5KwK/sM59PXTBBcgWtUv519v041
	3puMPqNbdCinFQMF6Yqyp+RYDSoDgO6+0z5jQIKL5mbLJDHNz5kM8qNs2tFZIwSBYU4Xxdp3ZPk
	0JRQXwsLKYwCg8jko2Tf7Q5jsYK6Y2VeJ1pYBErQCl4gRcOw7nDNQO4n49JhAhIkwwSn6O5+SHK
	E5oeqjt4/wphT5poenTwLTZd954YAxk3lYolwM+TFz4cX0YcpHUSPOvioCOHeHotGgFbclZR6XV
	awtUvQONZCrXePljlaw3wxHERIRGoIy+gUKyOkbyzGYk8uFgBVJE7X+jvoAnaAQO9Znx1pXKPgC
	v36nxr8dGbUbez1++Q3Z4MaMDtoUK8ofzuuY=
X-Received: by 2002:a17:902:dac7:b0:2f1:6bb:55e4 with SMTP id d9443c01a7336-2f58cccdfbcmr31488645ad.44.1797755913763;
        Sun, 20 Dec 2026 00:38:33 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15724895ad.33.2026.12.20.00.38.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:33 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "William A. Kennington III" <william@wkennington.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH net-next 1/7] net: ftgmac100: Segment SoC quirks via match_data flags
Date: Sun, 20 Dec 2026 08:38:26 +0000
Message-ID: <20261220083900.1-2-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261220083900.1-1-william@wkennington.com>
References: <20261220083900.1-1-william@wkennington.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace scattered mac_id comparisons and priv->is_aspeed checks with
explicit per-compatible quirk flags in struct ftgmac100_match_data
describing each hardware difference verified against the Faraday
FTGMAC100 and Aspeed AST2400/AST2500/AST2600 datasheets:
- FTGMAC100_QUIRK_EDOR_BIT30: ring-end descriptor bit at bit 30
- FTGMAC100_QUIRK_ASPEED_CLK: Aspeed MACCLK/RCLK rate management
- FTGMAC100_QUIRK_EMBEDDED_MDIO: MAC-embedded MDIO bus (non-AST2600)
- FTGMAC100_QUIRK_LEGACY_MDIO: clear MAC40[31] legacy MDIO select
- FTGMAC100_QUIRK_NO_TX_CSUM: AST2400 broken HW TX checksum
- FTGMAC100_QUIRK_NO_NCSI_TX_CSUM: AST2600 broken NC-SI TX checksum
- FTGMAC100_QUIRK_TM_DEFAULT: AST2600 MAC58 (TM) 0x18000000 setting
- FTGMAC100_QUIRK_RMII_RESET: Aspeed RMII SCU reset control requirement
- FTGMAC100_QUIRK_RGMII_ONLY_WARN: warn on non-RGMII legacy MII probe

This keeps SoC-specific behavior declarative in the match table and
avoids adding further mac_id branches for future SoC variants.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 81 ++++++++++++++----------
 1 file changed, 48 insertions(+), 33 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 0163d95de2074..570f746e98c3c 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -33,15 +33,19 @@
 
 #define DRV_NAME	"ftgmac100"
 
-enum ftgmac100_mac_id {
-	FTGMAC100_FARADAY = 1,
-	FTGMAC100_AST2400,
-	FTGMAC100_AST2500,
-	FTGMAC100_AST2600
-};
+/* SoC hardware quirk flags */
+#define FTGMAC100_QUIRK_EDOR_BIT30		BIT(0)
+#define FTGMAC100_QUIRK_ASPEED_CLK		BIT(1)
+#define FTGMAC100_QUIRK_EMBEDDED_MDIO		BIT(2)
+#define FTGMAC100_QUIRK_LEGACY_MDIO		BIT(3)
+#define FTGMAC100_QUIRK_NO_TX_CSUM		BIT(4)
+#define FTGMAC100_QUIRK_NO_NCSI_TX_CSUM		BIT(5)
+#define FTGMAC100_QUIRK_TM_DEFAULT		BIT(6)
+#define FTGMAC100_QUIRK_RMII_RESET		BIT(7)
+#define FTGMAC100_QUIRK_RGMII_ONLY_WARN		BIT(8)
 
 struct ftgmac100_match_data {
-	enum ftgmac100_mac_id mac_id;
+	u32 quirks;
 };
 
 /* Arbitrary values, I am not sure the HW has limits */
@@ -77,7 +81,7 @@ struct ftgmac100 {
 	struct resource *res;
 	void __iomem *base;
 
-	enum ftgmac100_mac_id mac_id;
+	u32 quirks;
 
 	/* Rx ring */
 	unsigned int rx_q_entries;
@@ -134,7 +138,6 @@ struct ftgmac100 {
 
 	/* Misc */
 	bool need_mac_restart;
-	bool is_aspeed;
 };
 
 static int ftgmac100_reset_mac(struct ftgmac100 *priv, u32 maccr)
@@ -168,7 +171,8 @@ static int ftgmac100_reset_and_config_mac(struct ftgmac100 *priv)
 	 * line exists or when this MAC hosts an embedded MDIO bus sharing
 	 * the MAC reset domain.
 	 */
-	if (priv->is_aspeed && priv->rst && !priv->mii_bus &&
+	if ((priv->quirks & FTGMAC100_QUIRK_RMII_RESET) &&
+	    priv->rst && !priv->mii_bus &&
 	    priv->netdev->phydev &&
 	    priv->netdev->phydev->interface == PHY_INTERFACE_MODE_RMII) {
 		int err;
@@ -353,7 +357,7 @@ static void ftgmac100_init_hw(struct ftgmac100 *priv)
 	iowrite32(reg, priv->base + FTGMAC100_OFFSET_TPAFCR);
 
 	/* Disable ast2600 problematic HW arbitration */
-	if (priv->mac_id == FTGMAC100_AST2600)
+	if (priv->quirks & FTGMAC100_QUIRK_TM_DEFAULT)
 		iowrite32(FTGMAC100_TM_DEFAULT,
 			  priv->base + FTGMAC100_OFFSET_TM);
 }
@@ -1558,7 +1562,8 @@ static int ftgmac100_mii_probe(struct net_device *netdev)
 	 * right and the SCU has been configured properly by pinmux
 	 * or the firmware.
 	 */
-	if (priv->is_aspeed && !(phy_interface_mode_is_rgmii(phy_intf))) {
+	if ((priv->quirks & FTGMAC100_QUIRK_RGMII_ONLY_WARN) &&
+	    !phy_interface_mode_is_rgmii(phy_intf)) {
 		netdev_warn(netdev,
 			    "Unsupported PHY mode %s !\n",
 			    phy_modes(phy_intf));
@@ -1762,8 +1767,7 @@ static int ftgmac100_setup_mdio(struct net_device *netdev)
 	if (!priv->mii_bus)
 		return -EIO;
 
-	if (priv->mac_id == FTGMAC100_AST2400 ||
-	    priv->mac_id == FTGMAC100_AST2500) {
+	if (priv->quirks & FTGMAC100_QUIRK_LEGACY_MDIO) {
 		/* The AST2600 has a separate MDIO controller */
 
 		/* For the AST2400 and AST2500 this driver only supports the
@@ -1965,7 +1969,7 @@ static int ftgmac100_probe_dt(struct net_device *netdev,
 static int ftgmac100_probe(struct platform_device *pdev)
 {
 	const struct ftgmac100_match_data *match_data;
-	enum ftgmac100_mac_id mac_id;
+	u32 quirks;
 	struct resource *res;
 	int irq;
 	struct net_device *netdev;
@@ -1978,9 +1982,9 @@ static int ftgmac100_probe(struct platform_device *pdev)
 		match_data = of_device_get_match_data(&pdev->dev);
 		if (!match_data)
 			return -EINVAL;
-		mac_id = match_data->mac_id;
+		quirks = match_data->quirks;
 	} else {
-		mac_id = FTGMAC100_FARADAY;
+		quirks = FTGMAC100_QUIRK_EMBEDDED_MDIO;
 	}
 
 	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
@@ -2008,7 +2012,7 @@ static int ftgmac100_probe(struct platform_device *pdev)
 	priv = netdev_priv(netdev);
 	priv->netdev = netdev;
 	priv->dev = &pdev->dev;
-	priv->mac_id = mac_id;
+	priv->quirks = quirks;
 	INIT_WORK(&priv->reset_task, ftgmac100_reset_task);
 
 	/* map io memory */
@@ -2038,20 +2042,15 @@ static int ftgmac100_probe(struct platform_device *pdev)
 	if (err)
 		return err;
 
-	if (priv->mac_id == FTGMAC100_AST2400 ||
-	    priv->mac_id == FTGMAC100_AST2500 ||
-	    priv->mac_id == FTGMAC100_AST2600) {
+	if (priv->quirks & FTGMAC100_QUIRK_EDOR_BIT30) {
 		priv->rxdes0_edorr_mask = BIT(30);
 		priv->txdes0_edotr_mask = BIT(30);
-		priv->is_aspeed = true;
 	} else {
 		priv->rxdes0_edorr_mask = BIT(15);
 		priv->txdes0_edotr_mask = BIT(15);
 	}
 
-	if (priv->mac_id == FTGMAC100_FARADAY ||
-	    priv->mac_id == FTGMAC100_AST2400 ||
-	    priv->mac_id == FTGMAC100_AST2500) {
+	if (priv->quirks & FTGMAC100_QUIRK_EMBEDDED_MDIO) {
 		err = ftgmac100_setup_mdio(netdev);
 		if (err)
 			return err;
@@ -2069,7 +2068,7 @@ static int ftgmac100_probe(struct platform_device *pdev)
 		goto err;
 	}
 
-	if (priv->is_aspeed) {
+	if (priv->quirks & FTGMAC100_QUIRK_ASPEED_CLK) {
 		err = ftgmac100_setup_clk(priv);
 		if (err)
 			goto err;
@@ -2087,12 +2086,12 @@ static int ftgmac100_probe(struct platform_device *pdev)
 	if (priv->use_ncsi)
 		netdev->hw_features |= NETIF_F_HW_VLAN_CTAG_FILTER;
 
-	/* AST2400  doesn't have working HW checksum generation */
-	if (priv->mac_id == FTGMAC100_AST2400)
+	/* AST2400 doesn't have working HW checksum generation */
+	if (priv->quirks & FTGMAC100_QUIRK_NO_TX_CSUM)
 		netdev->hw_features &= ~NETIF_F_HW_CSUM;
 
 	/* AST2600 tx checksum with NCSI is broken */
-	if (priv->use_ncsi && priv->mac_id == FTGMAC100_AST2600)
+	if (priv->use_ncsi && (priv->quirks & FTGMAC100_QUIRK_NO_NCSI_TX_CSUM))
 		netdev->hw_features &= ~NETIF_F_HW_CSUM;
 
 	if (np && of_get_property(np, "no-hw-checksum", NULL))
@@ -2138,19 +2137,35 @@ static void ftgmac100_remove(struct platform_device *pdev)
 }
 
 static const struct ftgmac100_match_data ftgmac100_match_data_ast2400 = {
-	.mac_id = FTGMAC100_AST2400
+	.quirks = FTGMAC100_QUIRK_EDOR_BIT30 |
+		  FTGMAC100_QUIRK_ASPEED_CLK |
+		  FTGMAC100_QUIRK_EMBEDDED_MDIO |
+		  FTGMAC100_QUIRK_LEGACY_MDIO |
+		  FTGMAC100_QUIRK_NO_TX_CSUM |
+		  FTGMAC100_QUIRK_RMII_RESET |
+		  FTGMAC100_QUIRK_RGMII_ONLY_WARN,
 };
 
 static const struct ftgmac100_match_data ftgmac100_match_data_ast2500 = {
-	.mac_id = FTGMAC100_AST2500
+	.quirks = FTGMAC100_QUIRK_EDOR_BIT30 |
+		  FTGMAC100_QUIRK_ASPEED_CLK |
+		  FTGMAC100_QUIRK_EMBEDDED_MDIO |
+		  FTGMAC100_QUIRK_LEGACY_MDIO |
+		  FTGMAC100_QUIRK_RMII_RESET |
+		  FTGMAC100_QUIRK_RGMII_ONLY_WARN,
 };
 
 static const struct ftgmac100_match_data ftgmac100_match_data_ast2600 = {
-	.mac_id = FTGMAC100_AST2600
+	.quirks = FTGMAC100_QUIRK_EDOR_BIT30 |
+		  FTGMAC100_QUIRK_ASPEED_CLK |
+		  FTGMAC100_QUIRK_NO_NCSI_TX_CSUM |
+		  FTGMAC100_QUIRK_TM_DEFAULT |
+		  FTGMAC100_QUIRK_RMII_RESET |
+		  FTGMAC100_QUIRK_RGMII_ONLY_WARN,
 };
 
 static const struct ftgmac100_match_data ftgmac100_match_data_faraday = {
-	.mac_id = FTGMAC100_FARADAY
+	.quirks = FTGMAC100_QUIRK_EMBEDDED_MDIO,
 };
 
 static const struct of_device_id ftgmac100_of_match[] = {
-- 
2.98.0.rc2.307.g244b56dba8-goog

