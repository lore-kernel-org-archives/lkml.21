Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.75.44.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897048;
	b=K7pFnEWtSnt2HiB3xnSY6KT7WiDjFleTfuLCrxUKBMhewhoq6PeApKD1mDuYCiR2VpwE
	 9egJs1lpY1iAXbP+dlKepKXQrQKlOlIxrHJKWT/uXrkglnd/D34wFhdMuPlrvGOPtSWOZ
	 mZqTdmo+X/Ec3oysJWaAcBR7bGBmYWCrikQbv4QIzco9BSRgdFAWDdC1JxxbNV30TbqsV
	 tZ2Ravk7a1nqyAXzLhETtAVVAMBqrcngDwufaDILZ+h4JlRaVTfuz5jWO6EMD9g4rI11s
	 GpF7/EYNH4Qs1So8ncNrOJN7kQgsR69LAYxi/parakDJax2Q39nEtC9jljinRQy38JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897048;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=A2b/U0ViZLDZflnWy2zEfW5SRmUhNuF7sW9eKicwsK8=;
	b=vONVohg3K26/wL87+iZR/1e9b/11g0MXdnZaD3CI0J9FJDAPXGkxFfgMEE3EiDAbkNlS
	 3HSqmpYild0c040SBgwM85Ln4DYQhP07JI9dCaWEG8XqieQetw4FHjVdABJS6Q+wC/+d9
	 HlCO3+YUhhzZOcb2XD58jAOFcKXrdcZKE4Nactf4JFrT0bWrv90+6aTQosJoODo6cBFIt
	 nDEeKOTtcxfB/+Y+Sjsj/kYEGlpVscMVDMjWXbk4y2K5oqiRSnf8MvviuJ8uUvdprgTEL
	 H+ytT0dKRIjK4kFbh20paMIY90vTgYvp6h2tW5Q1GKB4PFSCRvqDLB6/CgjnM0papZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=oUf8YG85;
	arc=none smtp.remote-ip=13.75.44.102
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 630F8606A333;
	Mon, 21 Dec 2026 23:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 630F8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=oUf8YG85
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=A2b/U0ViZLDZflnWy2zEfW5SRmUhNuF7sW9eKicwsK8=;
	b=oUf8YG85ScSn0qoFWqe5KVQXRb1I2s+ml8BlCIY0MzYAlt7uRK++wfhIKjKfOf
	8+4cv1spzpAwA85HLLuLl9OW6WwH4M2IoXnVCsFMGwQtofgW7PO6tQwC0L1aegqP
	S3IYu/3wIRBPlalha4xhsZqp8fk1F/SKzaryzFebky1cE=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgB3rxpUuylr9OqLAA--.47954S2;
	Tue, 22 Dec 2026 07:50:44 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wDHyPxQuylrxXYzAQ--.20207S2;
	Tue, 22 Dec 2026 07:50:42 +0800 (CST)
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
 [PATCH] net: phy: bcm-phy-ptp: avoid deadlock when cancelling pin_work
Date: Tue, 22 Dec 2026 07:50:41 +0800
Message-ID: <179789704100.243262.15951449193832806242@whu.edu.cn>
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
X-CM-TRANSID:Bw4BCgB3rxpUuylr9OqLAA--.47954S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxuFyfXF4fZry8uw1fuF4DJwb_yoWxAryrpa
	9Iy3s5JrW8tF1qgFs8JF40vFyrKws2gF13t3WUAw13XrZFkr1UZr10vFy0grn7JryDCrWa
	k3yjqFy3Zw18ArDanT9S1TB71UUUUjJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBqb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2
	z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Cr1j6rxdM2kKe7AKxV
	WUAVWUtwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY
	07AIYIkI8VC2zVCFFI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VCjz48v1sIEY20_GF
	4lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxkF7I0En4kS14v26r1q6r43MxkI
	ecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74AGY7Cv6cx26r4xMxC20s026xCaFV
	Cjc4AY6r1j6r4UMxCIbckI1I0E14v26r126r1DMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2Iq
	xVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42
	IY6xIIjxv20xvE14v26r1I6r4UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY
	6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr1j6F4UJwCI42IY6I8E87
	Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZEXa7IUnuOJ7UUUUU==
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQUICGspRmUIbAAAsB

bcm_ptp_enable() acquires priv->mutex across bcm_ptp_perout_locked() and
bcm_ptp_extts_locked(), both of which call cancel_delayed_work_sync() on
priv->pin_work (directly and via bcm_ptp_cancel_func()). Meanwhile, both
bcm_ptp_perout_work() and bcm_ptp_extts_work() acquire priv->mutex,
causing a deadlock when cancelling or reconfiguring pin_work. Both
workers also re-armed priv->pin_work after releasing priv->mutex,
allowing concurrent cancellation to race with re-arming.

