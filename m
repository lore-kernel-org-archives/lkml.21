Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796070969;
	b=nAxIuVGr0NeCMrwraA4smT5nE3rb2rehExwF9m6FxZ4mPW3f4r0TEKJFbB6uNEDykQHY
	 bxCymbXa0BtMSS2mZMZng4v7sUVEgLZlWbehe7dLDCR/LFMBV+kTvZiR5h8aHl8VJLgTQ
	 fVIyJPbCxTVk2LnecwvXr4MRKvYWwUsc5O3bLYurVaJ9LrcmBN2mrwJHzrRgOi3nx3d5a
	 KXOiIlF304rDfmzPckKb3ltGUNH8fNhpbuI2xlSjYeW904+sSWyYR/KMZPAhDACKxnZ3a
	 pCi5G7LXzL16L4/eb7U7aDc1fKtxIOls3JRTU+3s6BdJ65NJt9WbinoFnTCM7kZ0eOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796070969;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5BbDopi6zlxRML00VupowPLqAU/6L1tJGpemuxwoQuk=;
	b=VYqtHr3/yW1a0Fi3gXLhP64BZ6qU9X9OXuGg/pJoQWQzNlSMrex833Lvgb2gJzdVCRnY
	 FqELkdE1K+mukeYZ51txMRYLG5lg8vLMfqvgN2HvGeTSsH2ijvrgsjxgcb7+p6LIWGsv0
	 lRCSolXQoG4T/tI+d3i//b+W/ks5nTlh54LXlkVnGIHhjZ+outWvh+3D+byvwdvoQPuWO
	 TE3R8TtN+GIcz2AIabCRFMk9uxhxjugzmlvpyCptlKOpa3OB1GusX4xHg3qYK069SrD4a
	 1OYgU68k9NsZySwRhX581DVEc2tJuG5lIQlq/eHSTIdhNExhUByfsFBktYufgQY+35g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CjAkPUkG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7789F606A320;
	Mon, 30 Nov 2026 20:36:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CjAkPUkG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796070968;
	b=QnZj7vQofsef07k/eKIlKb/ZsNt+FNLw+ELP7QJRqrfvnxa0bBWlbpe2v0BdTEmBBEmP
	 iQCGJjF4hH+QimzaeE34S5/aI/Yn6kYJ+jLGJgWVfZDtKAJnsvdF5hVdld2MxbsNAoUY0
	 MPrxJabRLUBSbwaSSHnoDFV75574E5UEdPoIBR6ITNUkdUBS3LiK7hoxrPcLxCJAd4oIv
	 BHuU5AYnATNrwt1nuQvFCNENOD/j5/3lc+BgZS6ChlkuPImzNlPiogvds1AQ56PfN42jG
	 v5YQqCZeSJUEivqXTt8WGt2U9DypGKeZPehE4mUa3CpoLEJ02Udo+TBXDwE8YPQP3tQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796070968;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5BbDopi6zlxRML00VupowPLqAU/6L1tJGpemuxwoQuk=;
	b=AJNqgWXTt0z7Gs+lbenf6en1XLVZ5hnSffDwL5p441gbrIPptcJSZ4xGJr17FKWVvTNF
	 MY09bD5Pu7C2x593th9dn/rfWMWGbGBurnWEkJ2da0VWEB//ere+6kkNu6oDZuBR3Bh9m
	 FxlHInaCxm6LKKZs6O6b/IGHSMYh2LthJ+5wJCpwLuqi3qiee1/C/Y39Uk1nQ/gI0crky
	 reEpDVhtkwollIFoGwXnORKevZlVuzaqHK4n15XTgd97QBLsFR5whKQYm6qQxjyR/TDuV
	 ZP8SPDUwMo8G9NtGSG7HnEFh1oYNz4wAhmnVsVqK7e7jw9kiNosnbVNvFkKCZ5Vqn2w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5EB7D1F00925;
	Mon, 30 Nov 2026 20:36:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796070968;
	bh=5BbDopi6zlxRML00VupowPLqAU/6L1tJGpemuxwoQuk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CjAkPUkGD99wT9MncEYc2t6gbE2HLjlMCdSVGyjd1d50UdNsYJ3W65IHjfDRiA2BK
	 +twS/oEwwbm8QJq18j9gjor67Pb48tsBLernrmAfKzNKTw5I8Q/brAC3j00bDClDBj
	 HPqLq9L9ANBKKY4qJ9Pu/0o+F0KN2VHsrOGhpad63F0p7JffPyPWfv4rIIxehTaG/g
	 MYP1WKGT0Sg8V+t0fJ4ofGQf3BRjKRrAbxakciobH8uSLIdmYu8N+xTaEwuIARvbF2
	 PCA5xLm+712Wi6wIoQAD8vWz534/WkVy2aasGIpvMawrHQs3eqtdXeRJMA5Lk2U/27
	 80jdRK+fMW56w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E8D024E9E1;
	Mon, 30 Nov 2026 20:36:01 +0000 (UTC)
