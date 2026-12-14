Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797213570;
	b=5opH5WxLV6K/9qp8V/NMoAJma2oMnNIl0K4mWeWvQkJPd4f35H+24YDN1/utNodkOuqo
	 l04Xl52T42z9vM34aTAO5dnq41cP8FPytto0/1iQxumNSpNFv1JFDd07va7t5lRyYr/NK
	 eBEmoFKdAeXpO2dwllJzbLgQ7+90Ada9bG8MD32xvvk2rIsg9Q49jk0tcQ5FSgqEYeYzm
	 fSVRDmKhYdZhaQiN9bNQtu/RseH6Va+yu6UVjwkUHv07WG1HX1IuU3kmC7Ch7oX6hE1Xz
	 n/Ew1xIvlZLYs+7ew/uOABR9d38POZuagMoC7iSpV+aPU2AyrGamLRAq+6EFQKdpkJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797213570;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=rDhPtJQFCJH14Tc266oMjY9/y9VSWRjuAz+rc8GyxMw=;
	b=3aUPW3/RVbsj9T5INUQVoIzTMpG335HJ4uYsloEiCRdJnRYwmDJQ1tL64dP04ZTQU2Pz
	 ehQaWEJlvuKq+iimYybKMgx7nRdLW+vA3NJo5NzgV+ISjwT4GCl6go8NLANmX/3pzr+n9
	 mbroMM+sTIy9AJCrZC0ZK8sjCRxge8IyWaZceqdzSx3x6W+BedPfcXyM1I/QNxaimF1OW
	 mWrapB9YgcFaL1iVzdLtNrgnaOfo92J1O0eP5vrubORRBCMojGqUUTLj+2K7wzWv5QfZW
	 PIMl7oCZNTOmxp4zshMM5g90F6fhbUIa0XM123VGcVATarA++s6O8Vm7kOfByeJQQtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=airoha.com;
	spf=pass smtp.mailfrom=airoha.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=hbLVJJm+;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6863A606A329;
	Mon, 14 Dec 2026 01:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6863A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=airoha.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=airoha.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=hbLVJJm+
X-UUID: f805ddbef76111f1a7aecdb2598be72c-20261214
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=rDhPtJQFCJH14Tc266oMjY9/y9VSWRjuAz+rc8GyxMw=;
	b=hbLVJJm+o+c43AqChhdQJt8o5d4wD9g6Y6G51sA//+wL7ZhB45lcGs8Q4DC1C8AC1va0pvtwI7cpxkltskArjQ9MPNcVHMW9r40ts2YHSxvlQz/IqYMaoQZ1noJeznCkcNSdMiIZRqfxSRbjd6y4zlE8Xnw5pDUwqBeUBk49udU=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:5d2c9752-ed80-4461-83d7-d8c28a13cae7,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:6273c465-4590-48ff-b272-d50ba242e6dc,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: f805ddbef76111f1a7aecdb2598be72c-20261214
Received: from mtkmbs14n2.mediatek.inc [(172.21.101.76)] by mailgw02.mediatek.com
	(envelope-from <ar702101@airoha.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 461195607; Mon, 14 Dec 2026 09:59:17 +0800
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 mtkmbs13n2.mediatek.inc (172.21.101.108) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 14 Dec 2026 09:59:15 +0800
Received: from mediatek.com (172.18.153.125) by mtkmbs11n1.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Mon, 14 Dec 2026 09:59:15 +0800
Received: by arhtenbupstream01.localdomain (Postfix, from userid 1007)
	id C06D1140569; Mon, 14 Dec 2026 09:59:15 +0800 (CST)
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
Subject: [PATCH net-next 1/2] dt-bindings: net: airoha,en8811h: add AN8811HB and airoha,surge-5r
Date: Mon, 14 Dec 2026 09:59:11 +0800
Message-ID: <20261214015912.4000720-2-weiting.lee@airoha.com>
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

Add the AN8811HB PHY ID as a compatible and document the optional
"airoha,surge-5r" property, which enables the 5R surge protection
mode. The property is only valid for AN8811HB.

Signed-off-by: Weiting Lee <weiting.lee@airoha.com>
---
 .../bindings/net/airoha,en8811h.yaml          | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/airoha,en8811h.yaml b/Documentation/devicetree/bindings/net/airoha,en8811h.yaml
index 0de6e9284fbc..e5ecca0a8e6e 100644
--- a/Documentation/devicetree/bindings/net/airoha,en8811h.yaml
+++ b/Documentation/devicetree/bindings/net/airoha,en8811h.yaml
@@ -17,11 +17,21 @@ description:
 allOf:
   - $ref: ethernet-phy.yaml#
   - $ref: /schemas/phy/phy-common-props.yaml#
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              const: ethernet-phy-idc0ff.04a0
+    then:
+      properties:
+        airoha,surge-5r: false
 
 properties:
   compatible:
     enum:
       - ethernet-phy-id03a2.a411
+      - ethernet-phy-idc0ff.04a0
 
   reg:
     maxItems: 1
@@ -44,6 +54,11 @@ properties:
       Documentation/devicetree/bindings/phy/phy-common-props.yaml
     deprecated: true
 
+  airoha,surge-5r:
+    type: boolean
+    description:
+      Enable the 5R surge protection mode of the AN8811HB PHY.
+
 required:
   - reg
 
@@ -62,4 +77,9 @@ examples:
             reg = <1>;
             rx-polarity = <PHY_POL_INVERT>;
         };
+        ethernet-phy@2 {
+            compatible = "ethernet-phy-idc0ff.04a0";
+            reg = <2>;
+            airoha,surge-5r;
+        };
     };
-- 
2.43.0

