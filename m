Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797901723;
	b=vYS7AGxenmHNcQJl4Ymzw3Bp33blsHBEkVdF9MP+Mah2BeNgFmdQ/J7ljLybHsAvwwjd
	 IRWGhBsi7xyZDPqs3UlGJR4BPoDErm44j7dN2mxsPbHoxhroRjLFNX54kfFSmVBQGFC8A
	 z1g3whTVuSXaPqg4OcY74MPliZSXJF15tJwylcR1vmt55f5GF2hTnIiMzCHEtWXErFJ0d
	 db0/Z2n8+VDIi1f/C8gmk//KMhIZeM57waQL8r7ZrREJjBHPVI/bHnalnfCdU3N06gMwV
	 RTBvF2FUjV/PtH2jZzo1LxTolm4csYQdYHj/jB0EG6EQ73funpLwwr2dPYmINKJ2q9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797901723;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=cLBpGBPF/ofMKxLBbRwsGYHbnnutvCfQX1PjX+aiwdo=;
	b=JGMvBly/9jmZjXkXFt9Mf2G+XOe68a3n/id06H4O8F6kSsBlffF8L38g+wsBZJ+nUdV3
	 CsWhUohT/oCRBWhVX3ssahOWQDZIUfbIVhivTm24+WOAuhlMxM6FT7RISuGlJrMCgrDmX
	 Zy4hRc7e4wSlIzA/6B2ZheBrQwBejNx2Dj1w0GF9g9PbMxhcgOnbQ5xBzmXrG9qD68bZ1
	 V5HLPQwSt3ekCyz+Da/z+vo8+372dJz+wOCoDe6CuDW0ZwUu5RVxfx+wJGfL65E27XV8Z
	 usZaFdH8eDmm+rOy5WwpZrRhLbwwsI+Cr4IP+JWYokhst/qWAdOSULVgp1lnrRfJXHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=WTodXwDs;
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0E0F7606A31A;
	Tue, 22 Dec 2026 01:08:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E0F7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=WTodXwDs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=cLBpGBPF/ofMKxLBbRwsGYHbnnutvCfQX1PjX+aiwdo=;
	b=WTodXwDskQxODt7LzJC1RiSI3Tolcc7KIcxN7seZRm3KfzMVNpSOC/E4dibWwT
	pmA0iNkH2qS83wF001GMK1LUAd8J2CSdqN/EVW58jAdy5S1zpr7a/bfY2XrQiB2v
	Ja/8x3FfEAo6quc7SEhAS9O5n+V3zTv5ydi0VsjpCoRHY=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgDXzBeUzSlr8gGMAA--.30565S2;
	Tue, 22 Dec 2026 09:08:36 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wCHQt2RzSlrPtkcAQ--.52718S2;
	Tue, 22 Dec 2026 09:08:34 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Rain River <rain.1986.08.12@gmail.com>, Zhu Yanjun <zyjzyj2000@gmail.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] forcedeth: call nv_disable_irq() outside np->lock in
 nv_set_loopback()
Date: Tue, 22 Dec 2026 09:08:33 +0800
Message-ID: <179790171360.243262.2506138150114285040@whu.edu.cn>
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
X-CM-TRANSID:Bw4BCgDXzBeUzSlr8gGMAA--.30565S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxur1UKw17uF4rKF48JFyUAwb_yoW5Ar4UpF
	48Ja4Fka48Xr95W3Z7Jw4vvFs8Aws2gry8Cr1Y9a4fZ345J34rJFyFyFWYvF4UtFWxXrnx
	tr4YyFySyF4kC3DanT9S1TB71UUUUj7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBSb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	126r1DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xS
	Y4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_Jrv_JF1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8Jr0_Cr1UMIIF0xvEx4A2js
	IEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvjxUf0edUUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgYJCGspRzULVAAEsu

nv_set_loopback() acquires np->lock with spin_lock_irqsave() and then
calls nv_disable_irq(), which calls disable_irq() -> synchronize_irq()
in atomic context with np->lock held. Meanwhile, the device interrupt
handlers (such as nv_nic_irq_rx()) acquire np->lock, causing a deadlock
if an interrupt is running concurrently on another CPU (as well as
sleeping in atomic context).

Move nv_disable_irq() before spin_lock_irqsave(&np->lock, flags) and
move nv_enable_irq() outside np->lock (including on the early-return
paths when loopback is already in the requested state), matching the
other configuration paths in this driver.

Fixes: e19df76a1113 ("net-forcedeth: Add internal loopback support for forcedeth NICs.")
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

 drivers/net/ethernet/nvidia/forcedeth.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/nvidia/forcedeth.c b/drivers/net/ethernet/nvidia/forcedeth.c
index f0218a0eab5c..e8e2aa34ddc4 100644
--- a/drivers/net/ethernet/nvidia/forcedeth.c
+++ b/drivers/net/ethernet/nvidia/forcedeth.c
@@ -4864,15 +4864,16 @@ static int nv_set_loopback(struct net_device *dev, netdev_features_t features)
 	u32 miicontrol;
 	int err, retval = 0;
 
+	nv_disable_irq(dev);
 	spin_lock_irqsave(&np->lock, flags);
 	miicontrol = mii_rw(dev, np->phyaddr, MII_BMCR, MII_READ);
 	if (features & NETIF_F_LOOPBACK) {
 		if (miicontrol & BMCR_LOOPBACK) {
 			spin_unlock_irqrestore(&np->lock, flags);
+			nv_enable_irq(dev);
 			netdev_info(dev, "Loopback already enabled\n");
 			return 0;
 		}
-		nv_disable_irq(dev);
 		/* Turn on loopback mode */
 		miicontrol |= BMCR_LOOPBACK | BMCR_FULLDPLX | BMCR_SPEED1000;
 		err = mii_rw(dev, np->phyaddr, MII_BMCR, miicontrol);
@@ -4895,19 +4896,17 @@ static int nv_set_loopback(struct net_device *dev, netdev_features_t features)
 	} else {
 		if (!(miicontrol & BMCR_LOOPBACK)) {
 			spin_unlock_irqrestore(&np->lock, flags);
+			nv_enable_irq(dev);
 			netdev_info(dev, "Loopback already disabled\n");
 			return 0;
 		}
-		nv_disable_irq(dev);
 		/* Turn off loopback */
 		spin_unlock_irqrestore(&np->lock, flags);
 		netdev_info(dev, "Internal PHY loopback mode disabled.\n");
 		phy_init(dev);
 	}
 	msleep(500);
-	spin_lock_irqsave(&np->lock, flags);
 	nv_enable_irq(dev);
-	spin_unlock_irqrestore(&np->lock, flags);
 
 	return retval;
 }

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

