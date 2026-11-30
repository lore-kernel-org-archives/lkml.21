Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.208.142.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033871;
	b=pEeSvgSm9Pfx5T5+S9kaU0kllT6X59xylyY8HmcfYPtKk7kYFv1obPSeDbKFYFoLUyQ2
	 N4iIhQ7vr3JfWVushb/HmAVqI1q97mJwHjfDIT7LMIXIkDGUlf/v4CE+t6+ldtPN7WPDW
	 4wq7xnwzsGWoAv+EHevJl3OkkMNtk5LWhgH3p65pmQkYUyduyPKD2KlHKm3V9mIlaxfor
	 kiM29410Q9a9lPSzx43jvw554OGQQAp/Q2WuSM2rq7wcFKiebl8/pEqfb6QDq2a1Edbk8
	 YQ1ChQRa5IHg4kzPNK329n6Mbqms9zasVABLK1qvE46PIs6vMLQMAzfnRUfD++STqhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033871;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ffm5469gnwmQW+mkuNW1jsjlEB6Zt3Q8PiaJSDEbeiE=;
	b=S8HRLL71YUsYNDp4Ih+9pOtZVWyv1HSd6Hh97rZLdhtq1k1heTFDEb+fm7zzwwvLO6tN
	 Q5YZtbFFgdmircWawG0IC9rTulv9ptZ1CUGG9uTJSiYYlXkOgwjbcDIlharYTNN52o0RX
	 zhXG3q4U7EjQP6sQuvQMwtMt3mAji/XpHSGoCsyjVJQMWxXFJKVD+9G7bJGF0q2Ejp2qY
	 h9/84E8yzFItOkgCWBNXh/K3SPVqAk67TPTZ9u573NgD2F/iDdrtuOtAe3Ts6qp7cYBGg
	 WloZmeQOqPZnEGNARm/dS4aI8nYcDAAbG94bYS4iSOGJ6CjnfJAmutJgzkg08qcWtuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelriot.com;
	spf=pass smtp.mailfrom=kernelriot.com;
	dkim=pass header.d=kernelriot.com header.i=@kernelriot.com header.a=rsa-sha256 header.s=kr2026 header.b=1vUKEQqN;
	arc=none smtp.remote-ip=74.208.142.49
