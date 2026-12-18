Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797579297;
	b=gG1MI94Vtgetx0fihLpLEu913juNABsAdwRHyjKsXtIUYUt0PfGtgyaRmVaLhQqCEEFy
	 aZaGMv1zdkvzBOMrQz+zbNT7Onblc5MqxOyFD+LRuom5l9MNSJvgFcBM6xWhfId7NWZQk
	 i55cnv0cI3WsLGXVA7+lFXbvEanA8KWQWEd9xvfTqaySA7tGIUr2qhPa3FUKz0++xH6Qo
	 z6TO71AaF8oow1PrlTleyDZ1IkBkOg19NHYrSpp1nvf/dh0V9M+5M5ZpazeQViSJuEHXz
	 BVZT6b16BBph1kX/XtSGyfCRkNXltZZLoIYZUqBexnh1sfpp5E+ur7LYvCiy0BnI1tQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579297;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wlLhXoxPYwW6pkFgGVE4IMBBKKWWzPntgJz9Pjst9Vg=;
	b=MqQ2+xjDSYY103f7m0PMZRENSDlFCjhwrIDv1GXdKiarhEtr4lZ9jVTj5a30QFdCx8ZY
	 jrsIf6TrYYXnAT1Wk3AIg+HKXIuu/hVeXkqwIozNWUh5WMcldB9+vC6d7XSbR1IYeRNAT
	 Y3C8t2twh1n8KG3N6XLpQgJmCZ+2XP8yfOJNF44G9gXBbrOfOug/Qg89ieZsJyULDymJP
	 OzXn10Ci5eBfi+7HJnkjEovjg2gvG1MWMnBjpeYcSAzN/qLxhAVNVcLg0iAGlo/gTaiFu
	 hJJMvwrbRpyfvkUx6rTBh5uvknp7fl5a588MjIvqVUhjo40PTDhMCZILPoDKsbWMs2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fR9vgq73;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 840A3606A33E;
	Fri, 18 Dec 2026 07:34:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fR9vgq73
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797579297;
	b=FDJH2vk6+Ka8YKDfTosEQz53zmaJA8hqv6SGwZN5K+L7+ZoWjhoPGUjWCOeFi4kqYvfF
	 SlzYPulYZPHxecI6c/TvM0Wy4BiX/dgpdLerkpnsZl+H3sBC00JyYJfPHU5W+5Dn5kp6L
	 PfmpoM++S5z0yECCd9I7tL/HZXv3gzsoyGxtHXU4wUZcGpocU0ZMjwZLFoipMsHE7qWO0
	 IwWAZLz4bz7S7N5Mq2piNbOMuH7xOXuV3SxcOS6R2smSQ1+b1EGCnKSwL0M2n21MKK71+
	 1LIEAmMYfyiP6YBBuxttGiD52qCkt9Gi0ccQHnhAvrvMeZPRMKEeaWAsUr0EuKuW8wg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797579297;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wlLhXoxPYwW6pkFgGVE4IMBBKKWWzPntgJz9Pjst9Vg=;
	b=xjWi0FGkne1/m1fNNenOSC2U6U5kFiGx9ycV/swRft4VmK2Dq2tgJdBpo8M+2ks8UZcb
	 Y7UIt2PFeSd3tiZt3y6vNIgoj7jDfxn20WuTZWxDaGHJnPu9kOaGiMzZ+aU3ZWrPOLZjp
	 /SJi1B+zs8stdGjH7g75eRsW2SkM2bGScz/Aue1wc/4jP3MSqK49sDgCGxbiOopPKTYZD
	 3isB5MeVklFKAeNzDS/ubeHK8WKRXPV66K8hwcV+UYK5w2v/1HCQD0G3trJgrHlv7i3Wm
	 Kh3HGN1jY99AH8clQpEi8DV2kwSIjUYrw57IjS6sQyw74m/GQAnHqqAsKUotzrwLGeQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1BF231F000DB;
	Fri, 18 Dec 2026 07:34:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797579297;
	bh=wlLhXoxPYwW6pkFgGVE4IMBBKKWWzPntgJz9Pjst9Vg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fR9vgq737gNv53q8JwR54rOgQ6MmOI+9uVG90J5I8ymvtXu1FA2UJCmrGnpCE9V+l
	 Py4og1ifbbE8OIf3SB/mWk3hp3pUpZ8Bk84+j8YIDZTvI0+DF4Gox0eYyFpYBFpbQ7
	 Es5cRPTdSqHBGr7o4+ZhUMdqslV3rT6+De6bPF5IjA0yw2VLia6GE6S/Mlpnzu7/cG
	 v383yOlEjKq3YAmj7T2pt3XunzRVMCbKrWfdBxfI/jQXUS0Y29LL+br3oJBbT6ZevB
	 XLaYmSzuCkypbCw22Komdm2TP+eLakdVGpQiIRB8lvLg8ivmGwuDJBCeJLizR2tjXM
	 TeXVdGqa8ikyA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9C9B149675;
	Fri, 18 Dec 2026 07:34:55 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Fri, 18 Dec 2026 02:34:56 -0500
