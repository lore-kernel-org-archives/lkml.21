Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798041780;
	b=i5pDQoLDYzuSd53Vitbn2anycFknLXqojuzObmMJ963bIAgmma3nZQ2EnNlSnnbvMZ3z
	 2nhgP3KeGtXN6tBLaiPMt/nvmM7OBI8tQNw03jl3WByfNki+v3sWT06m7NmDPUXB0k6qT
	 veVoHhmYj2vwSetKLM9g0UmQtJNWz8qdE/ePt+8zUzb0yyYDIzqs8U+LmSOSYNIeIF1+p
	 pXuZhluceIU7udq13Fqznv6fyngPyM0fAnD0LqgDFSlCYtg98u7+bPXfN+6FxacBgxmOY
	 l3VDbABVRDocVvil8P88txHH/uGOb4IYI9HfY8EZ3pEWEQJvPsMirfZD/efnxyit1Cw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041780;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kivHUf/vlA4l3ute5tJj3OaFK3wIyT+f85QVvdfSd70=;
	b=xYCODLQHuBhoIyO2iREY2ykr7gl/tPGABOl4xhwZNojuvdM0iVVl4Y2Mt7crNdxBl4hx
	 oycxszegyRMAbijdJ+AYCPign1Am6nP1Gcgt83caXaEq5h0pxKd/h27PUqFwx8DVsWbOX
	 hfpG6cOeLqV9naFpCLvs3Kww0lYjN/oUmU/OL/860yM1T5CwZeE9EVTHu7IsTvHEqgCSD
	 LEcofUx+bZdz5bfjobwJwG3FajZbGYLosv1+3dyDG5nMCV2hqv29hw9MkxVcmNrEIO0vo
	 P9Uo4myOMZM17/OscjJ9hcvi4dEne2lIynqYbbHMuN8o84rwmAhHL4sHI44bFmKS3Mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FoXb/+82";
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46784606A31F;
	Wed, 23 Dec 2026 16:03:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FoXb/+82
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798041779;
	b=KR0Hqtr5bB/lg0zxA2iuBJcennI0jpbTELSwh020JW+gV1inIr7PbrJ2taeOrmcSkVko
	 GMRI6JBDAKARPegLKIDWXOUx7SIzYl0fm9omK0GLfhMGuSYLIXB4sWaRRrwa1Ty9zeowT
	 djLdGEDjvPjbe14mEKQYqew7ecYrOmzfnKB/Un0U6p8fIO8045UOSoML8SnAB3W5CJCqn
	 PPLs8VAmz62579d4hW4HVNdUMgeGh92LVTewhli9tTmvIAToqUXB/UNHnDRtdd4NcTRTQ
	 Cd5IJwPGtAugyDv035GumbMQZ9QogzlnHR/K6ArQQ91Mx2LFO5h09TI2LZXidsWXnrQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798041779;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kivHUf/vlA4l3ute5tJj3OaFK3wIyT+f85QVvdfSd70=;
	b=bd6/MLGbgSZtTdP+mhbLbprzsFgLnW5O7zrnd1+GJNF4KK6EHEou2WT0DkEsRKJ+GK/n
	 3l7+mY87OLNnCNtZGAd2hk18SUj6VP+rIAdzrT5cKrEDeH0p6xNsitKc5ptae8dns0AAZ
	 Drf3Tt6taV1r047VX05ftR+pl9nzmjwGMqPhSXsRqVNYVj/BhBThSEgrnzWXhBt+TJyMr
	 mENymByW9ZomqMrx5QZcJgADnWPvWI93Ty1zj3r8X0OGuLaUQmzlmsUx6TjcWvLTwxB3g
	 a70+0JWsfq35ktnXe6BYBvDQ7nG9N8mC618gYeb+uJbhkGFaWJsGHfjcQlwhCDtpnEw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6EAFE1F000DA;
	Wed, 23 Dec 2026 16:02:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798041779;
	bh=kivHUf/vlA4l3ute5tJj3OaFK3wIyT+f85QVvdfSd70=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FoXb/+82gu5Gar5FMvBHrlrSTld/7E+lKhIR9uAPyJ7z5Pvpigvue4WcfUzx7pvL+
	 9g67+B7lPASezsClx6qWGkOvcOwFl4rUGzfsREt6t6/bo4vyS5GvK9I1NzfE3AwUt5
	 MdIDtuSQGomV0aDyOJRIrRgYlOtEY3UifAt9mMxq8hpyh2K9znD1XlTIpUrRETLXWR
	 /Ss8eaLseLSgCPG0djJVtRC7UYhI1+Vhp+eI+uWK7yR2jTK9aeokBaEkn4VkRO8bDh
	 wsbR60jnZmPS3Gyjlt+KanhuI45Ke2ty6IjaBazAlX+qjDT6XENtcEin3CZ4NQjRSs
	 S+B8RGyikxJPQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EC41657012;
	Wed, 23 Dec 2026 16:02:58 +0000 (UTC)
From: Veltos-Core via B4 Relay <devnull+veltoscore.proton.me@kernel.org>
Date: Thu, 24 Dec 2026 00:02:56 +0800
Subject: [PATCH wireless-next v3 1/2] wifi: mt7601u: write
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
Message-Id: <20261224-mt7601u-ap-mode-v3-1-85e71a813470@proton.me>
References: <20261224-mt7601u-ap-mode-v3-0-85e71a813470@proton.me>
In-Reply-To: <20261224-mt7601u-ap-mode-v3-0-85e71a813470@proton.me>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Felix Fietkau <nbd@nbd.name>, Johannes Berg <johannes@sipsolutions.net>, 
 Kalle Valo <kvalo@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Veltos-Core <veltoscore@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798041777; l=3094;
 i=veltoscore@proton.me; s=20261208; h=from:subject:message-id;
 bh=HmXGkRAiMZcSbbNqoLVphIoSlGnISlM5y8X4/I/1kIU=;
 b=AG3oXhPEE/hGq+Sqf0Vn72HrrB7vLhiaA/umz9XrNYPk0LWju6Oy+egqMmjVB88bZfqcwwS5W
 K0EKDA4HbBpCLoK9RUQXnrXp48rZMn5vjGiu62DdawNo8ppW5lITa5v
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


