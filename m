Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351268;
	b=R70h//90cjYFJyix7k91Epmn/4v04dtmYUb0wVv0dGd6q6LDpJk7WtlTkFb8lGpowjqT
	 9BlcdKvBcA1F8ZuYKCGQ087RP8DVCCAPZijCgfuC2jd7MxxVB/9P89FJvu3HdmebyFQjQ
	 TILuU+pXSMRPJRpa0HAzTzWFdlS3gdcYhe560/XT2kiQcmbbbPAcfymqHx/pCIxJY87y7
	 A6Kf5FJUuZKVGRZbBPNNl9Xr4FPn1L6+3WflqXlo2vxFwIWImSi56JVPGj5a7BLpxGRPo
	 ykKXHG2E5yJ2HAtFkOt07irL6wrlw/PFHjiYKxVWh0nh/A4srRZR3EqOuIDM7Fi8dyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351268;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=a29kNZVz1R+KWZgsR+HtKZit6xd9Wm8hxDu7odJtXr0=;
	b=AykFfqshHp6OIgY2eETYh4tzpNlVHWcQnUZHz7AmobCHyoAKX8kkfrsyAh3gzt0Ldt36
	 HHGCxQwBUZBFz6ES5kvZmZKUpZofdGBE7ohH3zbpIxhlwOwamZznFG4RObx6IXc4a51IM
	 oq7aj51nSSjy5XYBcHJBRb2DdB4oqwg7AXwIPxj3DHXlfmr3pvCJf976fqvzgvZ6KZKn6
	 8hMRmxfadDvP+cD2ygYfj69U1cBVyS9GUhwgqgbe2WLAxOMNZgBBbFU913C8LmA0q0w/G
	 G3eQ+NqZZa92inlDYCRScrFhF+++vMNYD55G+A9rOotpHbvrPmEmud2s6S0PSmI9WVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NwjIGruw;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A657606A322;
	Fri,  4 Dec 2026 02:27:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A657606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NwjIGruw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=a2
	9kNZVz1R+KWZgsR+HtKZit6xd9Wm8hxDu7odJtXr0=; b=NwjIGruwU3YVCgneWj
	/FIEFP8Vcra1PyQeCM8v8O5ezNoeMCH1X8AJrfooQWsC6pYsbEj20oPAcPFnBGTD
	0S0Wv0NCfFIGmtI1SAUnrz3DPhvf/y+up89nSB/F05ZLZ55w0SHX4lPenG42f4U0
	PN79z3+pzmR/YMmekyXrP7CfU=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3N8b7JBJrCPjtLw--.47070S2;
	Fri, 04 Dec 2026 10:27:08 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Pengpeng Hou <hppiscas@163.com>
Subject: [PATCH] wifi: mt76: use IS_REACHABLE(CONFIG_MTD) in mt76_get_of_data_from_mtd()
Date: Fri,  4 Dec 2026 10:27:05 +0800
Message-ID: <179635122516.74470.14840558483174822411@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wD3N8b7JBJrCPjtLw--.47070S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tF45tFyDJw4kCry5Cr4kJFb_yoW8Ar43pF
	WSkayUAr4xGr1kZa1kAan7Zay3Can5J34jgF15Gw18u34Fyw1rtF4Fva4UCr1Yqr1UC3Wa
	yFs8tr9rXF9Yva7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRZ0eDUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7hyncGsSJPyWTAAA3e

mt76 skips the MTD source for EEPROM data if MTD is modular, including
when the consuming driver is a module. A board describing its EEPROM in
an MTD partition then cannot use that lookup path.

Keep supporting deployed device trees with mediatek,mtd-eeprom. Use
IS_REACHABLE so built-in mt76 does not call into a module-only MTD
provider. Leave the other EEPROM sources and their lookup order alone.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 17f1de56df05 ("mt76: add common code shared between multiple chipsets")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Built eeprom.o on x86-64 with GCC 11.4 and W=1 (CONFIG_MT76_CORE=m,
CONFIG_MTD=m). No runtime or hardware test was performed.

 drivers/net/wireless/mediatek/mt76/eeprom.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/eeprom.c b/drivers/net/wireless/mediatek/mt76/eeprom.c
index 93552f6f7f34043559209a1770bcd9266ae1cf09..63a3d0d6ca948ff2dbe160c498885471023582b9 100644
--- a/drivers/net/wireless/mediatek/mt76/eeprom.c
+++ b/drivers/net/wireless/mediatek/mt76/eeprom.c
@@ -37,7 +37,7 @@ static int mt76_get_of_eeprom_data(struct mt76_dev *dev, void *eep, int len)
 
 int mt76_get_of_data_from_mtd(struct mt76_dev *dev, void *eep, int offset, int len)
 {
-#ifdef CONFIG_MTD
+#if IS_REACHABLE(CONFIG_MTD)
 	struct device_node *np = dev->dev->of_node;
 	struct mtd_info *mtd;
 	const __be32 *list;

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

