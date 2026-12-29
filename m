Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.82.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528665;
	b=EUKE8WB87Fh9pz0JRDJIoG1U9vAAfDWmBKLA81bcskz3SmBWHwlK3Q1GD7YEzxRdPW+X
	 ooWx6wD8nSvf2u/rvVUvtF6ZlmFNuZHWd/0rtOzY/aOFj+5GtIXm8S88d0zIF5lGHuVjO
	 rWCYaUF6/CS3C/ovz1e19FnvXM/Z8xMzud6oYbIT3jIDHbhkVNOzFbuE9hrY6DE17kJVm
	 kVjZzdglU1N9rDggg0AdgvxrAZW7acNhsKyJ+HtAGbS2aRTQJ6szcBTBQXaoW8Kph6CTH
	 HqTO/nohdO89mQoOYnyziiBZvdpK3LeTpSyJq5ufpC3uVNZW6cCQoh4uFmv4Wt5RXZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528665;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Report-Abuse:Feedback-ID:X-smtpcorp-track;
	bh=Pza52DNILz/KD4GXqJy75bO5stUI/+UBOmnB4nY0kRM=;
	b=hV9iwCW0G44cgeCYaKR58LC0ymWcCBcENDIAB5BPG9kOe2R14k7mYy5g3wpc0sqvFVB5
	 ZFmf1qMbWhUjYOFXevvrslHlBNtt/yN8QQaoJdUiXd3sC6es3V6EC7Y3m/kobp1vj49Vq
	 r5BvhihIkwiQz6nwYeU2BbULkVVgWzb5X4pA+8PPs3uUrqsn0mRmvO+TTuffr1RODRTNl
	 DiWFobZtJiMKcmKPzqlPDASNNsUnFZEvxZAaPJEO4D8o3R01SJxlMZSKlVH8/yzkSX+5I
	 9+Vko2bCzj2hYiGHKSbRA5j+ZhYXgLLOe6wbQ8JUTfAbUvYdPs7nQLhh4xa7nlqgBaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qwerdf.com;
	spf=pass smtp.mailfrom=em1458948.qwerdf.com;
	dkim=pass header.d=qwerdf.com header.i=@qwerdf.com header.a=rsa-sha256 header.s=s1458948 header.b=JJAUad0t;
	arc=none smtp.remote-ip=158.120.82.124
