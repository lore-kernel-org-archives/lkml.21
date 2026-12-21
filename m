Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797889036;
	b=YjLBW9ndfgzxRDyrWlTflnRAZYbCZzvpojV9tw+GN9OxMC6vv1RpqX4tYUz1rH/mnxG8
	 4Ks8SyNwXqmIPuEQ2A1F0Oekbb/ZNBQoxEqpu0a75ME4/GE9SUnHcMbQ2dG/ctd6J48Yx
	 FtfZzS0pdj2mqlHqHvJWwSAysDfFuxFVJHZZONTPP8kJYp50LTzKpLCwYUs64T/SOkSI0
	 gRbZABY/UOi0QfV1dcEr5AXOl5aEWJvSgIg2iRmuaLUkyhafLTehhevpzuLILrWMh3L8d
	 Jh+8yY0OyWYa0qkLZL+abmKUqMw+WFr01G04d/P6nuqMqHMb8SIFmgtxSEo6REKA2aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889036;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/rI6fH8/p7+Mub8d5QjEaIEcKLiBMzz6Lo8U+7agAGY=;
	b=xcQmlxODgV5Qow/EQ2aezzTX1s5mEufcqtfGK+DQ3l7BHgcSp98cU+WnLcKeuvNLiZdU
	 lsMjlPBY3kcXVnZLWS21SidVB7mlD6GAJBqCIcpSqYCO563+Za2VmkYm0n/pB3yuAGHI/
	 BXFKyVxm6/rhXMkQNihSEth73qDuCQvkus0NVCg/yw1UWuCOjb+EmgFLkRk/yyNkmyaFn
	 idREcg8F/FgT2jWHgpJkOBqY+yCsiQcFtDp0z6UqRaAkWCi6YVdZvJBlEHfBupPSffErZ
	 unpG+XsjJw4volDCMinmVRXfjgc099bkcYcjAcSMt8mbiT+zDBCEC7eA5+SEll02PKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lEUL3vvk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26BA1606A31A;
	Mon, 21 Dec 2026 21:37:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lEUL3vvk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797889035;
	b=PO3e27yNqPnfM87t9SqxuQeRjhOThr4ebPNcpw/Jq2x3RJcJ75KK3El7Ljz4V48/EEF9
	 LVw2aKgmoEe3hyMfVjOhEI7Deem1tdAdQzvmELltE0v/jciksiF39jFgDiRGb1OnruHd0
	 Y1Aqt/A3eYj1jLdNHr5mx3NJNPYlpIlP+iZCBgUWRGwqXAwjlMM0d7Y07XwoSAYsG8uwo
	 QnVuLdNIb194MaE47Z5eKkpCQyumAWnHO9kIJrn5yIUZ+sovsyCTfvXg/cqjZOsmfWBng
	 2S8Jw+gYOjBezbWRu55G+oDC0ORnUVy88BhTf+JtxD+y6clYm8Dq/PGuJW4DI08BQIQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797889035;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/rI6fH8/p7+Mub8d5QjEaIEcKLiBMzz6Lo8U+7agAGY=;
	b=xz6fq/MGLA9yrfBBKWE8WU84EQQ8P31kKx/hpNBTjxCN8AfTiqaRyXYckYQL1Th6f3L2
	 ASpsSU/sPQtsczxqZqXSYchASOAbboMk5tSwLnHDmZiASuj0xjHNGHE1IJLB0ALeCi1Yl
	 iw+oRDCJ922PnXhskNganwvO6cw4vzERFWv2ZTTfPwDEemidtwZtiQiuewZEXj33PUyGT
	 fHg8cb9jxBxBrbnfCsGmdTh+hdNT0j2aDgqEkRH9yAjFP8Kz0D2ERM/LnglxXo2nyugT0
	 Nx2L3yUIYH60v99q3rE9bk2XNI4rhgvzuJ3Z04r9cL/97OQsrpOJWU8GFLHdDws+2zw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 26AF51F000DA;
	Mon, 21 Dec 2026 21:37:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797889035;
	bh=/rI6fH8/p7+Mub8d5QjEaIEcKLiBMzz6Lo8U+7agAGY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lEUL3vvkU7hK5llD30TUX7UMD6njrxaZoRRLYDR2DdGE46NCfE13l3yRckkzH6tgU
	 8Vrd2VnbSx0WAr2nvpqHF3eC4qsZeoChPg3EyzGVrqOss5DDTJFG8tdFYomjqHEdiC
	 ELE+FIbtWu/M8ghJXsmXtLsq75Xx5S78jggH4u5yJhPVfjKoWqIg27b/tckM+Rma5f
	 g3r8u22uPtB4l/C9+M2obNDGr8YA2Txot7xw+4Z6VFDGi2u4aaJMO4YhYskutimOJE
	 8tjpUKjE1znRrrmPni8qYc4xFMpHyAZV51c/9cGdN0mt89t7wQHADIr3gFy1fusAP+
	 RYhEGS6yWDZiA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A734056493;
	Mon, 21 Dec 2026 21:37:14 +0000 (UTC)