Subject: [PATCH mt76 2/2] wifi: mt76: mt7615: do not fail a scheduled scan
 stop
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
Message-Id: <20261218-b4-disp-4fdc6d7c-v1-2-1cd87a461e15@proton.me>
References: <20261218-b4-disp-4fdc6d7c-v1-0-1cd87a461e15@proton.me>
In-Reply-To: <20261218-b4-disp-4fdc6d7c-v1-0-1cd87a461e15@proton.me>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>
Cc: Leon Yen <leon.yen@mediatek.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-kernel@vger.kernel.org, Shayne Chen <shayne.chen@mediatek.com>, 
 Soul Huang <Soul.Huang@mediatek.com>, linux-mediatek@lists.infradead.org, 
 Nelson Yu <nelson.yu@mediatek.com>, 
 Johannes Berg <johannes@sipsolutions.net>, 
 Matthias Brugger <matthias.bgg@gmail.com>, Rong Yan <rong.yan@mediatek.com>, 
 linux-wireless@vger.kernel.org, Deren Wu <deren.wu@mediatek.com>, 
 linux-arm-kernel@lists.infradead.org, Hao Zhang <hao.zhang@mediatek.com>, 
 Mingyen Hsieh <mingyen.hsieh@mediatek.com>, 
 Quan Zhou <quan.zhou@mediatek.com>, Sean Wang <sean.wang@mediatek.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797579294; l=2515;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=nQ5HBmacfvqcygs32JFq6q5tWn56j//FQ0sIvXBDIpc=;
 b=8hQ980m6VV3RhGlnrjekDoy0MGX6YmRMsPkfhVCwSuHJuCZvRtBluHxGcj3H719JZc5NGJLkB
 ZeebHfIOOrACm7U27yAqKlqijq1l1sEjx66/RJ+RoYRbKLub6UFESkD
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

mt7615_stop_sched_scan() returns the error from its MCU command. As on
mt7921 and mt7925, cfg80211 then keeps the scheduled scan request, and
mac80211 keeps its pointer to the interface. mt76 never reports the
stop itself. By inspection, the results are the same: a WARN_ON when
the interface is closed, no new scheduled scan, and a later read of
freed memory.

Send the command and return 0 whatever it returns.

Fixes: 20305f981774 ("mt76: mt7615: introduce scheduled scan support")
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
By inspection. Built with 1/2, not run: I have no software model of an
MT7615 or MT7663 device.

mt7615_stop_sched_scan() has the same shape as mt7921's stop op. It
calls the same helper, mt76_connac_mcu_sched_scan_enable(), and returns
its error. The helper does not wait for an answer. mt76 does not report
the stop later here either, so cfg80211 keeps the request and mac80211
keeps its pointer to the interface, as in 1/2.

The op is used only with the offload firmware, which only the MT7663
has: without it, mt7615_check_offload_capability() removes the
scheduled scan ops, and mt7615_stop_sched_scan() returns -EOPNOTSUPP.
That return is kept, because no request can exist then.

On mt7663u the command goes out with usb_bulk_msg(), as on mt7921u,
so an unplugged device fails it the same way. 1/2's notes on a device
that still works apply here too.
---
 drivers/net/wireless/mediatek/mt76/mt7615/main.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/main.c b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
index f526e86021b2..e12fbaf0c2e6 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
@@ -1178,16 +1178,18 @@ mt7615_stop_sched_scan(struct ieee80211_hw *hw, struct ieee80211_vif *vif)
 {
 	struct mt7615_dev *dev = mt7615_hw_dev(hw);
 	struct mt76_phy *mphy = hw->priv;
-	int err;
 
 	if (!mt7615_firmware_offload(dev))
 		return -EOPNOTSUPP;
 
 	mt7615_mutex_acquire(dev);
-	err = mt76_connac_mcu_sched_scan_enable(mphy, vif, false);
+	mt76_connac_mcu_sched_scan_enable(mphy, vif, false);
 	mt7615_mutex_release(dev);
 
-	return err;
+	/* The driver does not report the stop later, so an error here would
+	 * leave the scan active for cfg80211 and mac80211.
+	 */
+	return 0;
 }
 
 static int mt7615_remain_on_channel(struct ieee80211_hw *hw,

-- 
2.56.1


