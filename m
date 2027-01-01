Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798794816;
	b=c3JqMdDaYY2qtSmQnGhYSrlO/9Fevr8AIbJN9dAc68QFJWa4d2NYJm7jh8yTZnT0+Klu
	 1UGgVsTEEv6U45WHU0MM4oIdkDG8OAhYDyUEjudXjoiZnLD7N82rDEEinmrRdOv2/rqrm
	 /augmAuzFVUmiFLZMUes9c6WVUjwtWTVluPrhZtX5RwQH41PAxKxR1xgnnHppqgHy17pU
	 iFz6I/4bmSjSulT7nygC0WMxwDFKwBBYxn1bgJbf+41ZcxMd6rBcKqgIFcyZDBym7qepL
	 N6fIdBMcRYeLG1pgiinN6S6pdYCnksXFEPIRYQ03NBf5pDs2FYyjmVw2KZ4PPiuMs2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798794816;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=AerX0jYNGnVXCmt8b1CvA2rwXCVflC/v4cKG6ID+utc=;
	b=S8H6GrcS2NPXCGUkElkWcBENai/8NYxaC3m5n34MjSae1mYiuqBt4uTlA/CHjUi/u669
	 aC7wtqpiAq2cbbX8/G07rBNpVPOpH9mnbsArEz0b54aa5MwBT9Q/l17p33FYSvAHO40Je
	 PbBaWQ/mNFqTAH+L/tRSmZPxJppeGEX+OLlOTSa6iERbycPeC5N49C1m6A8fyZCkISYSL
	 4LbjgiHzQ5qG9kmh+hXefOjFPFa128gt2bAGx3l+UhTGvVlbC+EXHLJ8gPxfrsSImPFnG
	 K6EwZvO9RvPqPwnMMJCXBC7VFLD0nFTs4uHWYE8hIUs7YvOMCxOWtlZGMvWhobs157w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=AbUh47po;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DC0AB606A685;
	Fri,  1 Jan 2027 09:13:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC0AB606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=AbUh47po
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=AerX0jYNGnVXCmt8b1CvA2rwXCVflC/v4cKG6ID+utc=;
	b=AbUh47poX7tHuZEpnBqU9etlv7Cg2DmLpOlAPwH1QpMkpKV68QQRGmkbGJa6AW
	S809TwQG9lRUHLZlUck49JbxvQ5zVCrJUcWefJ7K2q4Lvpa19dTo84VY21cZ0DRn
	LPBhhYBySQpK2j3jZMMMaLcEnavRKZL5Wg8+IGvWE7ZPw=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgB3bRg4bjdrDAKWAA--.56455S2;
	Fri, 01 Jan 2027 17:13:28 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.96.199])
	by mtasvr (Coremail) with SMTP id _____wCXn18lbjdrkH8uAQ--.9702S4;
	Fri, 01 Jan 2027 17:13:28 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Florian Fainelli <florian.fainelli@broadcom.com>,
 Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Richard Cochran <richardcochran@gmail.com>
Cc:
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
 Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 [PATCH net v2] net: phy: bcm-phy-ptp: avoid deadlock when cancelling pin_work
Date: Fri, 01 Jan 2027 17:13:04 +0800
Message-ID: <179879478468.8468.2245656996410388027@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bw4BCgB3bRg4bjdrDAKWAA--.56455S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxuFyxZrWDXw1xJF1DAr4ktFb_yoW3XF17pa
	9Iy3s5JrW8tFWjqFsxJFW0vFyrKws2gF13t3WDAw42qrZFkr1UZry0vFy0gr1DXrWDCrWa
	k3yjqFy7Z3W8ArDanT9S1TB71UUUUjJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBFb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwA2z4x0Y4vE
	x4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq3wAaw2AFwI0_JF
	0_Jw1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF
	0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r4xMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7AKxVWUtVW8ZwCY02Av
	z4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8ErcxFaVAv8VW8CwCFx2IqxVCFs4IE7x
	kEbVWUJVW8JwCFI7km07C267AKxVWUAVWUtwC20s026c02F40E14v26r1j6r18MI8I3I0E
	7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcV
	C0I7IYx2IY67AKxVW8JVW5JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF
	04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7
	CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jlXd8UUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQYTCGs2dWcTQgAAsC

bcm_ptp_enable() acquires priv->mutex across bcm_ptp_perout_locked() and
bcm_ptp_extts_locked(), both of which call cancel_delayed_work_sync() on
priv->pin_work (directly and via bcm_ptp_cancel_func()).  Meanwhile,
both bcm_ptp_perout_work() and bcm_ptp_extts_work() acquire priv->mutex,
causing a deadlock whenever pin_work is cancelled or reconfigured while
the worker is running.