Received: from a4i636.smtp2go.com (a4i636.smtp2go.com [158.120.82.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23886606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23886606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=qwerdf.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1458948.qwerdf.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qwerdf.com header.i=@qwerdf.com header.a=rsa-sha256 header.s=s1458948 header.b=JJAUad0t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qwerdf.com;
 i=@qwerdf.com; q=dns/txt; s=s1458948; t=1798528658; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=Pza52DNILz/KD4GXqJy75bO5stUI/+UBOmnB4nY0kRM=;
 b=JJAUad0twursQvg1B5VIQv27PLU6b4VX9coLBsutg3lSe2BlbtZHfMfQtdCKy+LPWhNbL
 K/Ax2JoGuqraY9Nu23S1ddwSK0TA2X4drBuVnzWC5y76Wlm52rbYMkKih5V7M+BUKUWfcV9
 dwm4GqN6+MYmYNt1IyXHL5kGl4z7T/uAvXrB4D9zXATIfm4s2M9EU7oZZ2zbXW9rDABQGq7
 8he527HtxikA1u2nQJUBGTiOc2YCGZJ8y3COBtde0zH8gMkrWhZD21o7APWsIiIyUQIYAup
 bQcWDQ8INQa8fnzMk0v8znSUPAXfUBqDM1LLwcO7oLDeHvVdPcrCj8QS4CEQ==
Received: from [10.190.253.92] (helo=qwerdf.com)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <oss@qwerdf.com>)
	id 1xiRSa-AIkwcC8qW5A-KNRT;
	Tue, 29 Dec 2026 07:17:29 +0000
From: Xiaozhong Zhou <oss@qwerdf.com>
To: Daniel Golle <daniel@makrotopia.org>,
	Qingfang Deng <dqfext@gmail.com>,
	SkyLake Huang <SkyLake.Huang@mediatek.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Simon Horman <horms@kernel.org>,
	Aleksander Jan Bajkowski <olek2@wp.pl>,
	Benjamin Larsson <benjamin.larsson@genexis.eu>,
	"Chester A . Unal" <chester.a.unal@arinc9.com>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>
Subject: [PATCH net] Revert "net: phy: mediatek: enable interrupts on AN7581"
Date: Tue, 29 Dec 2026 07:17:13 +0000
Message-ID: <20261229071713.226007-1-oss@qwerdf.com>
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
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1458948m:1458948axAZ4Xe:1458948sk2gY__-A9
X-smtpcorp-track: 3Y-iftxIDF_z.55P9sa-CRyAi.OQfqJARbPh8

This reverts commit 2e229771543b2b20e1fe29da00df80c917469449.

That commit enabled interrupt handling on MTK_GPHY_ID_AN7581 assuming
internal switch PHY interrupts behave like MT7988. Unlike AN7581,
sibling PHYs EN7528 and AN7583 in mtk-ge-soc.c remain on polling.

Discovered in real use on a Nokia XG-040G-MD (Airoha AN7581) running
an OpenWrt-based Linux 7.4 kernel (with unmodified mtk-ge-soc.c and
unmodified mt7530 IRQ handling) and an out-of-tree OpenWrt device tree
declaring "airoha,en7581-switch" with interrupt-controller per
Documentation/devicetree/bindings/net/dsa/mediatek,mt7530.yaml
(mt7530-mmio with REGMAP_IRQ, GIC_SPI 31 / GICv3 INTID 63,
IRQ_TYPE_LEVEL_HIGH). Observed with the external lan1 PHY admin-down,
link-change interrupts on the internal gigabit ports (lan2-lan4) stall:
after link-down the interface retains carrier=1, and after link-up
(with the link partner at 1000Mb/s Full) the port stays stuck in
NO-CARRIER with 100% packet loss.

Reproducer and register observations on lan3 (gsw_phy3, interrupts =
<3>) with lan1 admin-down:
- Bring lan3 link down or up while monitoring /proc/interrupts and
  /sys/class/net/lan3/carrier: GICv3 INTID 63 does not increment and
  carrier does not update.
- MT7530_SYS_INT_EN (0x7008) reads 0x0000001c. MT7530_SYS_INT_STS
  (0x700c) persistently reads 0x00080000 at idle (bit 19, masked in
  0x7008 and unmapped in mt7530_irqs[]) and becomes 0x00080008 when
  port bit 3 latches during a lan3 link change.
- An explicit W1C write of 0x00080000 to 0x700c leaves bit 19 stuck at
  0x00080000 and does not prevent subsequent link-flap stalls.
- Reading port registers outside the 0x7000 system-control block
  (MT7530_PMSR_P(), MT753X_PMCR_P(), MT7530_PCR_P()) does not wake
  GICv3 INTID 63, whereas a single 32-bit CPU read of MT7530_SYS_CTRL
  (0x7000), MT7530_SYS_INT_EN (0x7008), or MT7530_SYS_INT_STS (0x700c)
  immediately delivers GICv3 INTID 63 and updates carrier (on 0x700c
  the read returns 0x00080008 before regmap_irq_thread() clears bit 3
  back to 0x00080000). That immediate delivery also rules out misrouted
  GIC_SPI 31 wiring or inverted IRQ polarity in DT.

Because MT7531_PHY_IAC (0x701c) sits in the same 0x7000 system-control
register block, periodic MDIO polling of another active external PHY on
the switch MDIO bus may mask this stall during casual testing, though
that interaction was not directly A/B tested.

Reverting in mtk-ge-soc.c is preferred over skipping mt7530_setup_irq()
for ID_EN7581 because existing device trees declare interrupt-controller
on the switch and per-PHY interrupts, which would cause
fwnode_mdiobus_phy_device_register() to hit -EPROBE_DEFER without an
irq_domain; mt7530.c also cannot suppress it via bus->irq[] because
fwnode_mdiobus_phy_device_register() overwrites phy->irq from the
per-PHY DT interrupts property. Since MTK_GPHY_ID_AN7581 is an
AN7581-internal PHY whose removed callbacks only defer IRQ management
to the parent switch IRQ controller, cleanly reverting it avoids adding
a new mt7530 quirk for a regression fix and lets phylib fall back to
PHY_POLL in phy_probe() (matching EN7528 and AN7583) while keeping
device trees intact until the switch IRQ delivery issue is understood.

Hardware validation on Nokia XG-040G-MD (same Linux 7.4 kernel) verified
PHY_POLL operation by removing the gsw_phy2-4 interrupts properties in
DT: lan2-lan4 attach with irq=POLL, GICv3 INTID 63 stays at 0, and lan3
recovers automatically across 3/3 consecutive link-down/link-up cycles
with 0% packet loss and unchanged load average (0.00). Dropping
.config_intr and .handle_interrupt produces the same runtime PHY_POLL
state: fwnode_irq_get() maps the virq, then
phy_probe()/phy_attach_direct() overrides phydev->irq to PHY_POLL
without calling phy_request_interrupt() or unmasking MT7530_SYS_INT_EN.
This driver-level revert itself has not been separately boot-tested on
the device.

Fixes: 2e229771543b ("net: phy: mediatek: enable interrupts on AN7581")
Cc: stable@vger.kernel.org
Signed-off-by: Xiaozhong Zhou <oss@qwerdf.com>
---
Notes:
- Coordination with net-next: Christian Marangi's pending v8 series
  splitting Airoha PHYs into drivers/net/phy/mediatek/airoha-ge-soc.c
  currently copies .config_intr and .handle_interrupt onto
  AIROHA_GPHY_ID_AN7581; Cc'ing Christian so v9 does not re-introduce
  them.

 drivers/net/phy/mediatek/mtk-ge-soc.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/net/phy/mediatek/mtk-ge-soc.c b/drivers/net/phy/mediatek/mtk-ge-soc.c
index 026ac20d..35d5a495 100644
--- a/drivers/net/phy/mediatek/mtk-ge-soc.c
+++ b/drivers/net/phy/mediatek/mtk-ge-soc.c
@@ -1572,8 +1572,6 @@ static struct phy_driver mtk_socphy_driver[] = {
 	{
 		PHY_ID_MATCH_EXACT(MTK_GPHY_ID_AN7581),
 		.name		= "Airoha AN7581 PHY",
-		.config_intr	= genphy_no_config_intr,
-		.handle_interrupt = genphy_handle_interrupt_no_ack,
 		.probe		= an7581_phy_probe,
 		.led_blink_set	= mt798x_phy_led_blink_set,
 		.led_brightness_set = mt798x_phy_led_brightness_set,
-- 
2.43.0

