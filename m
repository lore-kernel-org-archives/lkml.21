Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797633864;
	b=Xher0bOtkmTyQuVthkijddKvivbF0qzNQ+6k5OhFVrIvg/bgh+EmCjxPiK8QoZwXmr09
	 erlw06O0SvTpt0qzU4mUOakKfGLcMozThEkdUn85f7Z6/eX9aMcAAss2/MYXwBKwUlWah
	 qzSGf2JhbeJQGZdldtQH5a2TmFD5rU1h0qorn7zDvHO+2Sy40en1vQSyA1rQ+IAOgjp+Y
	 UH8b27ttWLs8XKaRT0t6LXoOmbyhVwbYoD1CcoWXzJgiUzszfPNPRbZq8MrR4CgAO1LQj
	 /QjU1Jfjo+G8KaqRucFdGKlO9n1oVdXhmsMVSNZQ1dY/lERDsSkxu+RPDLtZWf5E3og==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797633864;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vSHtl61enPiJt7xoGSzcmSkDsulUchGTQ0n6ofGmkDI=;
	b=yF/D9gMeN5ICQhYTI/urT+DaoU1iH7D5W9azgtkkNqOSYl4cegaLPRBo7S7MR516T1B0
	 V24cwkOIUBNPpJfdaZJ1xQJ5lay5iMTSTeTDaOtU8DAsLbiPraBUGqpAB36/IVRkEEIH0
	 FGEktr30draUYQCNlAoTrZgzXhQawAGpEXjwkzdcFP+O1Xjhg5EBljeuO8F0/ObIK4D9+
	 1NnW2TrQD8Zjp3rhBYbATVvgbn7psLFDNT97JmAkTkZfovH3XO4f346CIMy0gOkMUfYou
	 O2i8BwM1tc7hLxYaMwIxVX7L2R+wBgLjCAwJ9HZBqidFsR0yMMHW5zBcJ1ry92C3mJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i/WAQMHC";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D064D606A336;
	Fri, 18 Dec 2026 22:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i/WAQMHC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797633864;
	b=Tq+/eOze+9SZR96pPiaBWGO99lnhC6e6qKz2/AkRXB8YtN+85GFDXgZYbKoeL4swz5RP
	 iITHEq0HT4tIhuuBlMHu2xEdc5NCulmvvdH/AOkM7lKhdyRbC2ObJ2izYz584KsyREj/7
	 FwOFBuzU9StIiiuyAMBYnR/u6wefZ4WlWQjmM890VdYMB1aQl89WQTBHv3/4eWsfsYQdo
	 WNDBcJ1Eky0oAfPHLGdGFw8EHXPa1BLkaV/nOpcTObWk7f/2pv5AdtpsFCkAOHoyFS7LI
	 vZwgeX/fI8nveX59AVPeeqWYCA2AMDBZsRDwcfLmf8HeflbX1yhaBnWOlw1prjv/9ZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797633864;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vSHtl61enPiJt7xoGSzcmSkDsulUchGTQ0n6ofGmkDI=;
	b=zpzgMefBqzeIbMEJE7BbvWTqrG+lH2ANXlTYcj3jSLz0e7O3+TP1VhKeM5765lYGJeGU
	 pEqLnOezOtBocFbRZwJu9L5sxizaLWaDAHbG4o6//Oe5r4dmcip+waa0zwBX2v2uAB3J0
	 5E3dhNY28T0/FHSexJJHNSwj+j7UQltvaAiyehdkMysjhegWabjARbba4j8M/3cIn6dIT
	 /f75oxkDGVUiQK7Pgy9U7/OOvaIpLYZCtzmAAODY/zaGKlYqoOSJmfrcKYvDgYFOH9hUV
	 ToSF9/MS2hCDerV2UiYergMT1P6kCcbaKiOcOl7IBqV4AdcfzdcSKKOkdc/dpVRf3UA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 00AA71F000DB;
	Fri, 18 Dec 2026 22:44:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797633864;
	bh=vSHtl61enPiJt7xoGSzcmSkDsulUchGTQ0n6ofGmkDI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=i/WAQMHC+HZSd+s2htYcBdgsFDKdzcuT3/Wb9cqa2YSFmRWByt5sZNQZgjBO8eTH+
	 VH4+Cc5zSUl3LPz4343meZ+sjenN3pnEOak/vCSY+MTTkCFJOSxUhJ5GaWK7YJy/y5
	 nwzRC6tPiuHmDZf7sv+FGPTOlKE4AkFES5G63ChrQaDgOLFsNJjN5hkatlOjsG7DbJ
	 V4epx0V+rDxf690GzGyeMuPsw/qMCvGd6dT2Tw3pOgOHzlGJKThClgQN0y0SyiF3pd
	 VPBaslEy76VFyUUjF/1wN6TbcZBtZBAFtCftW5k24Xt2gAjnr4EwjiaQrVrAKU8rcN
	 sA3zBzcN/+adQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 833035552E;
	Fri, 18 Dec 2026 22:44:23 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Fri, 18 Dec 2026 17:44:24 -0500