Introduce priv->pin_lock (initialized before ptp_clock_register() and
ordered before priv->mutex) to serialize bcm_ptp_enable() and
bcm_ptp_stop() so that bcm_ptp_enable() cannot observe pin_active ==
false and run INIT_DELAYED_WORK() on priv->pin_work while bcm_ptp_stop()
is still executing cancel_delayed_work_sync(&priv->pin_work).

In bcm_ptp_cancel_func(), acquire priv->mutex only around clearing
priv->pin_active and NSE_CTRL, then release priv->mutex before calling
cancel_delayed_work_sync(&priv->pin_work).  In bcm_ptp_perout() and
bcm_ptp_extts(), call bcm_ptp_cancel_func() before taking priv->mutex so
any prior pin_work is cancelled outside priv->mutex (when reconfiguring
an already-active pin, this also clears the NSE_SYNC_OUT_MASK,
NSE_SYNC1_FRAMESYNC, and NSE_CAPTURE_EN bits in NSE_CTRL before
reprogramming).

Found by code inspection and compile-tested only (no Broadcom BCM54210E
PHY hardware available).

Fixes: 7bfe91efd525 ("net: phy: Add support for 1PPS out and external timestamps")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Changes in v2:
- Drop the inaccurate re-arming race claim from the commit message and
  leave schedule_delayed_work() in bcm_ptp_perout_work() and
  bcm_ptp_extts_work() unchanged (cancel_delayed_work_sync() already
  handles self-requeuing work items).
- Clarify in the commit message and struct comment that priv->pin_lock
  serializes bcm_ptp_enable() and bcm_ptp_stop() (preventing
  INIT_DELAYED_WORK() from racing cancel_delayed_work_sync()), and
  initialize priv->pin_lock before ptp_clock_register().
- Document that calling bcm_ptp_cancel_func() during reconfiguration
  clears NSE_CTRL bits before reprogramming.
- Pre-existing unrelated issues in bcm-phy-ptp.c (missing
  ptp_clock_unregister() teardown, MDIO error checking, probe ordering of
  existing fields) are left out of scope for this focused deadlock fix.
- Add the 'net' target tree prefix and compile-testing note.
- Link to v1: https://lore.kernel.org/r/179789704100.243262.15951449193832806242@whu.edu.cn

 drivers/net/phy/bcm-phy-ptp.c | 54 +++++++++++++++++++++++------------
 1 file changed, 35 insertions(+), 19 deletions(-)

diff --git a/drivers/net/phy/bcm-phy-ptp.c b/drivers/net/phy/bcm-phy-ptp.c
index 443917c9d..b3a1e084b 100644
--- a/drivers/net/phy/bcm-phy-ptp.c
+++ b/drivers/net/phy/bcm-phy-ptp.c
@@ -133,6 +133,8 @@ struct bcm_ptp_private {
 	struct ptp_clock_info ptp_info;
 	struct ptp_pin_desc pin;
 	struct mutex mutex;
+	/* Serializes bcm_ptp_enable() and bcm_ptp_stop() (taken before mutex) */
+	struct mutex pin_lock;
 	struct sk_buff_head tx_queue;
 	int tx_type;
 	bool hwts_rx;
@@ -519,16 +521,21 @@ static long bcm_ptp_do_aux_work(struct ptp_clock_info *info)
 
 static int bcm_ptp_cancel_func(struct bcm_ptp_private *priv)
 {
-	if (!priv->pin_active)
-		return 0;
+	bool active;
 
-	priv->pin_active = false;
+	mutex_lock(&priv->mutex);
+	active = priv->pin_active;
+	if (active) {
+		priv->pin_active = false;
 
-	priv->nse_ctrl &= ~(NSE_SYNC_OUT_MASK | NSE_SYNC1_FRAMESYNC |
-			    NSE_CAPTURE_EN);
-	bcm_phy_write_exp(priv->phydev, NSE_CTRL, priv->nse_ctrl);
+		priv->nse_ctrl &= ~(NSE_SYNC_OUT_MASK | NSE_SYNC1_FRAMESYNC |
+				    NSE_CAPTURE_EN);
+		bcm_phy_write_exp(priv->phydev, NSE_CTRL, priv->nse_ctrl);
+	}
+	mutex_unlock(&priv->mutex);
 
-	cancel_delayed_work_sync(&priv->pin_work);
+	if (active)
+		cancel_delayed_work_sync(&priv->pin_work);
 
 	return 0;
 }
@@ -581,8 +588,8 @@ static void bcm_ptp_perout_work(struct work_struct *pin_work)
 	schedule_delayed_work(&priv->pin_work, nsecs_to_jiffies(next));
 }
 
