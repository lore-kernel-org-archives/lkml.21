Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908198;
	b=h4OUEV5Cwqi5dvqg4br0J5fgeEudFK0Obk6JDqIGdjUfoS7iGJtoZQuEjl251+N2NvD/
	 kEM6l1SYP17YkKF2gDveXg6VBflC8ZOmEO2Rl45vhJ0PphCM9yO27SvfZ+dA1ynVXMiGa
	 ouZZBgXq0S5uSn7nO5ekSL+Y1XMFWrGlVi11GzqfGfQPkxCM84eEXvuQOUTF2fLNXPmK5
	 cGGd7L35OzC3gjKf1agCLZ0Ka3w7xYs/BMQ2vN9x071WWgmthUasUwLyZK+nqsSbtfjuf
	 zsK7uatSqOLjR81JHiDZ44Ybdc0vPl0lKIvRWm+D+W04E4q1teyN/o2xUHmth47LIAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908198;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=S2BqcHot8SgYgrZ7IkVVG9bVyZpAi9nFwnEJWcXOXWU=;
	b=AqcgjvYiCF2lQ/YCtChX8fW4iMW07ooMR99uEkTTp8GD6aQ/Z8bzd5aqNNYVeB1MXUCb
	 wMegKH4k10U8bK1Pz0dkbcujeucXOE3UlNvxG+q72c4ZXHqkO1riyGtKz9Lgt+1KUmz7J
	 p3flM7SQ7DT9HzGbBcNx0ZBsgbu1q80adoFXWNaQ5KeYw2ZlelkX1vM7tisyYUxbZI4dc
	 DHDedOFwHkE2PEV3MRsjNul6k2c965JunmbpJaM0e/H35W2/7CrflKAzn1javDm08sEAj
	 RkFogf5egKDAe/hJWgliPdYR4VDQ4BfHWOnudGAUUj+3kDfVmN8jceAF0BG6l23MKmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=YPniQslf;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CCBC606A32E;
	Thu, 10 Dec 2026 13:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CCBC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=YPniQslf
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70772a80b;
	Thu, 10 Dec 2026 21:09:49 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: andrew@lunn.ch,
	netdev@vger.kernel.org
Cc: hkallweit1@gmail.com,
	linux@armlinux.org.uk,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	richardcochran@gmail.com,
	Divya.Koppera@microchip.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v2] net: phy: micrel: Unregister the shared PHC on last port removal
Date: Thu, 10 Dec 2026 21:09:48 +0800
Message-ID: <20261210130948.212574-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa26013086403a1kunm7f9b3b7d948db
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZShkZVkoeGRkaTEodQkxCQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=YPniQslfDTBFSRn3oTn9YVzHl7G7OdvhouQ47sRJUgbO0n0TDqYgCXUiKDoOKc05qoWiJZW42N/e+tWhhiEHeOhnatw8RL3xW0deSM2qxC21QZhK06WT8B8dDIndndxDL+hvKnLkBs3SLPATlBCoRFxOZPUM/T9gVKkKpR7dbBc=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=S2BqcHot8SgYgrZ7IkVVG9bVyZpAi9nFwnEJWcXOXWU=;
	h=date:mime-version:subject:message-id:from;

The first port registers the PHC, but its managed pin array goes away
when that port unbinds. The clock can also outlive the package data
when the last port leaves.

Keep the pins in the package and track the ports that completed
probe. Register the PHC on the first probe and unregister it on
the last remove. If the port used for MDIO access leaves earlier,
select another port under the same lock used by clock operations.

This issue was found by our static analysis tool under development.

Fixes: ece19502834d ("net: phy: micrel: 1588 support for LAN8814 phy")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
Built micrel.o on x86-64 with W=1. Not tested on hardware.

Changes in v2:
  - Pair the first probe with the last remove as suggested by Andrew.
  - Replace the member array and teardown flags with a port mask.
  - Use the package lock to serialize probe and remove.
  - Link to v1: https://lore.kernel.org/r/20261107-0d0c29e10a-net-micrel-lan8814-1@mail.sdu.edu.cn

 drivers/net/phy/micrel.c | 100 +++++++++++++++++++++++++++++++++++------------
 1 file changed, 74 insertions(+), 26 deletions(-)

