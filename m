Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798099928;
	b=xyNKZZZlUgybZkYbIDZFBW+Ij3kGFKt5zNkHAtuoiXVmdyLdadZp+JB1qJteXb2KqDFZ
	 2Tm3/2apbBtaaVgbaqFV6bX10WZOyc+cNj1vhXtiX4/KUha128I30QWwZk72zvZNTz1EA
	 p0HZE3YxRgfVuN3rnZrZ12/D7VxzVXb5Fm2yDLLxjARDtBikQsJLlxuUaa9+77dSC3cZ5
	 rBqpslXTcWFmSmBObGEOQoPyUIg0xVG8VUKEJzeBwp2L42/GPfIabKs6rXozc0e/3r+hX
	 WJSlgL34jYhG88T3HPqu2hROUTjvb79mpyRUlelJRGVnk/of5B7sDXEjz7nz1bnUELw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099928;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kivHUf/vlA4l3ute5tJj3OaFK3wIyT+f85QVvdfSd70=;
	b=tkp55vS8zWcIOVxQllN3cw0ZFRBYzz3aUVm6bQy1SxdcoOBosLWW/QdFY9O5UBjCPcZ0
	 srPga9L4xlW921OQNjXnY69zfouagpWQsmVeqp7bjMKh2vEYWLBwbIN2DL/penJSpk80O
	 Kj5QnFCNpkW93xclpJ7XIfDdPoq09VM4qLq7qrCWER21RKVwY3t/wasBM3Z6LrL80cUfg
	 S4xKI/2s9GFND1rqBzgBcfulxq35CYEwld+PC5YSrZy2X1iEnBppmNRHcUGMCJwJ4SB3H
	 3jWsc9gq77hjQUKbZYV6ElOlvONba5nd0nkl4DcTE2jGyb7j6FO++FHrWrv3R9QYG+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ur+rulwm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA5F9606A338;
	Thu, 24 Dec 2026 08:12:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ur+rulwm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798099928;
	b=cHXjHrvGjhL9MCeQeRtUZqi2CG63F3QZggNm4J2D6Dm1SjGjeW7ZvoQnmvkh/0kakfmi
	 H7ZrhQ/II7SW+IraSjV86ls+AfKAGqB7JOXEsFuzbqPLtr4Lsui5Nz12JovfmTgqecv8/
	 10sQcLZjN+M4otLe9z8uxHMY6GqkoVglJk+kerCfTwWWfb7NnCunZKiB5gyvfueQMxZ3X
	 RbniuItEib6WNxNeLBL2aZmjBc8N9PP+GuvfaTjZDlD2NhRtRxpHmWyWjAy45CqYa6gaV
	 62u7cxsu6jq0CRc4UlECMoc47wZ+530RMQYlh7R1mvmmCJL6vr3syFR5barXl2RuoKg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798099928;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kivHUf/vlA4l3ute5tJj3OaFK3wIyT+f85QVvdfSd70=;
	b=2B6l0q7v8OKRgxGHUu7AWJtqv4sPKuz6Vnfigt1n6iq9huvwHVpde+O6VsJ032Vj9jAZ
	 juLVrvP+eAPUFEm17wJRJKAKNqYOxpMYR0KvXIcNh5v1Radqfq0s1OH7PeE7I78ACk0Pc
	 dQXx+h8ayPt8kHY5mJVvNbItskXQnYzrgTbMHoaX0hElvwJq7drsQ3V5hkrF4tSUuvPv9
	 dyj5Kcui0fkWLo6aZCPeme03Q47SOPJawljh9x5hPoS/aVcPp59sV8Kyl+UQWeIHvYAOf
	 tM2tgkURyysDwWrQsiYkL2g7DAI71YWbb3rlISNM/sdvGZZBiGjd5VMDuWMZ0aiItwg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 74F5C1F000DB;
	Thu, 24 Dec 2026 08:12:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798099928;
	bh=kivHUf/vlA4l3ute5tJj3OaFK3wIyT+f85QVvdfSd70=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Ur+rulwmONZ1Eoi6GrGkiFzJBiUrJI6H6R97vp5S5RPVdIqnZwb6hvydkZeikc8xh
	 2pEWTqT6Y6tLCb+uS5TObs0BHsgv9fpGkP/QswOXa4TjKybKl0919nAz1VpcDTHqQg
	 oe22yLbBSef6mZLcCXgaT9Vptri0DIzmG82xqbzwGmJiNGxKX1yi2pgDSwFhee1Tri
	 28n6de+ptAEd1Ip835FlUsGEAwFjygYcLWzlIt409zBkgv4eF91CWshvC4mCF07+kh
	 OGp0FqEc+A9DmvyVI+2z/NSsaRvQ53D5yh2K57X8ExLx7tjdssU3Zl+M+k3nGV0yYg
	 4LjQuNRgjlekg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 01B2457418;
	Thu, 24 Dec 2026 08:12:07 +0000 (UTC)