-static int bcm_ptp_perout_locked(struct bcm_ptp_private *priv,
-				 struct ptp_perout_request *req, int on)
+static int bcm_ptp_perout(struct bcm_ptp_private *priv,
+			  struct ptp_perout_request *req, int on)
 {
 	struct phy_device *phydev = priv->phydev;
 	u64 period, pulse;
@@ -608,6 +615,10 @@ static int bcm_ptp_perout_locked(struct bcm_ptp_private *priv,
 	if (!pulse || pulse > period || pulse > BCM_MAX_PULSE_8NS)
 		return -EINVAL;
 
+	bcm_ptp_cancel_func(priv);
+
+	mutex_lock(&priv->mutex);
+
 	bcm_phy_write_exp(phydev, SYNC_OUT_0, period);
 
 	val = ((pulse & 0x3) << 14) | ((period >> 16) & 0x3fff);
@@ -616,13 +627,12 @@ static int bcm_ptp_perout_locked(struct bcm_ptp_private *priv,
 	val = ((pulse >> 2) & 0x7f) | (pulse << 7);
 	bcm_phy_write_exp(phydev, SYNC_OUT_2, val);
 
-	if (priv->pin_active)
-		cancel_delayed_work_sync(&priv->pin_work);
-
 	priv->pin_active = true;
 	INIT_DELAYED_WORK(&priv->pin_work, bcm_ptp_perout_work);
 	schedule_delayed_work(&priv->pin_work, 0);
 
+	mutex_unlock(&priv->mutex);
+
 	return 0;
 }
 
@@ -659,15 +669,16 @@ static void bcm_ptp_extts_work(struct work_struct *pin_work)
 	schedule_delayed_work(&priv->pin_work, HZ / 4);
 }
 
-static int bcm_ptp_extts_locked(struct bcm_ptp_private *priv, int on)
+static int bcm_ptp_extts(struct bcm_ptp_private *priv, int on)
 {
 	struct phy_device *phydev = priv->phydev;
 
 	if (!on)
 		return bcm_ptp_cancel_func(priv);
 
-	if (priv->pin_active)
-		cancel_delayed_work_sync(&priv->pin_work);
+	bcm_ptp_cancel_func(priv);
+
+	mutex_lock(&priv->mutex);
 
 	bcm_ptp_framesync_disable(phydev, priv->nse_ctrl);
 
@@ -679,6 +690,8 @@ static int bcm_ptp_extts_locked(struct bcm_ptp_private *priv, int on)
 	INIT_DELAYED_WORK(&priv->pin_work, bcm_ptp_extts_work);
 	schedule_delayed_work(&priv->pin_work, 0);
 
+	mutex_unlock(&priv->mutex);
+
 	return 0;
 }
 
@@ -688,23 +701,23 @@ static int bcm_ptp_enable(struct ptp_clock_info *info,
 	struct bcm_ptp_private *priv = ptp2priv(info);
 	int err = -EBUSY;
 
-	mutex_lock(&priv->mutex);
+	mutex_lock(&priv->pin_lock);
 
 	switch (rq->type) {
 	case PTP_CLK_REQ_PEROUT:
 		if (priv->pin.func == PTP_PF_PEROUT)
-			err = bcm_ptp_perout_locked(priv, &rq->perout, on);
+			err = bcm_ptp_perout(priv, &rq->perout, on);
 		break;
 	case PTP_CLK_REQ_EXTTS:
 		if (priv->pin.func == PTP_PF_EXTTS)
-			err = bcm_ptp_extts_locked(priv, on);
+			err = bcm_ptp_extts(priv, on);
 		break;
 	default:
 		err = -EOPNOTSUPP;
 		break;
 	}
 
-	mutex_unlock(&priv->mutex);
+	mutex_unlock(&priv->pin_lock);
 
 	return err;
 }
@@ -876,7 +889,9 @@ static int bcm_ptp_ts_info(struct mii_timestamper *mii_ts,
 void bcm_ptp_stop(struct bcm_ptp_private *priv)
 {
 	ptp_cancel_worker_sync(priv->ptp_clock);
+	mutex_lock(&priv->pin_lock);
 	bcm_ptp_cancel_func(priv);
+	mutex_unlock(&priv->pin_lock);
 }
 EXPORT_SYMBOL_GPL(bcm_ptp_stop);
 
@@ -935,6 +950,7 @@ struct bcm_ptp_private *bcm_ptp_probe(struct phy_device *phydev)
 
 	priv->ptp_info = bcm_ptp_clock_info;
 
+	mutex_init(&priv->pin_lock);
 	snprintf(priv->pin.name, sizeof(priv->pin.name), "SYNC_OUT");
 	priv->ptp_info.pin_config = &priv->pin;
 

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