diff --git a/drivers/net/phy/micrel.c b/drivers/net/phy/micrel.c
index ac3a12d0e088..d24d6be7fe45 100644
--- a/drivers/net/phy/micrel.c
+++ b/drivers/net/phy/micrel.c
@@ -412,10 +412,12 @@ struct kszphy_type {
 
 /* Shared structure between the PHYs of the same package. */
 struct lan8814_shared_priv {
+	/* MDIO addresses of successfully probed ports, under phy_package_lock(). */
+	unsigned long ports;
 	struct phy_device *phydev;
 	struct ptp_clock *ptp_clock;
 	struct ptp_clock_info ptp_clock_info;
-	struct ptp_pin_desc *pin_config;
+	struct ptp_pin_desc pin_config[LAN8814_PTP_GPIO_NUM];
 
 	/* Lock for ptp_clock */
 	struct mutex shared_lock;
@@ -3539,11 +3541,12 @@ static int lan8814_ptpci_gettime64(struct ptp_clock_info *ptpci,
 {
 	struct lan8814_shared_priv *shared = container_of(ptpci, struct lan8814_shared_priv,
 							  ptp_clock_info);
-	struct phy_device *phydev = shared->phydev;
+	struct phy_device *phydev;
 	u32 nano_seconds;
 	time64_t seconds;
 
 	mutex_lock(&shared->shared_lock);
+	phydev = shared->phydev;
 	lan8814_ptp_clock_get(phydev, &seconds, &nano_seconds);
 	mutex_unlock(&shared->shared_lock);
 	ts->tv_sec = seconds;
@@ -3557,9 +3560,10 @@ static int lan8814_ptpci_settime64(struct ptp_clock_info *ptpci,
 {
 	struct lan8814_shared_priv *shared = container_of(ptpci, struct lan8814_shared_priv,
 							  ptp_clock_info);
-	struct phy_device *phydev = shared->phydev;
+	struct phy_device *phydev;
 
 	mutex_lock(&shared->shared_lock);
+	phydev = shared->phydev;
 	lan8814_ptp_clock_set(phydev, ts->tv_sec, ts->tv_nsec);
 	mutex_unlock(&shared->shared_lock);
 
@@ -3739,9 +3743,10 @@ static int lan8814_ptpci_adjtime(struct ptp_clock_info *ptpci, s64 delta)
 {
 	struct lan8814_shared_priv *shared = container_of(ptpci, struct lan8814_shared_priv,
 							  ptp_clock_info);
-	struct phy_device *phydev = shared->phydev;
+	struct phy_device *phydev;
 
 	mutex_lock(&shared->shared_lock);
+	phydev = shared->phydev;
 	lan8814_ptp_clock_step(phydev, delta);
 	mutex_unlock(&shared->shared_lock);
 
@@ -3752,7 +3757,7 @@ static int lan8814_ptpci_adjfine(struct ptp_clock_info *ptpci, long scaled_ppm)
 {
 	struct lan8814_shared_priv *shared = container_of(ptpci, struct lan8814_shared_priv,
 							  ptp_clock_info);
-	struct phy_device *phydev = shared->phydev;
+	struct phy_device *phydev;
 	u16 kszphy_rate_adj_lo, kszphy_rate_adj_hi;
 	bool positive = true;
 	u32 kszphy_rate_adj;
@@ -3772,6 +3777,7 @@ static int lan8814_ptpci_adjfine(struct ptp_clock_info *ptpci, long scaled_ppm)
 		kszphy_rate_adj_hi |= PTP_CLOCK_RATE_ADJ_DIR_;
 
 	mutex_lock(&shared->shared_lock);
+	phydev = shared->phydev;
 	lanphy_write_page_reg(phydev, LAN8814_PAGE_COMMON_REGS, PTP_CLOCK_RATE_ADJ_HI,
 			      kszphy_rate_adj_hi);
 	lanphy_write_page_reg(phydev, LAN8814_PAGE_COMMON_REGS, PTP_CLOCK_RATE_ADJ_LO,
@@ -3875,13 +3881,14 @@ static int lan8814_ptp_perout(struct ptp_clock_info *ptpci,
 {
 	struct lan8814_shared_priv *shared = container_of(ptpci, struct lan8814_shared_priv,
 							  ptp_clock_info);
-	struct phy_device *phydev = shared->phydev;
+	struct phy_device *phydev;
 	struct timespec64 ts_on, ts_period;
 	s64 on_nsec, period_nsec;
 	int pulse_width;
 	int pin, event;
 
 	mutex_lock(&shared->shared_lock);
+	phydev = shared->phydev;
 	event = rq->perout.index;
 	pin = ptp_find_pin(shared->ptp_clock, PTP_PF_PEROUT, event);
 	if (pin < 0 || pin >= LAN8814_PTP_PEROUT_NUM) {
@@ -4047,7 +4054,7 @@ static int lan8814_ptp_extts(struct ptp_clock_info *ptpci,
 {
 	struct lan8814_shared_priv *shared = container_of(ptpci, struct lan8814_shared_priv,
 							  ptp_clock_info);
-	struct phy_device *phydev = shared->phydev;
+	struct phy_device *phydev;
 	int pin;
 
 	pin = ptp_find_pin(shared->ptp_clock, PTP_PF_EXTTS,
@@ -4056,6 +4063,7 @@ static int lan8814_ptp_extts(struct ptp_clock_info *ptpci,
 		return -EINVAL;
 
 	mutex_lock(&shared->shared_lock);
+	phydev = shared->phydev;
 	if (on)
 		lan8814_ptp_extts_on(phydev, pin, rq->extts.flags);
 	else
@@ -4569,11 +4577,6 @@ static int __lan8814_ptp_probe_once(struct phy_device *phydev, char *pin_name,
 	/* Initialise shared lock for clock*/
 	mutex_init(&shared->shared_lock);
 
-	shared->pin_config = devm_kmalloc_objs(&phydev->mdio.dev,
-					       *shared->pin_config, gpios);
-	if (!shared->pin_config)
-		return -ENOMEM;
-
 	for (int i = 0; i < gpios; i++) {
 		struct ptp_pin_desc *ptp_pin = &shared->pin_config[i];
 
@@ -4610,6 +4613,7 @@ static int __lan8814_ptp_probe_once(struct phy_device *phydev, char *pin_name,
 	if (IS_ERR(shared->ptp_clock)) {
 		phydev_err(phydev, "ptp_clock_register failed %pe\n",
 			   shared->ptp_clock);
+		shared->ptp_clock = NULL;
 		return -EINVAL;
 	}
 
@@ -4742,8 +4746,36 @@ static void lan8814_update_meas_time(struct phy_device *phydev)
 			       LAN8814_PD_CONTROLS_PD_MEAS_TIME_VAL);
 }
 
+static void lan8814_remove(struct phy_device *phydev)
+{
+	struct lan8814_shared_priv *shared;
+
+	/* LAN8832 skips package setup. */
+	if (!phydev->shared)
+		return;
+
+	shared = phy_package_get_priv(phydev);
+	phy_package_lock(phydev);
+	shared->ports &= ~BIT(phydev->mdio.addr);
+	if (!shared->ports) {
+		/* Unregister can call back into the clock operations. */
+		if (shared->ptp_clock)
+			ptp_clock_unregister(shared->ptp_clock);
+		shared->ptp_clock = NULL;
+		shared->phydev = NULL;
+	} else if (shared->phydev == phydev) {
+		/* All ports can access the common registers. */
+		mutex_lock(&shared->shared_lock);
+		shared->phydev = mdiobus_get_phy(phydev->mdio.bus,
+						 __ffs(shared->ports));
+		mutex_unlock(&shared->shared_lock);
+	}
+	phy_package_unlock(phydev);
+}
+
 static int lan8814_probe(struct phy_device *phydev)
 {
+	struct lan8814_shared_priv *shared;
 	const struct kszphy_type *type = phydev->drv->driver_data;
 	struct kszphy_priv *priv;
 	u16 addr;
@@ -4762,9 +4794,14 @@ static int lan8814_probe(struct phy_device *phydev)
 	/* Strap-in value for PHY address, below register read gives starting
 	 * phy address value
 	 */
-	addr = lanphy_read_page_reg(phydev, LAN8814_PAGE_COMMON_REGS, 0) & 0x1F;
-	devm_phy_package_join(&phydev->mdio.dev, phydev,
-			      addr, sizeof(struct lan8814_shared_priv));
+	err = lanphy_read_page_reg(phydev, LAN8814_PAGE_COMMON_REGS, 0);
+	if (err < 0)
+		return err;
+	addr = err & 0x1f;
+	err = devm_phy_package_join(&phydev->mdio.dev, phydev, addr,
+				    sizeof(*shared));
+	if (err)
+		return err;
 
 	/* There are lan8814 SKUs that don't support PTP. Make sure that for
 	 * those skus no PTP device is created. Here we check if the SKU
@@ -4778,15 +4815,19 @@ static int lan8814_probe(struct phy_device *phydev)
 	priv->is_ptp_available = err == LAN8814_REV_LAN8814 ||
 				 err == LAN8814_REV_LAN8818;
 
-	if (phy_package_probe_once(phydev)) {
+	shared = phy_package_get_priv(phydev);
+	phy_package_lock(phydev);
+	err = 0;
+	if (!shared->ports) {
 		err = lan8814_release_coma_mode(phydev);
-		if (err)
-			return err;
-
-		err = lan8814_ptp_probe_once(phydev);
-		if (err)
-			return err;
+		if (!err)
+			err = lan8814_ptp_probe_once(phydev);
 	}
+	if (!err)
+		shared->ports |= BIT(phydev->mdio.addr);
+	phy_package_unlock(phydev);
+	if (err)
+		return err;
 
 	lan8814_ptp_init(phydev);
 
@@ -6155,6 +6196,7 @@ static int lan8842_ptp_probe_once(struct phy_device *phydev)
 
 static int lan8842_probe(struct phy_device *phydev)
 {
+	struct lan8814_shared_priv *shared;
 	struct lan8842_priv *priv;
 	int addr;
 	int ret;
@@ -6210,11 +6252,15 @@ static int lan8842_probe(struct phy_device *phydev)
 	if (ret)
 		return ret;
 
-	if (phy_package_init_once(phydev)) {
+	shared = phy_package_get_priv(phydev);
+	phy_package_lock(phydev);
+	if (!shared->ports)
 		ret = lan8842_ptp_probe_once(phydev);
-		if (ret)
-			return ret;
-	}
+	if (!ret)
+		shared->ports |= BIT(phydev->mdio.addr);
+	phy_package_unlock(phydev);
+	if (ret)
+		return ret;
 
 	lan8814_ptp_init(phydev);
 
@@ -6952,6 +6998,7 @@ static struct phy_driver ksphy_driver[] = {
 	.config_init	= lan8814_config_init,
 	.driver_data	= &lan8814_type,
 	.probe		= lan8814_probe,
+	.remove		= lan8814_remove,
 	.soft_reset	= genphy_soft_reset,
 	.read_status	= ksz9031_read_status,
 	.get_sset_count	= kszphy_get_sset_count,
@@ -7003,6 +7050,7 @@ static struct phy_driver ksphy_driver[] = {
 	.flags		= PHY_POLL_CABLE_TEST,
 	.driver_data	= &lan8814_type,
 	.probe		= lan8842_probe,
+	.remove		= lan8814_remove,
 	.config_init	= lan8842_config_init,
 	.config_intr	= lan8842_config_intr,
 	.inband_caps	= lan8842_inband_caps,

base-commit: b297340771f71d758b5106dddfdcf7e19a21e6a0