From: Ahmet Zeren via B4 Relay <devnull+niko3x.proton.me@kernel.org>
Date: Mon, 30 Nov 2026 23:35:57 +0300
Subject: [PATCH RFT rtw-next v3 1/2] wifi: rtw88: use the rate, bandwidth
 and GI of injected frames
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
Message-Id: <20261130-b4-rtw88-inject-v3-1-d79a5bd7f7b5@proton.me>
References: <20261130-b4-rtw88-inject-v3-0-d79a5bd7f7b5@proton.me>
In-Reply-To: <20261130-b4-rtw88-inject-v3-0-d79a5bd7f7b5@proton.me>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org, Luka Gejak <luka.gejak@linux.dev>, 
 Bitterblue Smith <rtl8821cerfe2@gmail.com>, Martin <martin@rfdeck.de>, 
 linux-kernel@vger.kernel.org, Ahmet Zeren <niko3x@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796070961; l=4768;
 i=niko3x@proton.me; s=20261119; h=from:subject:message-id;
 bh=r0fIaJ00Y05QyFtsZmpI2POxI83MS2oN2FwvLzgGSgU=;
 b=e0jybLHwnUNdvaxiESLAbIYgXfSNzjeMHNv61nBFmaF5+h4g7IKrIBF17edZuR68FJnCNs59M
 tpVIHbqGuOVAK7YxeD0K3IeIzXOu62i4rIoBEfXI9vuj9ckUtXlwoe1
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

Signed-off-by: Ahmet Zeren <niko3x@proton.me>
---
 drivers/net/wireless/realtek/rtw88/main.c |  4 ++--
 drivers/net/wireless/realtek/rtw88/main.h |  1 +
 drivers/net/wireless/realtek/rtw88/tx.c   | 38 +++++++++++++++++++++++++++++++
 3 files changed, 41 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/main.c b/drivers/net/wireless/realtek/rtw88/main.c
index e2d37c300f7..6eeb139b716 100644
--- a/drivers/net/wireless/realtek/rtw88/main.c
+++ b/drivers/net/wireless/realtek/rtw88/main.c
@@ -1037,7 +1037,7 @@ static u64 get_vht_ra_mask(struct ieee80211_sta *sta)
 	return ra_mask;
 }
 
-static u8 get_rate_id(u8 wireless_set, enum rtw_bandwidth bw_mode, u8 tx_num)
+u8 rtw_get_rate_id(u8 wireless_set, enum rtw_bandwidth bw_mode, u8 tx_num)
 {
 	u8 rate_id = 0;
 
@@ -1316,7 +1316,7 @@ void rtw_update_sta_info(struct rtw_dev *rtwdev, struct rtw_sta_info *si,
 	    sta->deflink.ht_cap.ht_supported)
 		tx_num = efuse->hw_cap.nss;
 
-	rate_id = get_rate_id(wireless_set, bw_mode, tx_num);
+	rate_id = rtw_get_rate_id(wireless_set, bw_mode, tx_num);
 
 	ra_mask &= rtw_rate_mask_rssi(si, wireless_set);
 	ra_mask = rtw_rate_mask_recover(ra_mask, ra_mask_bak);
diff --git a/drivers/net/wireless/realtek/rtw88/main.h b/drivers/net/wireless/realtek/rtw88/main.h
index 44a1cd6bf74..c7402189294 100644
--- a/drivers/net/wireless/realtek/rtw88/main.h
+++ b/drivers/net/wireless/realtek/rtw88/main.h
@@ -2261,6 +2261,7 @@ void rtw_chip_prepare_tx(struct rtw_dev *rtwdev);
 void rtw_vif_port_config(struct rtw_dev *rtwdev, struct rtw_vif *rtwvif,
 			 u32 config);
 void rtw_tx_report_purge_timer(struct timer_list *t);
+u8 rtw_get_rate_id(u8 wireless_set, enum rtw_bandwidth bw_mode, u8 tx_num);
 void rtw_update_sta_info(struct rtw_dev *rtwdev, struct rtw_sta_info *si,
 			 bool reset_ra_mask);
 void rtw_core_scan_start(struct rtw_dev *rtwdev, struct rtw_vif *rtwvif,
diff --git a/drivers/net/wireless/realtek/rtw88/tx.c b/drivers/net/wireless/realtek/rtw88/tx.c
index 82c1af94f1c..e41c2724a16 100644
--- a/drivers/net/wireless/realtek/rtw88/tx.c
+++ b/drivers/net/wireless/realtek/rtw88/tx.c
@@ -407,6 +407,41 @@ out:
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
@@ -434,6 +469,9 @@ void rtw_tx_pkt_info_update(struct rtw_dev *rtwdev,
 	else if (ieee80211_is_data(fc))
 		rtw_tx_data_pkt_info_update(rtwdev, pkt_info, sta, skb);
 
+	if (unlikely(info->flags & IEEE80211_TX_CTL_INJECTED))
+		rtw_tx_injected_pkt_info_update(rtwdev, pkt_info, info);
+
 	bmc = is_broadcast_ether_addr(hdr->addr1) ||
 	      is_multicast_ether_addr(hdr->addr1);
 

-- 
2.56.1


