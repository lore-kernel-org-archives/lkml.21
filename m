Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797213571;
	b=eqsAFrOaXEXblbopPS5PubiPuIA5/qT6YWs3uCNgfwID/1CMtABB/8Rd2sFW9qCHK/h+
	 rvrAhN8oMd8P010cyXGmmhF32oN0amojt3V52zbtpVWjENBcyYrEHZXle34V+wsYSUBXu
	 gs/2fA3J/UXgRPW0NFFw5j+PhcYXbo1R4Jj0CVQHHv69vUvkd7uzdkzq9DVRV4a5qSjFW
	 8jpPLH7cq5NWHeo1FaMxOSjRIJ0IFR6Gv3RoQqKkipA4rL6goNVqF7H/wtChqmJIt5HDh
	 zG3KJfIiTjvHfTeR9HXSibmUFxDRnAD0mPaltSx2mAuoQX+VvWlbP6tuRA+wtvXxWLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797213571;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=X0DAhMx1nq1vTvA56d8390nl3pMMU3Qs31ep530pO2g=;
	b=sdO335ur70Bp44YVrxx77bC+TGtAkIrt1aMaVseYfHhnkp8Yc9IJ0L6wTkTAsBUKcd0K
	 wpiAc8ytf3tPFoMdpP1F/QyEs4yZyNOPIcx+IOmwCZhbZ9+MifVmCgmhx4+DTBufbVW9T
	 ivc+wWfNtzOxZZ9lY1nZsXmAP6Q1qEJ1YxRnRqsuAxrIv8iXCKgRuMcb5tgm3WYyZFMla
	 wXg0VV4z/Srf92WCih1Z+xLFwB0qOzyWx307kFypJdEOLXYVhgXAyrq3fS4yOEb+KNGqq
	 z9DJPJ4uvCvVRmgajYbuUqlgxWGfU37rVjNzScIXX8sRlHwxau+pH7RWRy53FufJHug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=airoha.com;
	spf=pass smtp.mailfrom=airoha.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Zgy5ukxG;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68555606A31D;
	Mon, 14 Dec 2026 01:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68555606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=airoha.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=airoha.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Zgy5ukxG
X-UUID: f7ffadfef76111f1a7aecdb2598be72c-20261214
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=X0DAhMx1nq1vTvA56d8390nl3pMMU3Qs31ep530pO2g=;
	b=Zgy5ukxGysg565SVgUhBc0D8esHrNDXX4UvR6baNM7lag1sqxv5yoJGZPaGnqKR57V0+oUz52+/y4MGyHRV0uJHhqGJBIZxqQ1IGWL9x+dzf/j1j7GH93M2Md60+09dDhsn2K/pl5KQE/qJCO2cCorsJ4GMy3GsrkZJZP9kdc8s=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:e1b5e14f-cd1f-454a-a5f2-f79873715001,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:976a6b2a-60c2-4bf4-abb7-45b02aa34aa7,B
	ulkID:nil,BulkQuantity:0,SF:102|160|836|865|888|898,TC:-5,Content:0|15|50|
	99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0
	,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: f7ffadfef76111f1a7aecdb2598be72c-20261214
Received: from mtkmbs13n1.mediatek.inc [(172.21.101.193)] by mailgw02.mediatek.com
	(envelope-from <ar702101@airoha.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 548118828; Mon, 14 Dec 2026 09:59:16 +0800
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 mtkmbs11n1.mediatek.inc (172.21.101.185) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 14 Dec 2026 09:59:15 +0800
Received: from mediatek.com (172.18.153.125) by mtkmbs11n1.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Mon, 14 Dec 2026 09:59:15 +0800
Received: by arhtenbupstream01.localdomain (Postfix, from userid 1007)
	id BDBED140DEF; Mon, 14 Dec 2026 09:59:15 +0800 (CST)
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
Subject: [PATCH net-next 0/2] net: phy: air_en8811h: add AN8811HB surge 5R option
Date: Mon, 14 Dec 2026 09:59:10 +0800
Message-ID: <20261214015912.4000720-1-weiting.lee@airoha.com>
X-Mailer: git-send-email 2.43.0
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

Add an optional "airoha,surge-5r" property for the AN8811HB PHY. When
the property is present, the 5R surge protection mode of the PHY is
enabled. The default behaviour is unchanged.

This patch series adds the devicetree binding documentation and the
driver support.

Weiting Lee (2):
  dt-bindings: net: airoha,en8811h: add AN8811HB and airoha,surge-5r
  net: phy: air_en8811h: add surge protection 5R option for AN8811HB

 .../bindings/net/airoha,en8811h.yaml          | 20 +++++++++++++++
 drivers/net/phy/air_en8811h.c                 | 25 +++++++++++++++++++
 2 files changed, 45 insertions(+)

-- 
2.43.0

