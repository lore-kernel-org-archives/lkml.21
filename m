Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797900713;
	b=WYMNKszrHrDhMxQy1Yd/WSNzoF6lDfjDX73TjDyTmYWBr8MllFvCwXGircz072VLgdiQ
	 WeHiP0NGvsxfP+iDj73zmj4YUkds1YxYOR3L6w5/gG0Lj01x5w5g8mYFLdehzjbyQ0cv4
	 3Dn2zL5z946TgpHDDvi4B/NBZ9pJkdct8aPukNCqjaRIioGuglI5Y4daaVqHZ/2KZCAnK
	 Xot8v7iavd1yCVn0F/brMJCxJc94f/++RbJ7awFIa4blkOYHX1OunMzzIg9JUXkwpeiEt
	 9SSyd06F85s8p6A6unBn3ediqA/adZjZ976U/foIAoHzMYOQSHAeZxNOiiWbyN2gxhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797900713;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=IlhfsFkoh6aZUay9bHD5KawqWPsAGwZqlx9IqKCqRc0=;
	b=MusMtS3dakePg/EmawoYWplqiqXUG6w37VaAnmJKnxoSRWIBn8+d8Wr+2xNOXlxICKOc
	 C80p7J8rEnxblVJ24UhSxt6LYwLbKRSTmloqY92GfhGFH9EWI2PQKuk7gijxngyCpH8pN
	 8JQmNWUjoNIHTZq82PxUtQogeRaWdM3ZG67NQmPK4360ioCoz9tmOAF9fgvk9xoxUriiR
	 F4HupU7vNE1t5PpsjVvwsmA+puzsxFKirp6uN4uuePDkiVNH2VxGF95+C8y4QuRdJh8Zc
	 NeKjh0a1T4unWAbpysGVlCof6vMQCEqz+GJc5qc0aLxpZARpq1l7YZCvuOTaeqszkTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b="l4uS/QaR";
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 89FAD606A31A;
	Tue, 22 Dec 2026 00:51:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89FAD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=l4uS/QaR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=IlhfsFkoh6aZUay9bHD5KawqWPsAGwZqlx9IqKCqRc0=;
	b=l4uS/QaRRBdgh5xbN6Zw2bl8O2PJz3wQhud4mvO4CE6+gt+cI1h3xHddC6cLWx
	lURDCNSA6gTqzgcpOuOZTzQpMdjPhNk0GWMhUYA3LXiQ4gANeGtwCpPDSj+Ni2gT
	o78BGycLhOW39H+A2q0I29mPzb20luYORiEGr3+rEUL6w=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgCXzxqjySlrX_uLAA--.48580S2;
	Tue, 22 Dec 2026 08:51:47 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wC3ouqgySlr1aEzAQ--.49655S2;
	Tue, 22 Dec 2026 08:51:45 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Michael Buesch <m@bues.ch>, Arnd Bergmann <arnd@arndb.de>
Cc: linux-wireless@vger.kernel.org, b43-dev@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject:
 [PATCH] wifi: b43legacy: release irq_lock before b43legacy_synchronize_irq()
Date: Tue, 22 Dec 2026 08:51:44 +0800
Message-ID: <179790070446.243262.10527065977252101337@whu.edu.cn>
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
X-CM-TRANSID:Bw4BCgCXzxqjySlrX_uLAA--.48580S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7tFy7tF1kGF4UCr15Ww15Jwb_yoW8Kr43pF
	srX3Zxtw1UXr4UWa9rCw47ZFyfW3Z5GrWUWrWFvw4xZr45X34rZw1fXa42qFW5tF9rXw4v
	qF18ta4rWFs5u3DanT9S1TB71UUUUjUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBSb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	1Y6r17M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xS
	Y4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_Jrv_JF1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8Jr0_Cr1UMIIF0xvEx4A2js
	IEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvjxUfGNtDUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgYJCGspRzULVAACso

b43legacy_op_bss_info_changed() acquires wl->irq_lock via
spin_lock_irqsave() and calls b43legacy_synchronize_irq(dev) ->
synchronize_irq() while still holding wl->irq_lock, violating
b43legacy_synchronize_irq()'s requirement that irq_lock must not be held.
Because b43legacy_interrupt_handler() acquires dev->wl->irq_lock, any
concurrent or shared-line interrupt causes a hard spinlock deadlock
inside synchronize_irq().

Flush the IRQ mask write, temporarily release wl->irq_lock around
b43legacy_synchronize_irq(dev), and re-mask B43legacy_MMIO_GEN_IRQ_MASK
after reacquiring wl->irq_lock (in case an in-flight tasklet restored
dev->irq_mask before draining).  wl->mutex remains held across the
entire operation, serializing device state changes.

Fixes: 3f0d843b5c94 ("b43/legacy: fix beacon change processing")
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

 drivers/net/wireless/broadcom/b43legacy/main.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/wireless/broadcom/b43legacy/main.c b/drivers/net/wireless/broadcom/b43legacy/main.c
index a960b49b2943..375efe6df9b5 100644
--- a/drivers/net/wireless/broadcom/b43legacy/main.c
+++ b/drivers/net/wireless/broadcom/b43legacy/main.c
@@ -2829,7 +2829,11 @@ static void b43legacy_op_bss_info_changed(struct ieee80211_hw *hw,
 	b43legacy_write32(dev, B43legacy_MMIO_GEN_IRQ_MASK, 0);
 
 	if (changed & BSS_CHANGED_BSSID) {
+		b43legacy_read32(dev, B43legacy_MMIO_GEN_IRQ_MASK); /* flush */
+		spin_unlock_irqrestore(&wl->irq_lock, flags);
 		b43legacy_synchronize_irq(dev);
+		spin_lock_irqsave(&wl->irq_lock, flags);
+		b43legacy_write32(dev, B43legacy_MMIO_GEN_IRQ_MASK, 0);
 
 		if (conf->bssid)
 			memcpy(wl->bssid, conf->bssid, ETH_ALEN);

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

