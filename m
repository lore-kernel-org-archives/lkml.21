Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957329;
	b=RtuUaY+40cjy1lAdqDhqKqwxoZUMcz9gD2E6BjN3qyBRYkQt73fvcZX6K3i6Bta+B2m0
	 guTq2UFx14bGDkNqAxGqwkgeiqUeQm2M0oV0+mbMdBb+hPDQbIoOUz9C57dvm6Ba3S3iF
	 oWbK+ccPafH1jVLeERWaAoaIZ5DHGHdqU9tQ5butLUlfsCuztviWjubNnWL9LqYUZKbUD
	 wT6Psl1dess9/nF7UUS59VKnzKOtrNoow1toeoGNefymPR37uI/V55JV8fNwTTidDqxSu
	 Nc6nHZCtJNIBvwwQ9tN5awW2CqqM67dRB6GZTXL0smD7jX76zI7HYoVB5maIkDy53zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957329;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=oxiz9iLUruaH5BcOrh6ATUbk2cS7GIrLDQLQAI0m/BA=;
	b=4tOFqBNbOqyhUbozOwnQkE/APZgtcYuUbVls8Ym7Du8c276D3N9zWLS8855gS+9lGlK4
	 jhVwqWFE4DAkkMTjKpo30v7nhAmj+K/2oK7dJlEB4NgBsOpcDT3vyCrTO1fC5TyR+9ix3
	 y+qSmqx60hNniX2pbakmOf6ZHT8+BgGiDsIe+RGmHaNB+wFjC+jg18/MeG/NBvey4aA4y
	 iNI0/vnH8G8fD9w2UAD2HfbV+CEJ9/wMLtZr+8fXwpk0k5dbFtsHXzDM4CnLqZ7yOHnBJ
	 TWRh0NOk7syf5Cm33YmBfmS9V0BiC96s9rxnx7s4Wx1Twz/GJVJvK4Y6KSnxxfejgvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=ZzANYe9h;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8BBC606A31D;
	Fri, 11 Dec 2026 02:48:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8BBC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=ZzANYe9h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796957328; x=1828493328;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=6l4xY8T3op3PFkyQ/hfZzwrKI3l5SGGF67Oy1S/Lb8M=;
  b=ZzANYe9hMnd2+VOI8cHYTGxEdWmwGC7kHvQsM8TMbx4IqsSufgejYcER
   +q5vuKckFqDzuBhKKfWzrPadXv5Fb7vznrHA1rhvuQYmL0Mt5hurIBPIn
   X9dnD/cL37luz/K0yHAqnYrf6Z0yS2UEWvW0X4p42fC6JPwCv2tmsNafc
   wAYoGKVgPQU9fbrX5ctf+vETGHycrFdf7nuhKR4QvJ22wyYmtO0vhqkS2
   LABZb0w9XZuX84yCfUe9057ioTY7pBuWMU0D47q0Z5R3CUg8H+UsiUWYF
   xQXzGvTfTQuKhecmFNyr8VPH9kZWrZ+rNcJdE9RbzmoVN6qJQqA/9aY3Q
   g==;
X-CSE-ConnectionGUID: zSJ0x07MS7mGE3eRQrlq9A==
X-CSE-MsgGUID: yzRRGPdwQ/Ck1P5hrD7Z5w==
X-IronPort-AV: E=Sophos;i="6.29,91,1794898800"; 
   d="scan'208";a="234779388"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa6.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 10 Dec 2026 19:48:48 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.85.143) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Thu, 10 Dec 2026 19:48:47 -0700
Received: from pop-os.microchip.com (10.10.85.11) by chn-vm-ex01.mchp-main.com
 (10.10.85.143) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Thu, 10 Dec 2026 19:48:47 -0700
From: <Tristram.Ha@microchip.com>
To: Woojung Huh <woojung.huh@microchip.com>, Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>
CC: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, <UNGLinuxDriver@microchip.com>,
	<netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Tristram Ha
	<tristram.ha@microchip.com>
Subject: [PATCH net] net: dsa: microchip: Fix PHY interrupt issue during suspend
Date: Thu, 10 Dec 2026 18:50:12 -0800
Message-ID: <20261211025012.12739-1-Tristram.Ha@microchip.com>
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
Content-Transfer-Encoding: 8bit
Content-Type: text/plain

From: Tristram Ha <tristram.ha@microchip.com>

When interrupt is used and MDIO devices are declared in the device tree
the switch driver will enable PHY interrupt for link up/down indication.
During system suspend the PHY will be turned off and may trigger a link
down interrupt if it is connected.  However the core PHY driver will
skip interrupt processing during that state.  This causes the interrupt
to be unacknowledged and hang the system.  The switch driver needs to
acknowledge that interrupt when the port interrupt is turned off.

Fixes: 3fc87cb94f5f ("net: dsa: microchip: Add suspend/resume support to KSZ DSA driver")
Signed-off-by: Tristram Ha <tristram.ha@microchip.com>
---
 drivers/net/dsa/microchip/ksz_common.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/net/dsa/microchip/ksz_common.c b/drivers/net/dsa/microchip/ksz_common.c
index 78af51c182b9..25b830299b9d 100644
--- a/drivers/net/dsa/microchip/ksz_common.c
+++ b/drivers/net/dsa/microchip/ksz_common.c
@@ -2516,8 +2516,22 @@ void ksz_irq_bus_sync_unlock(struct irq_data *d)
 {
 	struct ksz_irq *kirq  = irq_data_get_irq_chip_data(d);
 	struct ksz_device *dev = kirq->dev;
-	int ret;
+	int port, ret;
+
+	port = (kirq->reg_mask & 0xf000) >> 12;
+	if (port > 0 && (kirq->reg_mask & 0xff) == REG_PORT_INT_MASK &&
+	    !(kirq->masked & BIT(PORT_SRC_PHY_INT))) {
+		u8 data;
 
+		/* Need to read PHY interrupt status to acknowledge the
+		 * PHY interrupt during suspend as the core PHY driver skips
+		 * the interrupt handling.
+		 */
+		ret = ksz_read8(dev, kirq->reg_status, &data);
+		if (!ret && (data & BIT(PORT_SRC_PHY_INT)))
+			ret = dev->ds->ops->phy_read(dev->ds, port - 1,
+						     MII_TPISTATUS);
+	}
 	ret = ksz_write8(dev, kirq->reg_mask, kirq->masked);
 	if (ret)
 		dev_err(dev->dev, "failed to change IRQ mask\n");
-- 
2.34.1

