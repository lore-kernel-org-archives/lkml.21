Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957423;
	b=D76LoRCUd5O7+C+eyE40sFBuTmGPpHUzHUbmh8GsRoOr93yF8r6oB+NjnqqGKGzof1L4
	 1ODiEd/SagxVUkK5QlebF7YH29nDjz8mN1TV8Xd56bNdY5SFjNJPGAYPyIsCj1X6HmDXD
	 CImsB7T+ZZ6hM/pTd71/4XScNkzeumXBNRifCu+u+5hSS72wSywadoullKV3HdshH3mNt
	 8r1vqbLxu1fCuDSQrxht3wNfTK/wAkAF8FU+i3NoiH3Zht5IZgwR4PwXJXUE6jAB4xRr7
	 NacbCFvdzMj6933spDATnRtNxB3iSi26J2nfucM9sw0Z0UcubsM8pVPepj9T6AC3Yog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957423;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UO81gP7L7ABzmc6SEPDSQ7BRgJAAKlSqIAMlJnPHTuA=;
	b=UIzb9qmdJEu0V/l/JGtof4zlKI7KAakOuT2WldcPBhea1vPMfw/hpf6WPUtgCR3nh60W
	 5XI+bAKUoUP4qZAHlhG6+GlPrxHZtA96VlwevT3uDPs9SJiEeJNo71SLGSuT6BN8Oz/AK
	 mxAImiJdG5Yg2v23FQBX4S1YmhXrInEvYM8Qa1/vqvf4Oouhpg5ruOc6de0etAgfhWMQH
	 KN4Oeh9Nnltp7YcpuM9tbyZNNnPqXT2U0mdjAqfqQGCT6NvRD7YI1D7vjusCfad2wseJV
	 mGhpHYWH6uXRIDTIUNGsSULr9mTvWL7NJx07OXPUUFmE2CJjojEAn/053xZ1PB0p8eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=0Opg0QzB;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 562B5606A31A;
	Fri, 11 Dec 2026 02:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 562B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=0Opg0QzB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796957423; x=1828493423;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=IPzzy87bj0G5dQXx+pyMiYwXl0Dai6RSmSDG7Gl/J9g=;
  b=0Opg0QzBz1Iz6cov0r/QC/Hu0L3KZ9umfcrJ532RDDN+uj8DFJ/fG2fr
   36mwoYSi0exWTzEL6ecSPuzT8ghhsNQ9Av8dil8XuNyda/fWctwDi0Ud9
   YnHag2d/zIPg+nd42npegEj78bvIpiyHBx20KrnrIJ94zMWP5b3X0od0Q
   2B9Nue0X4HeSnoDUrPUReIwmhqx+YuwJPrNI7UaSLRu7JlY2wfw+bA2Zx
   dFTZd5RzfMHCPNT5NqFBz9+Tx4tjb6GtTqwR0gzIrqSRB6cEisAcL8umZ
   VSBjxK8PNZMP2uqoc+Rk9FRvIXzCyecguxr6zaSEBjJLpSmvuPNHX266G
   A==;
X-CSE-ConnectionGUID: Abc4TPy5TfGmkteBm8J/5w==
X-CSE-MsgGUID: mDL33T4cQtKYz3eP54ljVg==
X-IronPort-AV: E=Sophos;i="6.29,91,1794898800"; 
   d="scan'208";a="234779468"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa6.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 19:50:22 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.87.72) by
 chn-vm-ex1.mchp-main.com (10.10.87.30) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 19:50:22 -0700
Received: from pop-os.microchip.com (10.10.85.11) by chn-vm-ex02.mchp-main.com
 (10.10.85.144) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Thu, 10 Dec 2026 19:50:21 -0700
From: <Tristram.Ha@microchip.com>
To: Thangaraj Samynathan <Thangaraj.S@microchip.com>, Nicolai Buchwitz
	<nb@tipi-net.de>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
CC: Oleksij Rempel <o.rempel@pengutronix.de>, <UNGLinuxDriver@microchip.com>,
	<netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Tristram Ha
	<tristram.ha@microchip.com>
Subject: [PATCH net] net: usb: lan78xx: Skip VLAN table programming when fixed link is used
Date: Thu, 10 Dec 2026 18:51:46 -0800
Message-ID: <20261211025146.12851-1-Tristram.Ha@microchip.com>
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
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit

From: Tristram Ha <tristram.ha@microchip.com>

The driver needs to program the VLAN and multicast hash tables everytime
the link is up after a link change.  However doing that takes a long time
like up to 400 ms and will impact other driver operation when the device
is connected to a switch and just acts as a conduit.  As that setup does
not involve a PHY these programmings can be skipped.

Fixes: 5c12248673c7 ("net: usb: lan78xx: restore VLAN and hash filters after link up")
Signed-off-by: Tristram Ha <tristram.ha@microchip.com>
---
 drivers/net/usb/lan78xx.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/net/usb/lan78xx.c b/drivers/net/usb/lan78xx.c
index f7126d802b4b..39a8c8d9f8b4 100644
--- a/drivers/net/usb/lan78xx.c
+++ b/drivers/net/usb/lan78xx.c
@@ -466,6 +466,7 @@ struct lan78xx_net {
 
 	struct phylink		*phylink;
 	struct phylink_config	phylink_config;
+	bool			fixed_link;
 };
 
 /* use ethtool to change the level for any given device */
@@ -2547,6 +2548,16 @@ static void lan78xx_mac_link_up(struct phylink_config *config,
 	if (ret < 0)
 		goto link_up_fail;
 
+	/* Programming the VLAN table and hash table will take up to 400 ms.
+	 * This can affect other driver operation when this device is
+	 * connected to a switch and just acts as a conduit.  As a PHY is not
+	 * used the hardware problem fixed by below code likely does not
+	 * happen.  Even if it exists it is not likely those functions are
+	 * used as the device will be put in promiscuous mode.
+	 */
+	if (dev->fixed_link)
+		goto done;
+
 	/* The RFE clears the VLAN/DA hash filter (VHF) on a link down/up
 	 * cycle, so reprogram both tables from their shadow copies.
 	 */
@@ -2558,6 +2569,7 @@ static void lan78xx_mac_link_up(struct phylink_config *config,
 	if (ret < 0)
 		goto link_up_fail;
 
+done:
 	netif_start_queue(net);
 
 	return;
@@ -2645,6 +2657,7 @@ static int lan78xx_set_fixed_link(struct lan78xx_net *dev)
 	netdev_info(dev->net,
 		    "No PHY found on LAN7801 – using fixed link instead (e.g. EVB-KSZ9897-1)\n");
 
+	dev->fixed_link = true;
 	return phylink_set_fixed_link(dev->phylink, &state);
 }
 
-- 
2.34.1

