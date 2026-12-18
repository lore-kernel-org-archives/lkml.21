Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584227;
	b=2eGNnrmF8na0UTxJq2vLZlQzdV1CSEgoMR5I0IRxwLGToFDhCey8r8a3eGXp/8CtX01v
	 1S+++g/1lIiQhzZx+WBydcX1cgTs0nljDwawA/cXTDZ1Nag8S5LjUXgLWrNQsGkttWSa4
	 0798HdWNicTgSXGckJsl8IDVR91oUwH7qIeiPBcAlUvU90CzAYGs/qO0t9PLfpdv/PgmZ
	 caxwH4ji+OBVfNzG7mAVblvl4dwXRNv7BjmOxb9AN2VaraU8XbzMIozekbGp3CfkkxrBp
	 ziEzqhX13tFlEFg918VvuevhouXgRysiFHRy2zdHqhdE3h8Ck0jk4NiJMTtPZBkVE7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ee25iZ3xILet/nzPfEQz1yDJFlrb0ZcFbtokNpVDkLE=;
	b=thSiBnS+ojL+Rribueq15k34wYNQHXigDXAm+0iUpzUL5OoFTdNKfEwixVIJfjZo8TLl
	 nozwJW2GMPn3E2/QgFG+WyUpULvO7tJnL+lkzF5tiYfLFX16D1ZUOJgkU1ORIjjjDAUBT
	 Jr7CSyanyFRHL85cv0gceJ8VjyksxYjVc4aLhJ7Oe8NUwXiTt+0vGrtzCuzpP+oyQjsSz
	 /R+O8OMuJtvbgIxgDK8y+aJUE2c98jSZKdUBTtMEq9Ms1KUJ+10LwzeDftfeFbXFGkl/m
	 /PJEQz+Jd6IHr9pzSGvh9/wG2W+HuB9sVIn2Q2f+vOMoD15+Vq6VYVDpIa5bO5oVb+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=yN8RG6lk;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 956D460A5BDD
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:57:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 956D460A5BDD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=yN8RG6lk
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so1548644a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:57:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584226; x=1798189026; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ee25iZ3xILet/nzPfEQz1yDJFlrb0ZcFbtokNpVDkLE=;
        b=yN8RG6lkNcYolkhLxuuIjZQJlwwwzGCKwXEddlZ1MU5+S1vFyqan1L8h9057C3kbOH
         qVeZN0wQh74sheUsNp5lLiHjT/x4YG3yquV9scoLY5gTRoii5J+J54hZHeOjXtCtMxfl
         sgPLgDlRJQQPPEIMjQVMzGenkDvCAg/cNYAPES1RLdqDB/lRqbFpfi22aWHEA6DhBVC7
         u8cINMUyxWJbs3pTozxGHOe+LazefqAoc9uMv8LbxVVSsg4tL2eSTYAzLes70Ux+TEiy
         YwYktFVe7IfAi7iJGcFTMHw8AcO2y6xWjmpSABo3vij5nBNPQ9YEeNd0dLZAaXKeCkH5
         UYew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584226; x=1798189026;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ee25iZ3xILet/nzPfEQz1yDJFlrb0ZcFbtokNpVDkLE=;
        b=A8lIPvCbwQ/55WBi/wOv6AmfTAgNap+Kv/ZGjE4CtgbjLzpk6dYzioMSvz0vDTR3Py
         42i7hVqWfMdXJLTT2gip/4o/9ob6dExxPuCkFAUY5I3MT0NPrTT14dOeO0XaH8rv8VZm
         b6DHJ+KUotrccSH9bPM+phnb8a63ZIDpHF2K93EB44W+t48w5atMJlIO/hqu45GUxsSU
         4pO4zSFjAImFDdru2WyvNUaE1RyhkFGOzOXj7sEMEkiyYTSFX3/ucwWVJ8FLk2P4YWAA
         xdlW9NV+UR6i9kdo4wmgLlcx/YxeeEj0A91oVHpwHH/UaRGibV+fPlqLNKWUMaJKjt2/
         9xeg==
