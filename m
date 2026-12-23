Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006049;
	b=soMwGf3ekWyLttK0JacD/cFZHWdk5QngXaBuMhYxGYmRii4O5QzLYh55T96xXkCWih1W
	 36qfcNw0N26nmc0s+0md9Ts3jriFmUPq7x7/dUXWX4afwAJdklTzdWXA9DlRroPLrS8Gb
	 nWXQZzEhPLwXcSWp+Pk+RcC0+C22uxQ6iHc/5Jl/3aIozx6E31DNha6NV6kyJ/n5v6vnS
	 SQWEqT+yJghFFOsOryGZCRTL86rrUoN8Dtx5J4xPIbD3tZp5Lne/rRkgNTMt9oKFg1acv
	 pXvLuLfG2+Z0Fb4zzSy9fKCz8ZQrNDwZqjikkhiQsVADU2QsNWhigjr84nK1b4crtIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006049;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-MTK;
	bh=CD4RLTtf6eJmBJ91HEQCYs+z4j2fa3DexY0cE0ovIig=;
	b=a0CJZB+/jDhDKiaJLNo3xSyOXl70RSmnK9gO8rBhropO2ZCEz5FntHQ4v63C+jjkjUB8
	 BNaEfFyg1klXJeSBdt27e93F2EpCJ8D+Vr7Rl3fwEJ1xAKFoweM6/0rPS1TMkGENnSJeF
	 /ynj6CM7uxw0+FBCbQfgAHBWlrDTJHngLCXnosOCrhAUaZC7BzNgc6f8NiBsBC2lIPUpY
	 0zfVk7jyCT/Zh7JunZNXEqSzvhaI5yYxURip4vSVdFPRBm5EGPD3zfs6O7nszb9yHAI8K
	 IUi+1rHakyLXmnn3X7fuKFsP9huX0ldh4/0eI3imKTsq03XR9OAQNM4Ryxn8lGZMawg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Il+ox07+;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2031606A31A;
	Wed, 23 Dec 2026 06:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2031606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Il+ox07+
X-UUID: 1f0a0d40fe9711f1a7aecdb2598be72c-20261223
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=CD4RLTtf6eJmBJ91HEQCYs+z4j2fa3DexY0cE0ovIig=;
	b=Il+ox07+W1yxmO3VGxcAlvNQnrQdgXcgd6HEfdXOtHp4mUzfItd45UruWip1nKaKaD80u8GgAVQFdLvYu/pSA1LxRJiXtdVzp6i/2vbxvq6NBYB6d2EzWzJsA/KgYKWxHKNryuwEHeqYOvFyAEO9jUn0muyMNhLIZCJzSuBG9fE=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:7ac25da2-5602-4d7e-bfbb-22fb7badab16,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:e8f0ba28-3d5d-44d8-8341-7b56beda557a,B
	ulkID:nil,BulkQuantity:0,SF:102|136|160|836|865|888|898,TC:-5,Content:0|15
	|50|99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:
	nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 1f0a0d40fe9711f1a7aecdb2598be72c-20261223
Received: from mtkmbs14n1.mediatek.inc [(172.21.101.75)] by mailgw02.mediatek.com
	(envelope-from <ryder.lee@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1176114244; Wed, 23 Dec 2026 14:07:23 +0800
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 mtkmbs13n2.mediatek.inc (172.21.101.108) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 14:07:22 +0800
Received: from mussdccf250.eus.mediatek.inc (10.73.250.250) by
 mtkmbs13n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Wed, 23 Dec 2026 14:07:20 +0800
From: Ryder Lee <ryder.lee@mediatek.com>
To: Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>
CC: <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	Sam Shih <sam.shih@mediatek.com>, Ryder Lee <ryder.lee@mediatek.com>
Subject: [PATCH] dt-bindings: watchdog: add MT7629 TOPRGU resets
Date: Tue, 22 Dec 2026 22:07:15 -0800
Message-ID: <6b1007058337bd9b7a8fb49567b6db6396472343.1798005764.git.ryder.lee@mediatek.com>
X-Mailer: git-send-email 2.45.2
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
X-MTK: N

Add the software reset lines of the MT7629 TOPRGU (watchdog), including
the connsys (WiFi) and connsys MCU resets.

Signed-off-by: Ryder Lee <ryder.lee@mediatek.com>
---
 include/dt-bindings/reset/mt7629-resets.h | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/include/dt-bindings/reset/mt7629-resets.h b/include/dt-bindings/reset/mt7629-resets.h
index 6bb85734f68d..828919eee298 100644
--- a/include/dt-bindings/reset/mt7629-resets.h
+++ b/include/dt-bindings/reset/mt7629-resets.h
@@ -53,6 +53,15 @@
 #define MT7629_PCIE0_USER_RST			30
 #define MT7629_PCIE0_PIPE_RST			31
 
+/* TOPRGU resets */
+#define MT7629_TOPRGU_INFRA_SW_RST		0
+#define MT7629_TOPRGU_ETHDMA_SW_RST		1
+#define MT7629_TOPRGU_DDRPHY_SW_RST		6
+#define MT7629_TOPRGU_INFRA_AO_SW_RST		8
+#define MT7629_TOPRGU_CONN_SW_RST		9
+#define MT7629_TOPRGU_APMIXED_SW_RST		10
+#define MT7629_TOPRGU_CONN_MCU_SW_RST		12
+
 /* SSUSB Subsystem resets */
 #define MT7629_SSUSB_PHY_PWR_RST		3
 #define MT7629_SSUSB_MAC_PWR_RST		4
-- 
2.45.2