Subject: [PATCH mt76 2/2] wifi: mt76: mt7615: do not fail a ROC cancel
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-b4-disp-8829d1e7-v1-2-caf25d4010f6@proton.me>
References: <20261218-b4-disp-8829d1e7-v1-0-caf25d4010f6@proton.me>
In-Reply-To: <20261218-b4-disp-8829d1e7-v1-0-caf25d4010f6@proton.me>
To: Felix Fietkau <nbd@nbd.name>, Ryder Lee <ryder.lee@mediatek.com>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Leon Yen <leon.yen@mediatek.com>, 
 Quan Zhou <quan.zhou@mediatek.com>, linux-wireless@vger.kernel.org, 
 Deren Wu <deren.wu@mediatek.com>, Viktor Pashaiev <w.paszajew@gmail.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Johannes Berg <johannes@sipsolutions.net>, 
 Shayne Chen <shayne.chen@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Ming Yen Hsieh <mingyen.hsieh@mediatek.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797633862; l=2713;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=6nN9nX+pC7cElUJJCV1MYcOLdazbenZmXPK8+KIXyIg=;
 b=xLKR9LbkOzDpVbrMls6rLmRAAZ2aNifNulRZ7AWaqZhZGiaR4BCkzcmYnNfZVFXipFci+3ssf
 lLzxoxYcpHDAu69djLCh38gSZ/YLRp7AeVLcXfZwoNRVZh/yvG7Vb+5
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

mt7615_cancel_remain_on_channel() clears MT76_STATE_ROC and stops the
ROC timer and work, then returns the error from the MCU command that
ends the ROC. As on mt7921 and mt7925, the driver does not report the
end of that ROC later. By inspection, the result is the same: the
WARN_ON_ONCE in ieee80211_cancel_roc() fires, and the ROC stays on
mac80211's list. The next scan never ends, and later scans get -EBUSY.
The ROC ends when its interface goes down, when the system suspends, or
when a second cancel comes.

Send the command and return 0 whatever it returns.

Fixes: c3800cc29197 ("mt76: mt7615: check mcu returned values in mt7615_ops")
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
By inspection. Not run: I have no software model of an MT7615 or
MT7663 device. Built with W=1 and sparse: no warning.

mt7615_cancel_remain_on_channel() has the same shape as the mt7921 op
in 1/2. It clears MT76_STATE_ROC first, so mt7615_roc_work() and a
second cancel do nothing for this ROC later. mt7615_mcu_set_roc()
sends the command without waiting for an answer. c3800cc29197 changed
the op's last line from "return 0" to "return err".

The op is used only with the offload firmware, which only the MT7663
has: without it, mt7615_check_offload_capability() removes both ROC
ops.

On mt7663u the command goes out with usb_bulk_msg(), as on mt7921u,
so a failed transfer fails the cancel the same way. 1/2's notes on a
device that missed the abort apply here too.
---
 drivers/net/wireless/mediatek/mt76/mt7615/main.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/main.c b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
index f526e86021b2..85405c6e1a00 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
@@ -1226,7 +1226,6 @@ static int mt7615_cancel_remain_on_channel(struct ieee80211_hw *hw,
 					   struct ieee80211_vif *vif)
 {
 	struct mt7615_phy *phy = mt7615_hw_phy(hw);
-	int err;
 
 	if (!test_and_clear_bit(MT76_STATE_ROC, &phy->mt76->state))
 		return 0;
@@ -1235,10 +1234,13 @@ static int mt7615_cancel_remain_on_channel(struct ieee80211_hw *hw,
 	cancel_work_sync(&phy->roc_work);
 
 	mt7615_mutex_acquire(phy->dev);
-	err = mt7615_mcu_set_roc(phy, vif, NULL, 0);
+	mt7615_mcu_set_roc(phy, vif, NULL, 0);
 	mt7615_mutex_release(phy->dev);
 
-	return err;
+	/* The ROC state is dropped and its end is not reported later, so an
+	 * error here would leave the ROC on mac80211's list.
+	 */
+	return 0;
 }
 
 static void mt7615_sta_set_decap_offload(struct ieee80211_hw *hw,

-- 
2.56.1