X-Forwarded-Encrypted: i=1; AL+hErFvogDoFHVarKnEC2loQ1DZ7xMDoO3T0IXfFTl1vBbTuzQ4WJPD8GizyLcJjvo6rIdBrP6f6xU3fuLriuM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3PsxpVHN8/yEjhwKnmJcK3qsZqh+G/dX5NfrRwhePzyxd3N8A
	41IDtyfVAB036jmsL7QvCIy4A4V/yeYlFeMVLMrnbJ6Ol3y8BG/sneUQHEJvqBB3W0E=
X-Gm-Gg: AZFdTZcwRicet5vpNu18CjM9KPqMbFlr6gRQTSPCaT6EUyPGwGdmxyDG1iZ9FlkC2LO
	kgb92sfMPNm/bBvhNCM2iZEj2mvVlqlbicf6kbqEGIsF/BpGPqFebHGIfrA4ZtwrJgiKYChNx2o
	f6p0S6XvRRmo3TBIAcTzoDWgY3Zv98i8oP+iLQQQdrC0Ra1tYAYmrqREa8ieg2RE7uxDS3pd85F
	DYySLs+7xYsQWo00Ig1OurVkG/gqkPhbMH1i/eOLzefPY05ohmTt+8agn1SlDMmaGVX/omVgzTV
	HVB3U27zA4d/IhpwaPnara3CrtDJbLharrurAW3Rw5xd/fTAsvfZ3WStICZ8jphr1qpXl3/2krd
	GOjH9aA8QFkXy3yABEJep2sWM8hs7iVp4czH364ePiaG6gi5MQT2aDJgf/xi7IkMzZMMcZWo5mS
	/+UBUHiStWHsBFeUnPBW/rjiyEhiuM2MNYM2FY9gx1k6o7TIA9CWgm7DWL394eBuVyDRsAVbIrG
	zxXFIE25qZKE9VHrkU0awlLsGHwtG3coNXrJ80SZ4U1UVCOn6spLdTp9SaMA+3pgyAT8HKpavVQ
	QltpPRPKgupUFKgpnb5eHh6CeA96gxB1j8dEXUW8zEAlZwQGpZVqfRMq0ZalV1tmJJIyywC9HLy
	b9Q26oOwzCVk2RBW5ga/zWeYH3v3SlFgrueA=
X-Received: by 2002:a05:6a20:e211:b0:426:5005:f8ca with SMTP id adf61e73a8af0-42b3f15d1aamr1557318637.0.1797584226043;
        Fri, 18 Dec 2026 00:57:06 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm8023304a12.26.2026.12.18.00.57.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:57:05 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 12/13] net: ftgmac100: Guard optional SCU reset and handle reset failure safely
Date: Fri, 18 Dec 2026 08:56:55 +0000
Message-ID: <20261218085656.3904602-13-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261218085656.3904602-1-william@wkennington.com>
References: <20261218085656.3904602-1-william@wkennington.com>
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

The SCU reset sequence in ftgmac100_reset_and_config_mac() slept
10-20 ms even when optional priv->rst was NULL, did not poll
reset_control_status() to confirm deassertion before resuming MAC MMIO
accesses, and dereferenced priv->netdev->phydev unconditionally. In
addition, if ftgmac100_reset_and_config_mac() failed in
__ftgmac100_reset(), the driver ignored the error and ran
ftgmac100_init_all() even while the MAC could still be held in SCU
reset.

Factor out ftgmac100_pulse_scu_reset(), returning immediately when
priv->rst is NULL or priv->mii_bus is present (an embedded MDIO bus
shares the MAC reset domain, whereas AST2600/AST2700 use separate MDIO
controllers) and polling reset_control_status() with
read_poll_timeout() (tolerating -ENOTSUPP/-EOPNOTSUPP). Guard
priv->netdev->phydev before checking interface mode, and track SCU reset
deassertion failure (priv->scu_reset_failed) separately from per-open
IRQ/NAPI quiescing (priv->hw_quiesced):
- Keep IRQ, NAPI, TX, and data-path MMIO disabled after reset failure
  and retain priv->scu_reset_failed across close until a subsequent
  ftgmac100_pulse_scu_reset() succeeds, guarding set_mac_addr,
  set_pauseparam, and teardown against MMIO on a reset-held block while
  holding priv->mii_bus->mdio_lock around open/reset MAC resets.
