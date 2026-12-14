Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797213565;
	b=PFe7uqnVwBYN5xUzbi3IOWkbWrsrTCD6zadEgqlIqKnoWCyrjW/tGu2vxtV3RlAdYOTP
	 xJg9iOOLf3TeeiXev8UXHgqbBiwfOejwd+TeGiwtF6bTXBMMQA6vD3HuH/9UtH52evv2+
	 RG1MaeRAgNuuFtzIJlVSv/xHs7qV7UWT3mKJLLceGqmacGXr6CR+qlJq/fn5Mz1kc+iH9
	 UtoHzCAU1ZLL2HPlKK/WtJRSLKOc1iBHlaORVaXGf6AKViCHTOba438R9mg09jB/bO99+
	 l5cHjorCUIxIpawu4AF689HjvAzbCeeFCe7AjxvuT7B740rK6i2JoP2xyX1lyCLTWAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797213565;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=WKbqB6ylGrqZqtQrUVTNrw0wHiaIyIzUCFeLY4pXKXY=;
	b=b3icDR3PF87RDkViA5mGmYVsyXYUr122ualmGL3xB4VtY8lDIg30+c3Gw8UUWUhfdPtn
	 7LUydOINvhzfJyGuDDZzSQqE4MQMKDDHT35AKeKSgXlw/iXhhMSUL61U164dAVU3Tvclw
	 ufT87I5XiBX/oSP+OHzRZBXbz144w8necmSyYxnqxpVv2Y3LIut95hRLNtSjCJLb+RLBb
	 ftd5i6Fzb1ETcETMIaGrr34A/lLDRFMLmKrdPG2dkFQX7Uezphueeivi6MiZSKWxV2FRc
	 9+SxWmaAZ1WImN8FrfYYxYxTCEbA2Z20WcY5xc9Qy0SE2YG80tXHwCwU6ywACtDukHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=airoha.com;
	spf=pass smtp.mailfrom=airoha.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=AuJJYSKu;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D04606A327;
	Mon, 14 Dec 2026 01:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4D04606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=airoha.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=airoha.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=AuJJYSKu
X-UUID: f804a7e6f76111f1b9cf3d4034dccee2-20261214
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=WKbqB6ylGrqZqtQrUVTNrw0wHiaIyIzUCFeLY4pXKXY=;
	b=AuJJYSKuctBfqDDOxhJhi7xdu7NcbOq77r4r4/a1jQSJg7CftcZzl5bveYwO5ho/0W0Ie+SWqqgt7zPSF0KvkTlOMAxzsWVWHi/AWlt3BMbDvonmwcwC46zlFQWXUySAikBYxp54phE9G+WCmWM1eglsfP3LBqN+i9h5w8N/g64=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:8195c1c7-f67f-4e1c-8041-382f317fb732,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:81ee5283-4dcf-44be-9fd3-f1267445767e,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: f804a7e6f76111f1b9cf3d4034dccee2-20261214
Received: from mtkmbs11n1.mediatek.inc [(172.21.101.185)] by mailgw01.mediatek.com
	(envelope-from <ar702101@airoha.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 2121074628; Mon, 14 Dec 2026 09:59:17 +0800
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 MTKMBS09N1.mediatek.inc (172.21.101.35) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 14 Dec 2026 09:59:15 +0800
Received: from mediatek.com (172.18.153.125) by mtkmbs11n1.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Mon, 14 Dec 2026 09:59:15 +0800
Received: by arhtenbupstream01.localdomain (Postfix, from userid 1007)
	id C3EA2141059; Mon, 14 Dec 2026 09:59:15 +0800 (CST)
From: Weiting Lee <weiting.lee@airoha.com>
To: <netdev@vger.kernel.org>
CC: <andrew+netdev@lunn.ch>, <hkallweit1@gmail.com>, <linux@armlinux.org.uk>,
	<davem@davemloft.net>, <kuba@kernel.org>, <edumazet@kernel.org>,
	<pabeni@redhat.com>, <robh@kernel.org>, <krzk+dt@kernel.org>,
	<conor+dt@kernel.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <bjorn@mork.no>, <ericwouds@gmail.com>,
	<frank-w@public-files.de>, <joseph.lin@airoha.com>,
	<wenshin.chung@airoha.com>, <lucien.jheng@airoha.com>,
	<albert-al.lee@airoha.com>, Weiting Lee <weiting.lee@airoha.com>
Subject: [PATCH net-next 2/2] net: phy: air_en8811h: add surge protection 5R option for AN8811HB
Date: Mon, 14 Dec 2026 09:59:12 +0800
Message-ID: <20261214015912.4000720-3-weiting.lee@airoha.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214015912.4000720-1-weiting.lee@airoha.com>
References: <20261214015912.4000720-1-weiting.lee@airoha.com>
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
Content-Type: text/plain

Add an optional "airoha,surge-5r" property to enable the 5R surge
protection mode of the AN8811HB, which helps protect the PHY against
voltage surges. The default behaviour is unchanged.

Signed-off-by: Weiting Lee <weiting.lee@airoha.com>
---
 drivers/net/phy/air_en8811h.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/net/phy/air_en8811h.c b/drivers/net/phy/air_en8811h.c
index ef20b41ed5cb..0656676a401a 100644
--- a/drivers/net/phy/air_en8811h.c
+++ b/drivers/net/phy/air_en8811h.c
@@ -103,6 +103,7 @@
 
 /* Registers on BUCKPBUS */
 #define AIR_PHY_CONTROL			0x3a9c
+#define   AIR_PHY_CONTROL_SURGE_5R		BIT(3)
 #define   AIR_PHY_CONTROL_INTERNAL		BIT(11)
 
 #define EN8811H_2P5G_LPA		0x3b30
@@ -343,10 +344,34 @@ static int air_write_buf(struct phy_device *phydev, u32 address,
 	return phy_restore_page(phydev, saved_page, ret);
 }
 
+static int an8811hb_surge_protect_cfg(struct phy_device *phydev)
+{
+	struct device *dev = &phydev->mdio.dev;
+	int ret;
+
+	if (!device_property_read_bool(dev, "airoha,surge-5r"))
+		return 0;
+
+	ret = air_phy_buckpbus_reg_modify(phydev, AIR_PHY_CONTROL,
+					  AIR_PHY_CONTROL_SURGE_5R,
+					  AIR_PHY_CONTROL_SURGE_5R);
+	if (ret < 0)
+		return ret;
+
+	phydev_dbg(phydev, "Surge protection mode: 5R");
+	return 0;
+}
+
 static int en8811h_wait_mcu_ready(struct phy_device *phydev)
 {
 	int ret, reg_value;
 
+	if (phy_id_compare_model(phydev->phy_id, AN8811HB_PHY_ID)) {
+		ret = an8811hb_surge_protect_cfg(phydev);
+		if (ret < 0)
+			return ret;
+	}
+
 	ret = air_phy_buckpbus_reg_write(phydev, EN8811H_FW_CTRL_1,
 					 EN8811H_FW_CTRL_1_FINISH);
 	if (ret)
-- 
2.43.0

