Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612002;
	b=YHiC+GHITckyK/xUk8mydo67H4vZwTssYVQx/akcal+/DvtiK1904EdHaT1VDG/C0wVJ
	 oFr4cizsQc6+vq/0Hnx7KqBbb6XkiePOLgwRzYLnlAKxKaXFrPGoGB2+WxUQS77KMqHzf
	 oHFBju3LTIhhsraEdTiNiBgn5JGSNCFAsBpKKwcXZw0qxYTaNmqiNj1KRfnfzMJtZ7KQ6
	 VafvcLqeNtcwT+zj1SuTw2EeRB9ROiqa5MrQ8zkJACVgW2f9sk/TOGQRSH5VOyjXqOShv
	 gnpU1EHQ77QJY/fGt9dLxjETg33cIoMRDVBYpD6zUugBEmAZ/i1MTyKWmbW244/S9GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612002;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=4yGSDUVSCpEF/8TBNQb2RmwdpCR8BbWQEQ690B58QaA=;
	b=gJBv+FsWo9S9GDZ3KYQVUG7t+WaYE+Fnj9k81OYROV4uAS++7lvECh7Pa5QHlfLaAu6v
	 fA9OcDZso7m18xhlVXu01KxznosOMiFFyed3/VN3dMXj5cyUr+xfvXaVwBwCyFlOvvAyl
	 FLTZUjUemLH/Io4KijCYLoY4gpT/LYdEMV0b97B0D77viGoyY4sHdTa4QvyP8tsZlWxmr
	 SrSzQBWDSAaLrYlk0QR6poh/JxP1sjmsb+k9loIG6WJoKBKzy8JG4M+4ewkBXgoL2a2vj
	 oUIJPFEayeZAt2DDxTV+Bi0rzhR/ohFLsH6dwax0MuulSCJa0Vx89d7HK8CcM45pcNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mucse.com;
	spf=pass smtp.mailfrom=mucse.com;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F156C606A31F;
	Mon,  7 Dec 2026 02:53:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F156C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mucse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mucse.com
X-QQ-mid: zesmtpsz9t1796611889t2a32142e
X-QQ-Originating-IP: iEdhnpHwtkPnFyuCMCDnfQQpMiUdreSBRbxIe2AMnT0=
Received: from nic-Precision-5820-Tower.tail7b ( [203.174.112.180])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 07 Dec 2026 10:51:26 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 7225485176845219657
EX-QQ-RecipientCnt: 11
From: Dong Yibo <dong100@mucse.com>
To: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	vadim.fedorenko@linux.dev,
	u.kleine-koenig@baylibre.com
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dong100@mucse.com,
	yaojun@mucse.com
Subject: [PATCH net-next v4 3/5] net: rnpgbe: Support copper link configuration
Date: Mon,  7 Dec 2026 10:51:25 +0800
Message-ID: <34516375A5FB20BB+20261207025125.2204752-1-dong100@mucse.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <25EA837B857E65F1+20261207024924.2204574-1-dong100@mucse.com>
References: <25EA837B857E65F1+20261207024924.2204574-1-dong100@mucse.com>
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:mucse.com:qybglogicsvrgz:qybglogicsvrgz3a-1
X-QQ-XMAILINFO: OK+cxMjlExcnfLbuJQ3OyqwN8YKQV3s1yKr5TDqEkJV637CM298dURqC
	i7PyDATtNBRhGDl0StPYnyulGX5Keqpxba5O9NumzuRRl462XX5zanPoYzDztgoznpCmZl1
	rnC/LjYzphsDVq/ILwuod066z5VrhnZw1OhXTJ+fxwqLWdxQWEVji4lYCjhPTCNwd8IO0ox
	AeNwDBtEGZZA+0LqVov3lcgHSGiNP+w3kGaukCesPLbXyQRVVbM2gkE1NxccN/dg+0wToeb
	g3QPQGa+mr+UybJHVmmoH5vqjXkFoPDS7Uay5dVrxyPkEaIQws3aV8RJ8yyzMCB45LZpGrZ
	LfswvYG79ZLuC0uXqJ0nh1ZRhKrY9vROtUWtq9ut3vvrVkYUg2Fxwq5y2g6liMA07rOaRzt
	EjoeMuL9LlZ5PQENMAOTk+AatunpTkXItt6t2ElXBYkeqGWFJ/j1Ek9cRTj0QzAfEzMvGlq
	XuGB6P7CaDGDlw7AkeAe7gR7t6KUZcOsF+MB6StDR0GbR54bBuxXU5yok+2IQUNDt3KXm8F
	QL0T0LxqJQQjPNd/bSVS5cAll1QaeQy8YwZefQdGksziApIUrBWmsunJCahhXdBnHmPJoEA
	Y5vmzmtO/ORTSMzuy6wI2mqx+y8YBh2Z37JeGxKoeenN5mr2fXb360rBL3g35KsFTX6TswC
	jxZd58rSB9ZPzCzTHzkCOGV1o8lyNbAk9vx2IPfZAjpFdfTB5BhmmX6qacLNZPWpGQ1b0CN
	O1O88iSRBBI6tBIr4/HQOrkCKf7aWQysxxyIfy/HBokxJ9qa7LKS6f+PU8KkCizxBGwREDs
	uny/FzerXvP9q3mNlcsDeXujdIuC8Ve6BP5E0/lwW5Z0yBUGkSgEvdmFwmr33vKpcl8+a0H
	uCnsg5wB+xN8bDjPWdAg8zG6hq19bg22YL/ki0v55uyWAkCWITEtSPnAfwBPLU9yCm3Hr28
	Exzw5ItXCUZARutEpitYvE3+9ubwHftWBbfGSQJ/Mf0mpoML1BFMlZHkzFlBIWMhWSM7hh8
	AIWOMZ3WAqlKngYC6hQo8NXlh6HbKAepawl24LlTIYV0kXEURX4CLXHUSU9desBauqZQnxx
	GLoZCGkALeB/68gCXlrt8tiIs2pt5aL2HRS9Gmty+kS
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0