- In ftgmac100_adjust_link(), return early before updating cached state
  when phydev->link is set while carrier is off (avoiding resets or
  stale cached state during phylib's phy_link_down() cable-test
  transition), compare new_speed against priv->cur_speed, and on
  recovery restore carrier when the link is up and not under testing.

Fixes: 855944ce1cc4 ("ftgmac100: Add a reset task and use it for link changes")
Fixes: af350ee72e9d ("net: ftgmac100: Add optional reset control for RMII mode on Aspeed SoCs")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 162 +++++++++++++++++------
 1 file changed, 119 insertions(+), 43 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 33a8fd47cb086..d2a631808dc4c 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -15,6 +15,7 @@
 #include <linux/ethtool.h>
 #include <linux/interrupt.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 #include <linux/module.h>
 #include <linux/netdevice.h>
 #include <linux/of.h>
@@ -138,6 +139,8 @@ struct ftgmac100 {
 	bool opened;
 	bool need_mac_restart;
 	bool resetting;
+	bool scu_reset_failed;
+	bool hw_quiesced;
 	bool rx_vlan;
 	bool new_rx_vlan;
 	bool is_aspeed;
@@ -166,25 +169,59 @@ static int ftgmac100_reset_mac(struct ftgmac100 *priv, u32 maccr)
 	return -EIO;
 }
 