Received: from mail.kernelriot.com (mail.kernelriot.com [74.208.142.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F455606A686;
	Mon, 30 Nov 2026 10:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F455606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernelriot.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelriot.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernelriot.com header.i=@kernelriot.com header.a=rsa-sha256 header.s=kr2026 header.b=1vUKEQqN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernelriot.com;
	s=kr2026; t=1796033864;
	bh=CXsdDdrj65TStPEbjbPpQrw2LdL2nBN95t0YX7JO/4o=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:From;
	b=1vUKEQqNe+673k/ZQkxQtT/bja8asl3fiC5jSMJ5bVnhgOCqm44+E/s5zRUyS/rDB
	 SxK3+j3+WmUOVOJehBiD1Vq8GUaTtvbGVAb5r1bxzdAIqtg/82R8CyhfzfcrUpa0pS
	 aGDbnQtMDfTQHRH/iMirrB3LGHp6+W4NYuXVeFEbRO7d88aGPKx/O8YrIletCv1lAx
	 nxklbeBBTqcqE324FphM1/rF7Qj2ABC30xho+EMCsPi/q1DYN+260yCLtTnqmz/o5x
	 0ILqjr1dizPldHLWys4dXQ0wal4F3Wa9kDjP4kSXr4VoBgnxbcxcElzYXYMdbpAWjS
	 4mjcOqsZYYN0Q==
Received: by mail.kernelriot.com (Postfix, from userid 995)
	id 5F4D781B0F; Mon, 30 Nov 2026 10:17:44 +0000 (UTC)
From: Magnus Leatti <magnusleatti@kernelriot.com>
To: Yao Zi <me@ziyao.cc>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Sai Krishna <saikrishnag@marvell.com>,
	Giuseppe Nespolino <g.nespolino@gmail.com>,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v3 2/2] net: stmmac: dwmac-motorcomm: support Wake-on-LAN from S5
Date: Mon, 30 Nov 2026 07:17:00 -0300
Message-ID: <20261130101700.1715598-3-magnusleatti@kernelriot.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130101700.1715598-1-magnusleatti@kernelriot.com>
References: <20261130101700.1715598-1-magnusleatti@kernelriot.com>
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

"wol g" is accepted, but the chip sleeps right through magic packets
in S5: motorcomm_init() turns OOB WoL off and nothing turns it back on
at power-off.

Turns out the chip can just arm itself. Hit it with a reset, OOB WoL
comes right back on, and about 2-3 s later it has the PHY up, receiver
running, the eFuse address loaded into the first MAC filter, and PMT
ready for magic packets. Timed that from userspace without a driver
bound.

So on a power-off with "wol g": remove, reset, set WOL_CTRL_PKT_EN
again because the reset clears it, enable PME, D3hot.

Notes:

 - It wakes on the eFuse address, not the software one. Same as r8169.
 - Magic packets only. "wol u", reboot, kexec and interface down stop
   at the remove.
 - Hibernation that powers off through .shutdown arms too, and resume
   copes without a reset. Tried twice: woke on the packet, link back.
 - After a power loss (cable out and back in, BIOS set to stay off) it
   won't wake until the next clean shutdown. The vendor driver does
   the same, so that's the hardware.

Suggested-by: Yao Zi <me@ziyao.cc>
Signed-off-by: Magnus Leatti <magnusleatti@kernelriot.com>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Reviewed-by: Yao Zi <me@ziyao.cc>
Tested-by: Giuseppe Nespolino <g.nespolino@gmail.com>
---
 .../ethernet/stmicro/stmmac/dwmac-motorcomm.c | 36 ++++++++++++++++++-
 1 file changed, 35 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c
index 63ce2301a0f6..41e440ed141e 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c
@@ -12,6 +12,7 @@
 #include <linux/iopoll.h>
 #include <linux/module.h>
 #include <linux/pci.h>
+#include <linux/rtnetlink.h>
 #include <linux/slab.h>
 #include <linux/stmmac.h>
 
@@ -27,6 +28,9 @@
 #define EPHY_CTRL				0x1004
 /* Clearing this bit asserts resets for internal MDIO bus and PHY */
 #define  EPHY_MDIO_PHY_RESET			BIT(0)
+#define WOL_CTRL				0x100c
+/* Magic and remote wake-up packet enable */
+#define  WOL_CTRL_PKT_EN			BIT(1)
 #define OOB_WOL_CTRL				0x1010
 #define  OOB_WOL_CTRL_DIS			BIT(0)
 #define MGMT_INT_CTRL0				0x1100
@@ -363,6 +367,36 @@ static void motorcomm_remove(struct pci_dev *pdev)
 	stmmac_dvr_remove(&pdev->dev);
 }
 
+static void motorcomm_shutdown(struct pci_dev *pdev)
+{
+	struct net_device *ndev = dev_get_drvdata(&pdev->dev);
+	struct stmmac_priv *spriv = netdev_priv(ndev);
+	struct dwmac_motorcomm_priv *priv = spriv->plat->bsp_priv;
+	bool wake;
+	u32 reg;
+
+	/* Userspace is still running and may close the interface */
+	rtnl_lock();
+	wake = system_state == SYSTEM_POWER_OFF && netif_running(ndev) &&
+	       (spriv->wolopts & WAKE_MAGIC) && device_may_wakeup(&pdev->dev);
+	rtnl_unlock();
+
+	stmmac_dvr_remove(&pdev->dev);
+
+	if (!wake)
+		return;
+
+	/* Reset re-enables OOB WoL; left alone, chip arms itself (eFuse MAC) */
+	motorcomm_reset(priv);
+
+	reg = readl(priv->base + WOL_CTRL);
+	reg |= WOL_CTRL_PKT_EN;
+	writel(reg, priv->base + WOL_CTRL);
+
+	pci_wake_from_d3(pdev, true);
+	pci_set_power_state(pdev, PCI_D3hot);
+}
+
 static const struct pci_device_id dwmac_motorcomm_pci_id_table[] = {
 	{ PCI_DEVICE(PCI_VENDOR_ID_MOTORCOMM, 0x6801) },
 	{ },
@@ -374,7 +408,7 @@ static struct pci_driver dwmac_motorcomm_pci_driver = {
 	.id_table = dwmac_motorcomm_pci_id_table,
 	.probe = motorcomm_probe,
 	.remove = motorcomm_remove,
-	.shutdown = motorcomm_remove,
+	.shutdown = motorcomm_shutdown,
 	.driver = {
 		.pm = &stmmac_simple_pm_ops,
 	},
-- 
2.56.1