From: Ahmet Zeren via B4 Relay <devnull+niko3x.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 00:37:10 +0300
Subject: [PATCH rtw-next v4 1/2] wifi: rtw88: use the rate, bandwidth and
 GI of injected frames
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
Message-Id: <20261222-b4-rtw88-inject-v4-1-c9bf511b7e30@proton.me>
References: <20261222-b4-rtw88-inject-v4-0-c9bf511b7e30@proton.me>
In-Reply-To: <20261222-b4-rtw88-inject-v4-0-c9bf511b7e30@proton.me>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org, Luka Gejak <luka.gejak@linux.dev>, 
 Bitterblue Smith <rtl8821cerfe2@gmail.com>, Martin <martin@rfdeck.de>, 
 linux-kernel@vger.kernel.org, Ahmet Zeren <niko3x@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797889033; l=4806;
 i=niko3x@proton.me; s=20261119; h=from:subject:message-id;
 bh=c/U9BVb3OMF65LzWTx7nN+AkWPnERDPbDUeUZrLB/iE=;
 b=SmWkiuD1W1cQ69dQCk3lWjg5FtODfAEthcMW52Ma4ODlAenM6p/stAai4R/7cMb4Vp0SmeU0h
 1EIH/Y9r774A4WzAwUG/NwyX6BYVh/SAFeiwv0gjqbu2ELTia2m0Xap
X-Developer-Key: i=niko3x@proton.me; a=ed25519;
 pk=J4zNm2pudzQ/wF+pQ8xO+wW6jpcNa9EJ2C1g4DUAjhM=
X-Endpoint-Received: by B4 Relay for niko3x@proton.me/20261119 with
 auth_id=1575
X-Original-From: Ahmet Zeren <niko3x@proton.me>
Reply-To: niko3x@proton.me
Content-Transfer-Encoding: 7bit

From: Ahmet Zeren <niko3x@proton.me>

Injected frames ignore the rate, bandwidth and guard interval requested
in their radiotap header. Data frames have no station, so USE_RATE is not
set and the firmware rate adaptation picks the rate. Management frames
are sent at the lowest basic rate.

Use the injected rate, bandwidth and guard interval and disable rate
fallback, like rtw89 does since commit e96abe4fd7cd ("wifi: rtw89:
consider data rate/bandwidth/GI for injected packets"). Injected frames
without a radiotap rate are unchanged.

Injected VHT frames also get the VHT rate ID that a station would get.
With the default legacy rate ID, injected VHT MCS8 frames never went
out on an RTL8812AU, while station frames fixed to VHT MCS8 did. Make
get_rate_id() non-static and rename it to rtw_get_rate_id() for this.

Tested-by: Martin <martin@rfdeck.de>
Signed-off-by: Ahmet Zeren <niko3x@proton.me>
---
 drivers/net/wireless/realtek/rtw88/main.c |  4 ++--
 drivers/net/wireless/realtek/rtw88/main.h |  1 +
 drivers/net/wireless/realtek/rtw88/tx.c   | 38 +++++++++++++++++++++++++++++++
 3 files changed, 41 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/main.c b/drivers/net/wireless/realtek/rtw88/main.c
index e0aee595e47..fd814bcc7d1 100644
--- a/drivers/net/wireless/realtek/rtw88/main.c
+++ b/drivers/net/wireless/realtek/rtw88/main.c
@@ -1040,7 +1040,7 @@ static u64 get_vht_ra_mask(struct ieee80211_sta *sta)
 	return ra_mask;
 }
 