+static int ftgmac100_pulse_scu_reset(struct ftgmac100 *priv)
+{
+	int err, status;
+
+	/* Skip SCU reset when no reset line exists or when this MAC hosts
+	 * an embedded MDIO bus sharing the MAC reset domain.
+	 */
+	if (!priv->rst || priv->mii_bus)
+		return 0;
+
+	err = reset_control_assert(priv->rst);
+	if (err) {
+		dev_err(priv->dev, "Failed to assert mac reset (%d)\n", err);
+		return err;
+	}
+	usleep_range(10000, 20000);
+	err = reset_control_deassert(priv->rst);
+	if (err) {
+		priv->scu_reset_failed = true;
+		dev_err(priv->dev, "Failed to deassert mac reset (%d)\n", err);
+		return err;
+	}
+
+	err = read_poll_timeout(reset_control_status, status, status <= 0,
+				10, 1000, false, priv->rst);
+	if (err) {
+		priv->scu_reset_failed = true;
+		dev_err(priv->dev, "Timed out waiting for mac reset deassert\n");
+		return err;
+	}
+	if (status < 0 && status != -ENOTSUPP && status != -EOPNOTSUPP) {
+		priv->scu_reset_failed = true;
+		dev_err(priv->dev, "Failed to read mac reset status (%d)\n",
+			status);
+		return status;
+	}
+
+	priv->scu_reset_failed = false;
+	return 0;
+}
+
 static int ftgmac100_reset_and_config_mac(struct ftgmac100 *priv)
 {
 	u32 maccr = 0;
 
 	/* Aspeed RMII needs SCU reset to clear status */
-	if (priv->is_aspeed && priv->netdev->phydev->interface == PHY_INTERFACE_MODE_RMII) {
-		int err;
+	if (priv->scu_reset_failed ||
+	    (priv->is_aspeed && priv->netdev->phydev &&
+	     priv->netdev->phydev->interface == PHY_INTERFACE_MODE_RMII)) {
+		int err = ftgmac100_pulse_scu_reset(priv);
 
-		err = reset_control_assert(priv->rst);
-		if (err) {
-			dev_err(priv->dev, "Failed to reset mac (%d)\n", err);
-			return err;
-		}
-		usleep_range(10000, 20000);
-		err = reset_control_deassert(priv->rst);
-		if (err) {
-			dev_err(priv->dev, "Failed to deassert mac reset (%d)\n", err);
+		if (err)
 			return err;
-		}
 	}
 
 	switch (priv->cur_speed) {
@@ -270,7 +307,8 @@ static int ftgmac100_set_mac_addr(struct net_device *dev, void *p)
 
 	mutex_lock(&priv->reset_lock);
 	eth_commit_mac_addr_change(dev, p);
-	ftgmac100_write_mac_addr(priv, dev->dev_addr);
+	if (!priv->scu_reset_failed)
+		ftgmac100_write_mac_addr(priv, dev->dev_addr);
 	mutex_unlock(&priv->reset_lock);
 
 	return 0;
@@ -1245,7 +1283,8 @@ static int ftgmac100_set_pauseparam(struct net_device *netdev,
 		phy_set_asym_pause(phydev, pause->rx_pause, pause->tx_pause);
 
 	mutex_lock(&priv->reset_lock);
-	if (priv->opened && !(phydev && priv->aneg_pause))
+	if (priv->opened && !priv->scu_reset_failed &&
+	    !(phydev && priv->aneg_pause))
 		ftgmac100_config_pause(priv);
 	mutex_unlock(&priv->reset_lock);
 
@@ -1434,6 +1473,7 @@ static int ftgmac100_init_all(struct ftgmac100 *priv, bool ignore_alloc_err)
 static void __ftgmac100_reset(struct ftgmac100 *priv)
 {
 	struct net_device *netdev = priv->netdev;
+	bool was_quiesced;
 	int err;
 
 	lockdep_assert_held(&priv->reset_lock);
@@ -1447,39 +1487,56 @@ static void __ftgmac100_reset(struct ftgmac100 *priv)
 	if (priv->mii_bus)
 		mutex_lock(&priv->mii_bus->mdio_lock);
 
+	was_quiesced = priv->hw_quiesced;
+
 	/* Block concurrent set_rx_mode() during reset */
 	netif_addr_lock_bh(netdev);
 	priv->resetting = true;
 	netif_addr_unlock_bh(netdev);
 
-	/* Quiesce hardirqs first, then NAPI and TX */
-	disable_irq(netdev->irq);
-	netif_trans_update(netdev);
-	napi_disable(&priv->napi);
-	synchronize_net();
-	netif_tx_disable(netdev);
-
-	/* Mask and flush IER and clear any latched restart */
-	iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
-	ioread32(priv->base + FTGMAC100_OFFSET_IER);
-	priv->need_mac_restart = false;
+	if (!was_quiesced) {
+		/* Quiesce hardirqs first, then NAPI and TX */
+		disable_irq(netdev->irq);
+		netif_trans_update(netdev);
+		napi_disable(&priv->napi);
+		synchronize_net();
+		netif_tx_disable(netdev);
+
+		/* Mask and flush IER and stop MAC before reset */
+		iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
+		ioread32(priv->base + FTGMAC100_OFFSET_IER);
+		priv->need_mac_restart = false;
+		ftgmac100_stop_hw(priv);
+	}
 
-	/* Stop and reset the MAC */
-	ftgmac100_stop_hw(priv);
 	err = ftgmac100_reset_and_config_mac(priv);
+
+	/* Free all rx and tx buffers (host memory only) */
+	ftgmac100_free_buffers(priv);
+
 	if (err) {
-		/* Not much we can do ... it might come back... */
-		netdev_err(netdev, "attempting to continue...\n");
+		/* Keep IRQ, NAPI, TX, and data-path MMIO disabled */
+		netdev_err(netdev, "MAC reset failed (%d), disabling link\n",
+			   err);
+		priv->hw_quiesced = true;
+		netif_carrier_off(netdev);
+		goto bail;
 	}
 
-	/* Free all rx and tx buffers */
-	ftgmac100_free_buffers(priv);
+	priv->hw_quiesced = false;
 
 	/* Setup everything again and restart chip */
 	ftgmac100_init_all(priv, true);
+	if (was_quiesced &&
+	    (!netdev->phydev ||
+	     (netdev->phydev->link &&
+	      netdev->phydev->state == PHY_RUNNING &&
+	      !netif_testing(netdev))))
+		netif_carrier_on(netdev);
 	enable_irq(netdev->irq);
 
 	netdev_dbg(netdev, "Reset done !\n");
+bail:
 	if (priv->mii_bus)
 		mutex_unlock(&priv->mii_bus->mdio_lock);
 }
@@ -1512,6 +1569,13 @@ static void ftgmac100_adjust_link(struct net_device *netdev)
 	bool tx_pause, rx_pause;
 	int new_speed;
 
+	/* If phylib turned carrier off while phydev->link is still set
+	 * (e.g. phy_start_cable_test() -> phy_link_down()), leave cached
+	 * link state untouched and avoid resetting the MAC.
+	 */
+	if (phydev->link && !netif_carrier_ok(netdev))
+		return;
+
 	/* We store "no link" as speed 0 */
 	if (!phydev->link)
 		new_speed = 0;
@@ -1531,7 +1595,8 @@ static void ftgmac100_adjust_link(struct net_device *netdev)
 	}
 
 	/* Link hasn't changed, do nothing */
-	if (phydev->speed == priv->cur_speed &&
+	if ((!priv->hw_quiesced || !netif_carrier_ok(netdev)) &&
+	    new_speed == priv->cur_speed &&
 	    phydev->duplex == priv->cur_duplex &&
 	    rx_pause == priv->rx_pause &&
 	    tx_pause == priv->tx_pause) {
@@ -1552,6 +1617,8 @@ static void ftgmac100_adjust_link(struct net_device *netdev)
 
 	/* Link is down, do nothing else */
 	if (!new_speed) {
+		if (priv->hw_quiesced)
+			netif_carrier_off(netdev);
 		mutex_unlock(&priv->reset_lock);
 		return;
 	}
@@ -1636,22 +1703,26 @@ static void ftgmac100_teardown(struct ftgmac100 *priv)
 	netif_addr_unlock_bh(netdev);
 
 	free_irq(netdev->irq, netdev);
-	napi_disable(&priv->napi);
+	if (!priv->hw_quiesced)
+		napi_disable(&priv->napi);
 	netif_napi_del(&priv->napi);
 	netif_tx_disable(netdev);
 	priv->need_mac_restart = false;
 
 	/* disable and flush all interrupts before stopping MAC */
-	iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
-	ioread32(priv->base + FTGMAC100_OFFSET_IER);
-	if (priv->mii_bus)
-		mutex_lock(&priv->mii_bus->mdio_lock);
-	ftgmac100_stop_hw(priv);
-	ftgmac100_reset_mac(priv, 0);
-	if (netdev->addr_assign_type != NET_ADDR_RANDOM)
-		ftgmac100_write_mac_addr(priv, netdev->dev_addr);
-	if (priv->mii_bus)
-		mutex_unlock(&priv->mii_bus->mdio_lock);
+	if (!priv->hw_quiesced && !priv->scu_reset_failed) {
+		iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
+		ioread32(priv->base + FTGMAC100_OFFSET_IER);
+		if (priv->mii_bus)
+			mutex_lock(&priv->mii_bus->mdio_lock);
+		ftgmac100_stop_hw(priv);
+		ftgmac100_reset_mac(priv, 0);
+		if (netdev->addr_assign_type != NET_ADDR_RANDOM)
+			ftgmac100_write_mac_addr(priv, netdev->dev_addr);
+		if (priv->mii_bus)
+			mutex_unlock(&priv->mii_bus->mdio_lock);
+	}
+	priv->hw_quiesced = false;
 	ftgmac100_free_buffers(priv);
 	ftgmac100_free_rings(priv);
 	mutex_unlock(&priv->reset_lock);
@@ -1693,9 +1764,14 @@ static int ftgmac100_open(struct net_device *netdev)
 	}
 
 	/* Reset the hardware */
+	if (priv->mii_bus)
+		mutex_lock(&priv->mii_bus->mdio_lock);
 	err = ftgmac100_reset_and_config_mac(priv);
+	if (priv->mii_bus)
+		mutex_unlock(&priv->mii_bus->mdio_lock);
 	if (err)
 		goto err_hw;
+	priv->hw_quiesced = false;
 
 	/* Initialize NAPI */
 	netif_napi_add(netdev, &priv->napi, ftgmac100_poll);
-- 
2.98.0.rc1.299.g237ac43ce3-goog