Introduce priv->pin_lock (ordered before priv->mutex) to serialize
bcm_ptp_enable() and bcm_ptp_stop(), move schedule_delayed_work() inside
priv->mutex in bcm_ptp_perout_work() and bcm_ptp_extts_work(), and
release priv->mutex before calling cancel_delayed_work_sync() in
bcm_ptp_cancel_func().

Fixes: 7bfe91efd525 ("net: phy: Add support for 1PPS out and external timestamps")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 drivers/net/phy/bcm-phy-ptp.c | 59 ++++++++++++++++++++++-------------
 1 file changed, 37 insertions(+), 22 deletions(-)

diff --git a/drivers/net/phy/bcm-phy-ptp.c b/drivers/net/phy/bcm-phy-ptp.c
index 443917c9d1bc..ce6d4299f003 100644
--- a/drivers/net/phy/bcm-phy-ptp.c
+++ b/drivers/net/phy/bcm-phy-ptp.c
@@ -133,6 +133,7 @@ struct bcm_ptp_private {
 	struct ptp_clock_info ptp_info;
 	struct ptp_pin_desc pin;
 	struct mutex mutex;
+	struct mutex pin_lock; /* Serializes pin config and pin_work cancel */
 	struct sk_buff_head tx_queue;
 	int tx_type;
 	bool hwts_rx;
@@ -519,16 +520,21 @@ static long bcm_ptp_do_aux_work(struct ptp_clock_info *info)
 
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
@@ -575,14 +581,14 @@ static void bcm_ptp_perout_work(struct work_struct *pin_work)
 	priv->nse_ctrl |= NSE_ONESHOT_EN;
 	bcm_ptp_framesync_restore(phydev, priv->nse_ctrl);
 
-	mutex_unlock(&priv->mutex);
-
 	next = next + NSEC_PER_MSEC;
 	schedule_delayed_work(&priv->pin_work, nsecs_to_jiffies(next));
+
+	mutex_unlock(&priv->mutex);
 }
 
-static int bcm_ptp_perout_locked(struct bcm_ptp_private *priv,
-				 struct ptp_perout_request *req, int on)
+static int bcm_ptp_perout(struct bcm_ptp_private *priv,
+			  struct ptp_perout_request *req, int on)
 {
 	struct phy_device *phydev = priv->phydev;
 	u64 period, pulse;
@@ -608,6 +614,10 @@ static int bcm_ptp_perout_locked(struct bcm_ptp_private *priv,
 	if (!pulse || pulse > period || pulse > BCM_MAX_PULSE_8NS)
 		return -EINVAL;
 
+	bcm_ptp_cancel_func(priv);
+
+	mutex_lock(&priv->mutex);
+
 	bcm_phy_write_exp(phydev, SYNC_OUT_0, period);
 
 	val = ((pulse & 0x3) << 14) | ((period >> 16) & 0x3fff);
@@ -616,13 +626,12 @@ static int bcm_ptp_perout_locked(struct bcm_ptp_private *priv,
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
 
@@ -655,19 +664,20 @@ static void bcm_ptp_extts_work(struct work_struct *pin_work)
 	ptp_clock_event(priv->ptp_clock, &event);
 
 out:
-	mutex_unlock(&priv->mutex);
 	schedule_delayed_work(&priv->pin_work, HZ / 4);
+	mutex_unlock(&priv->mutex);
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
 
@@ -679,6 +689,8 @@ static int bcm_ptp_extts_locked(struct bcm_ptp_private *priv, int on)
 	INIT_DELAYED_WORK(&priv->pin_work, bcm_ptp_extts_work);
 	schedule_delayed_work(&priv->pin_work, 0);
 
+	mutex_unlock(&priv->mutex);
+
 	return 0;
 }
 
@@ -688,23 +700,23 @@ static int bcm_ptp_enable(struct ptp_clock_info *info,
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
@@ -876,7 +888,9 @@ static int bcm_ptp_ts_info(struct mii_timestamper *mii_ts,
 void bcm_ptp_stop(struct bcm_ptp_private *priv)
 {
 	ptp_cancel_worker_sync(priv->ptp_clock);
+	mutex_lock(&priv->pin_lock);
 	bcm_ptp_cancel_func(priv);
+	mutex_unlock(&priv->pin_lock);
 }
 EXPORT_SYMBOL_GPL(bcm_ptp_stop);
 
@@ -906,6 +920,7 @@ static void bcm_ptp_init(struct bcm_ptp_private *priv)
 	priv->nse_ctrl = NSE_GMODE_EN;
 
 	mutex_init(&priv->mutex);
+	mutex_init(&priv->pin_lock);
 	skb_queue_head_init(&priv->tx_queue);
 
 	priv->mii_ts.rxtstamp = bcm_ptp_rxtstamp;

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