Add set_link_ksettings support for copper ports to configure
autonegotiation, advertised link modes, forced 10/100 Mb/s speed and
duplex, and automatic or manual MDI/MDI-X selection.

Firmware reports each port's fixed media type (copper, fibre or
backplane) through GET_LANE_STATUS. The host cannot change this media
type, so requests to change the reported port type are rejected.

Use the event-coalescing mailbox transport for PHY_LINK_SET because
runtime configuration can overlap firmware link events in the shared
mailbox. Acknowledge a pending event without updating its snapshot so
firmware can report the link state again after the command.

Signed-off-by: Dong Yibo <dong100@mucse.com>
---
 .../ethernet/mucse/rnpgbe/rnpgbe_ethtool.c    | 107 ++++++++++++++++++
 .../net/ethernet/mucse/rnpgbe/rnpgbe_mbx_fw.c |   9 +-
 2 files changed, 114 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_ethtool.c b/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_ethtool.c
index bebbfabe74e8..b76086ac9468 100644
--- a/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_ethtool.c
+++ b/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_ethtool.c
@@ -124,6 +124,112 @@ static int rnpgbe_get_link_ksettings(struct net_device *netdev,
 	return 0;
 }
 
+static u32 rnpgbe_fw_link_modes(const unsigned long *modes)
+{
+	u32 fw_modes = 0;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(rnpgbe_tp_modes); i++) {
+		if (linkmode_test_bit(rnpgbe_tp_modes[i].ethtool_mode, modes))
+			fw_modes |= rnpgbe_tp_modes[i].fw_mode;
+	}
+
+	return fw_modes;
+}
+
+static int rnpgbe_set_link_ksettings(struct net_device *netdev,
+				     const struct ethtool_link_ksettings *cmd)
+{
+	__ETHTOOL_DECLARE_LINK_MODE_MASK(supported_modes);
+	struct mucse *mucse = netdev_priv(netdev);
+	u8 mdix = cmd->base.eth_tp_mdix_ctrl;
+	u32 advertising, mode, supported;
+	u8 phy_addr = 0, port = PORT_TP;
+	bool autoneg;
+	u16 status;
+	int err;
+
+	status = mucse->hw.link_config.status;
+	if (status & MUCSE_LINK_TP)
+		phy_addr = mucse->hw.link_config.phy_addr;
+	else if (status & MUCSE_LINK_BACKPLANE)
+		port = PORT_NONE;
+	else
+		port = PORT_FIBRE;
+	if (cmd->base.port != port || cmd->base.phy_address != phy_addr)
+		return -EINVAL;
+
+	if (cmd->base.autoneg != AUTONEG_ENABLE &&
+	    cmd->base.autoneg != AUTONEG_DISABLE)
+		return -EINVAL;
+	autoneg = cmd->base.autoneg == AUTONEG_ENABLE;
+	if (!(status & MUCSE_LINK_TP)) {
+		if (autoneg ||
+		    cmd->base.speed != mucse->hw.link_config.speed ||
+		    cmd->base.duplex != mucse->hw.link_config.duplex ||
+		    !linkmode_empty(cmd->link_modes.advertising))
+			return -EINVAL;
+		if (mdix)
+			return -EOPNOTSUPP;
+		return 0;
+	}
+
+	if (!mdix)
+		mdix = mucse->hw.mdix_ctrl;
+	if (mdix != ETH_TP_MDI && mdix != ETH_TP_MDI_X &&
+	    mdix != ETH_TP_MDI_AUTO)
+		return -EINVAL;
+
+	supported = mucse->hw.link_config.supported;
+	linkmode_zero(supported_modes);
+	rnpgbe_link_modes(supported_modes, supported);
+	linkmode_set_bit(ETHTOOL_LINK_MODE_TP_BIT, supported_modes);
+	linkmode_set_bit(ETHTOOL_LINK_MODE_Autoneg_BIT, supported_modes);
+	if (!linkmode_subset(cmd->link_modes.advertising, supported_modes))
+		return -EINVAL;
+	advertising = rnpgbe_fw_link_modes(cmd->link_modes.advertising);
+	if (autoneg) {
+		if (!advertising)
+			return -EINVAL;
+	} else {
+		if (cmd->base.duplex != DUPLEX_FULL &&
+		    cmd->base.duplex != DUPLEX_HALF)
+			return -EINVAL;
+		switch (cmd->base.speed) {
+		case SPEED_10:
+			mode = cmd->base.duplex == DUPLEX_FULL ?
+				RNPGBE_FW_ADV_10_FULL : RNPGBE_FW_ADV_10_HALF;
+			break;
+		case SPEED_100:
+			mode = cmd->base.duplex == DUPLEX_FULL ?
+				RNPGBE_FW_ADV_100_FULL : RNPGBE_FW_ADV_100_HALF;
+			break;
+		default:
+			return -EINVAL;
+		}
+		if (!(supported & mode))
+			return -EINVAL;
+	}
+
+	err = mucse_mbx_set_link(&mucse->hw, advertising, autoneg,
+				 autoneg ? 0 : cmd->base.speed,
+				 autoneg ? 0 : cmd->base.duplex, mdix);
+	if (!err) {
+		mucse->hw.mdix_ctrl = mdix;
+		mucse->hw.link_config.advertising = advertising;
+		mucse->hw.link_config.speed = autoneg ?
+			SPEED_UNKNOWN : cmd->base.speed;
+		mucse->hw.link_config.duplex = autoneg ?
+			DUPLEX_UNKNOWN : cmd->base.duplex;
+		if (autoneg)
+			mucse->hw.link_config.status |= MUCSE_LINK_AUTONEG;
+		else
+			mucse->hw.link_config.status &= ~MUCSE_LINK_AUTONEG;
+	}
+
+	return err;
+}
+
 static void rnpgbe_get_drvinfo(struct net_device *netdev,
 			       struct ethtool_drvinfo *info)
 {
@@ -141,4 +247,5 @@ const struct ethtool_ops rnpgbe_ethtool_ops = {
 	.get_drvinfo = rnpgbe_get_drvinfo,
 	.get_link = ethtool_op_get_link,
 	.get_link_ksettings = rnpgbe_get_link_ksettings,
+	.set_link_ksettings = rnpgbe_set_link_ksettings,
 };
diff --git a/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_mbx_fw.c b/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_mbx_fw.c
index 469818b83d70..70eef8ed7f5c 100644
--- a/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_mbx_fw.c
+++ b/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_mbx_fw.c
@@ -210,7 +210,12 @@ int mucse_mbx_get_macaddr(struct mucse_hw *hw, int pfvfnum,
  * @duplex: forced duplex mode when autonegotiation is disabled
  * @mdix_ctrl: MDI/MDI-X control mode
  *
- * Firmware ignores @speed, @duplex when @autoneg is true.
+ * Firmware ignores @speed and @duplex when @autoneg is true, and
+ * @advertising when @autoneg is false.
+ *
+ * Firmware acknowledges the request when it consumes it. If the ACK
+ * wait times out, firmware will not apply the request later, so the
+ * previous link configuration remains valid.
  *
  * Return: 0 on success, negative errno on failure
  **/
@@ -236,7 +241,7 @@ int mucse_mbx_set_link(struct mucse_hw *hw, u32 advertising, bool autoneg,
 
 	len = le16_to_cpu(req.r.datalen);
 	mutex_lock(&hw->mbx.lock);
-	err = mucse_write_and_wait_ack_mbx(hw, req.dwords, len);
+	err = mucse_write_mbx_coalesce_event(hw, req.dwords, len);
 	mutex_unlock(&hw->mbx.lock);
 
 	return err;
-- 
2.50.1