From: Veltos-Core via B4 Relay <devnull+veltoscore.proton.me@kernel.org>
Date: Thu, 24 Dec 2026 16:12:05 +0800
Subject: [PATCH wireless-next v4 1/2] wifi: mt7601u: write
 MT_BEACON_TIME_CFG on TSF enable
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
Message-Id: <20261224-mt7601u-ap-mode-v4-1-737ce73381dd@proton.me>
References: <20261224-mt7601u-ap-mode-v4-0-737ce73381dd@proton.me>
In-Reply-To: <20261224-mt7601u-ap-mode-v4-0-737ce73381dd@proton.me>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Felix Fietkau <nbd@nbd.name>, Johannes Berg <johannes@sipsolutions.net>, 
 Kalle Valo <kvalo@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Veltos-Core <veltoscore@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798099925; l=3094;
 i=veltoscore@proton.me; s=20261208; h=from:subject:message-id;
 bh=HmXGkRAiMZcSbbNqoLVphIoSlGnISlM5y8X4/I/1kIU=;
 b=HA42plzJKvNFV9qbx6I1EJ0acEzufBgHj8qqIw7gMbY87X8ZWWd1pdSP6ULpaO64swmfCMNii
 oiQHdu82KiuB4ej3wQtatmaXAnmIcgOpyU4k6EhBdlP2Rf08/MxccQe
X-Developer-Key: i=veltoscore@proton.me; a=ed25519;
 pk=eVwJgZqZkdElt45bqpJ//w9AtRhTrkiLwaeIzeV08QM=
X-Endpoint-Received: by B4 Relay for veltoscore@proton.me/20261208 with
 auth_id=1796
X-Original-From: Veltos-Core <veltoscore@proton.me>
Reply-To: veltoscore@proton.me
Content-Transfer-Encoding: 7bit

From: Veltos-Core <veltoscore@proton.me>

When enabling the TSF timer in mt7601u_mac_config_tsf(), the updated
MT_BEACON_TIME_CFG value is computed in a local variable and never
written back to hardware.

Write the configured value to MT_BEACON_TIME_CFG and select STA
infrastructure sync mode (SYNC_MODE = 1) rather than free-running
AP mode (SYNC_MODE = 3) for the existing STA path.

Now that hardware writes actually take effect:
- Guard BSS_CHANGED_BEACON_INT on a non-zero BSSID and positive beacon
  interval so suspend/resume reconfiguration does not re-enable TSF on
  an unassociated STA interface immediately after BSS_CHANGED_BSSID
  disables it.
- Reject interval <= 0 on enable, clamp interval to the 16-bit 1/16 TU
  field limit (4095 TU) to avoid wraparound to zero, and skip writes on
  a failed (~0U) USB register read.

Fixes: c869f77d6abb ("add mt7601u driver")
Signed-off-by: Veltos-Core <veltoscore@proton.me>
---
 drivers/net/wireless/mediatek/mt7601u/mac.c  | 16 ++++++++++++++--
 drivers/net/wireless/mediatek/mt7601u/main.c |  4 +++-
 2 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt7601u/mac.c b/drivers/net/wireless/mediatek/mt7601u/mac.c
index ca9cf628e..319c96446 100644
--- a/drivers/net/wireless/mediatek/mt7601u/mac.c
+++ b/drivers/net/wireless/mediatek/mt7601u/mac.c
@@ -266,7 +266,14 @@ void mt7601u_mac_set_short_preamble(struct mt7601u_dev *dev, bool short_preamb)
 
 void mt7601u_mac_config_tsf(struct mt7601u_dev *dev, bool enable, int interval)
 {
-	u32 val = mt7601u_rr(dev, MT_BEACON_TIME_CFG);
+	u32 val;
+
+	if (enable && interval <= 0)
+		return;
+
+	val = mt7601u_rr(dev, MT_BEACON_TIME_CFG);
+	if (val == ~0U)
+		return;
 
 	val &= ~(MT_BEACON_TIME_CFG_TIMER_EN |
 		 MT_BEACON_TIME_CFG_SYNC_MODE |
@@ -277,11 +284,16 @@ void mt7601u_mac_config_tsf(struct mt7601u_dev *dev, bool enable, int interval)
 		return;
 	}
 
+	interval = min_t(int, interval,
+			 FIELD_MAX(MT_BEACON_TIME_CFG_INTVAL) >> 4);
+
 	val &= ~MT_BEACON_TIME_CFG_INTVAL;
 	val |= FIELD_PREP(MT_BEACON_TIME_CFG_INTVAL, interval << 4) |
 		MT_BEACON_TIME_CFG_TIMER_EN |
-		MT_BEACON_TIME_CFG_SYNC_MODE |
+		FIELD_PREP(MT_BEACON_TIME_CFG_SYNC_MODE, 1) |
 		MT_BEACON_TIME_CFG_TBTT_EN;
+
+	mt7601u_wr(dev, MT_BEACON_TIME_CFG, val);
 }
 
 static void mt7601u_check_mac_err(struct mt7601u_dev *dev)
diff --git a/drivers/net/wireless/mediatek/mt7601u/main.c b/drivers/net/wireless/mediatek/mt7601u/main.c
index 05ba43e19..9e471f0a1 100644
--- a/drivers/net/wireless/mediatek/mt7601u/main.c
+++ b/drivers/net/wireless/mediatek/mt7601u/main.c
@@ -160,7 +160,9 @@ mt7601u_bss_info_changed(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 		mt7601u_wr(dev, MT_LG_FBK_CFG1, 0x00002100);
 	}
 
-	if (changed & BSS_CHANGED_BEACON_INT)
+	if (changed & BSS_CHANGED_BEACON_INT &&
+	    info->bssid && !is_zero_ether_addr(info->bssid) &&
+	    info->beacon_int > 0)
 		mt7601u_mac_config_tsf(dev, true, info->beacon_int);
 
 	if (changed & BSS_CHANGED_HT || changed & BSS_CHANGED_ERP_CTS_PROT)

-- 
2.56.1