-static u8 get_rate_id(u8 wireless_set, enum rtw_bandwidth bw_mode, u8 tx_num)
+u8 rtw_get_rate_id(u8 wireless_set, enum rtw_bandwidth bw_mode, u8 tx_num)
 {
 	u8 rate_id = 0;
 
@@ -1319,7 +1319,7 @@ void rtw_update_sta_info(struct rtw_dev *rtwdev, struct rtw_sta_info *si,
 	    sta->deflink.ht_cap.ht_supported)
 		tx_num = efuse->hw_cap.nss;
 
-	rate_id = get_rate_id(wireless_set, bw_mode, tx_num);
+	rate_id = rtw_get_rate_id(wireless_set, bw_mode, tx_num);
 
 	ra_mask &= rtw_rate_mask_rssi(si, wireless_set);
 	ra_mask = rtw_rate_mask_recover(ra_mask, ra_mask_bak);
diff --git a/drivers/net/wireless/realtek/rtw88/main.h b/drivers/net/wireless/realtek/rtw88/main.h
index f10733ddfd7..42d1bb4e36e 100644
--- a/drivers/net/wireless/realtek/rtw88/main.h
+++ b/drivers/net/wireless/realtek/rtw88/main.h
@@ -2271,6 +2271,7 @@ void rtw_chip_prepare_tx(struct rtw_dev *rtwdev);
 void rtw_vif_port_config(struct rtw_dev *rtwdev, struct rtw_vif *rtwvif,
 			 u32 config);
 void rtw_tx_report_purge_timer(struct timer_list *t);
+u8 rtw_get_rate_id(u8 wireless_set, enum rtw_bandwidth bw_mode, u8 tx_num);
 void rtw_update_sta_info(struct rtw_dev *rtwdev, struct rtw_sta_info *si,
 			 bool reset_ra_mask);
 void rtw_core_scan_start(struct rtw_dev *rtwdev, struct rtw_vif *rtwvif,
diff --git a/drivers/net/wireless/realtek/rtw88/tx.c b/drivers/net/wireless/realtek/rtw88/tx.c
index b2d800535d0..1afd32273f2 100644
--- a/drivers/net/wireless/realtek/rtw88/tx.c
+++ b/drivers/net/wireless/realtek/rtw88/tx.c
@@ -422,6 +422,41 @@ out:
 	}
 }
 
+static void rtw_tx_injected_pkt_info_update(struct rtw_dev *rtwdev,
+					    struct rtw_tx_pkt_info *pkt_info,
+					    struct ieee80211_tx_info *info)
+{
+	struct ieee80211_tx_rate *rate = &info->control.rates[0];
+	u8 nss, mcs;
+
+	if (!(info->control.flags & IEEE80211_TX_CTRL_RATE_INJECT))
+		return;
+
+	if (rate->flags & IEEE80211_TX_RC_80_MHZ_WIDTH)
+		pkt_info->bw = RTW_CHANNEL_WIDTH_80;
+	else if (rate->flags & IEEE80211_TX_RC_40_MHZ_WIDTH)
+		pkt_info->bw = RTW_CHANNEL_WIDTH_40;
+	else
+		pkt_info->bw = RTW_CHANNEL_WIDTH_20;
+
+	if (rate->flags & IEEE80211_TX_RC_VHT_MCS) {
+		nss = ieee80211_rate_get_vht_nss(rate);
+		mcs = ieee80211_rate_get_vht_mcs(rate);
+		pkt_info->rate = DESC_RATEVHT1SS_MCS0 + (nss - 1) * 10 + mcs;
+		pkt_info->rate_id = rtw_get_rate_id(WIRELESS_OFDM | WIRELESS_VHT,
+						    pkt_info->bw,
+						    rtwdev->efuse.hw_cap.nss);
+	} else if (rate->flags & IEEE80211_TX_RC_MCS) {
+		pkt_info->rate = DESC_RATEMCS0 + rate->idx;
+	} else {
+		pkt_info->rate = ieee80211_get_tx_rate(rtwdev->hw, info)->hw_value;
+	}
+
+	pkt_info->short_gi = rate->flags & IEEE80211_TX_RC_SHORT_GI;
+	pkt_info->use_rate = true;
+	pkt_info->dis_rate_fallback = true;
+}
+
 void rtw_tx_pkt_info_update(struct rtw_dev *rtwdev,
 			    struct rtw_tx_pkt_info *pkt_info,
 			    struct ieee80211_sta *sta,
@@ -449,6 +484,9 @@ void rtw_tx_pkt_info_update(struct rtw_dev *rtwdev,
 	else if (ieee80211_is_data(fc))
 		rtw_tx_data_pkt_info_update(rtwdev, pkt_info, sta, skb);
 
+	if (unlikely(info->flags & IEEE80211_TX_CTL_INJECTED))
+		rtw_tx_injected_pkt_info_update(rtwdev, pkt_info, info);
+
 	bmc = is_broadcast_ether_addr(hdr->addr1) ||
 	      is_multicast_ether_addr(hdr->addr1);
 

-- 
2.56.1


