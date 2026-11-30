Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796070972;
	b=AtHv3juqXATPBm7DZt0VduxYDSh6GloQID0ufBMVD97JefM8Kg8F81lTMMpOQxMTc9Zj
	 c26zTfxDiU/w4EmDSdM1WNLfRnRoWWvK3zeBlfbLNS4XBNhPSeogcZojPB5A3qoE4IKo9
	 M/dChMTz0mBr2tmPQKYMJd8GhGfmw//4hpAtJ22RMAmpbB+qOTVDdDuPnrzJkJJ+sfLrx
	 VhQFoEzDt7wGMAIdpyNMgMCb7vdorZSFCUYErTCju2+XT9dnNRj3/cbheRYzPimSGwnX9
	 mcstAiNmSrFPsFv3fS0cs/L/RWvefFWj4HsG9u6bBeUydmL+TZubRZJ4yRXWId5+1Sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796070972;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4ITl8/V1JmljUnxNbhQgKsYNk0iB1KOfr5YTTLPUM1g=;
	b=rXFmkx2glcRDGL96ONe0L8x+tYbdAWxibt+kmKjJqXt7AwORKhVkGIZ0XmYMHMrbz6Yt
	 TG22znfgoJo6333qJTEEiyL02k27giGj8z3tPpSYfdgT74J201qt22f7qXNL/K1ruIme5
	 KfWi+YpS6DU7E7r3L81A05xNT8njtVinaacR2MCFX3AQPmQJpO2VviudEvcF5oFa1vEKM
	 qVtOLXxWl9Y0oilLa4VSQRYoFnYzf/DwBhYrvuVT5yuk3tcjCk7qDiZO1xrT4STSX8WDN
	 4CS9/LGGunYAdP9jJPjuS1FydjgyLopWH/JWzYxMuRGWv6kv/X7dsq7zpmHjFieFlVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KurJsQzj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81C1B606A32A;
	Mon, 30 Nov 2026 20:36:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KurJsQzj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796070971;
	b=G/Cv921m4VKCGMJjsGG3Jvu1GLECikwZJD7P6SbGOzNfs3WjH15Ectx2rFZu/w+gNw9S
	 eaj3Oxg7BcgxbZ+cPt6VHjrjsa2BQSWFEasAATCSEBc1GtwWQXYHli0f2jn6ovsLCGvNz
	 kvR/hD4ADJrGZzxDSIhXxM5RQ+va6n46rns+E0aS6VCuO5AnAhiQ4QI0arT0zwc9w/zpW
	 U8H1H+zib4RfylelZzpKT4Fh0IfWDiYfw31a3r599bVyj3g1+6fzAZk0/oaKt34NACgI/
	 x2SZj6mKkNvvT5ZsHE/6SCaEa79a4F7V94BwmgPnFcbG+YepP3LfkI6UuizngRDncrA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796070971;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4ITl8/V1JmljUnxNbhQgKsYNk0iB1KOfr5YTTLPUM1g=;
	b=ieVbOz4AMVNB7tCHwHB5qGlisPc1Vvi+F0YpREfHdMje+wApxtA/sdsdRoAkveqGG7/V
	 Dn9nE/jagI4BsvEXurPkAB9pVZ8lTA3FAi8OkPLRgInZ/aw1UGQKk5IgImxkKw4Ag0RpM
	 vrdm485Wb8wSQzocvEcBpAQjz/3eMDiSW9/cuBuOKeedOJfu9rk7wW1FEIP0wS5UdMsqU
	 AvtxGR/EHl9z8EkuZZepVusTQgLt/ij/mczi1vjrcQCc2t4qm2/etFDZyYxSis5j8r4FH
	 3LN4uvzdCtyAr1Qj6JH2yj8RN8s2KbqL1WGp/Bx7Go3N/x37rutI8w6gVTk7+x+68ow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 85C911F00926;
	Mon, 30 Nov 2026 20:36:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796070971;
	bh=4ITl8/V1JmljUnxNbhQgKsYNk0iB1KOfr5YTTLPUM1g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KurJsQzjboN4obDmZO8KwsWpZYh7y3j4rpxaUpTaYYmD4Fxs2MMyjdrxvIjBXdr28
	 Vud8dyCYOU3/9d4lktKgzei4Y7/8aqu3g1WzD3cY54jXbnBHPHkA8u+0F9Newc1FUN
	 Zk/Sf7ZLAQWWz3jiCasHlTEJwMJaPJuya1MCkwotSi/SgGWjstoi9Wk3lx5R4z9cuK
	 UExgavOAapTvSsSGUyL6GxEzTN/uyMm5XUqNp2BqroBBs67XF9Lna0l4pFJ8327kDM
	 jtzEf4VvRC2sbdDBaZA/X191Aa2nv7SiWWh0Mc/rBP999xy5oCYM4PPMmDcPakeYzK
	 VogoTs0alUVMQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1A89D4E9E5;
	Mon, 30 Nov 2026 20:36:02 +0000 (UTC)
From: Ahmet Zeren via B4 Relay <devnull+niko3x.proton.me@kernel.org>
Date: Mon, 30 Nov 2026 23:35:58 +0300
Subject: [PATCH RFT rtw-next v3 2/2] wifi: rtw88: honour the retry count
 and NO_ACK of injected frames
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
Message-Id: <20261130-b4-rtw88-inject-v3-2-d79a5bd7f7b5@proton.me>
References: <20261130-b4-rtw88-inject-v3-0-d79a5bd7f7b5@proton.me>
In-Reply-To: <20261130-b4-rtw88-inject-v3-0-d79a5bd7f7b5@proton.me>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org, Luka Gejak <luka.gejak@linux.dev>, 
 Bitterblue Smith <rtl8821cerfe2@gmail.com>, Martin <martin@rfdeck.de>, 
 linux-kernel@vger.kernel.org, Ahmet Zeren <niko3x@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796070961; l=7397;
 i=niko3x@proton.me; s=20261119; h=from:subject:message-id;
 bh=Em4iN40rtm2s1/MF1Y98dfp9p9+gBQvI6WE+okPs+00=;
 b=amg0M2MZMKBtzCgLi8zLLu7+WSPS4XqQqIQMNN9WtcgJYQI2Szv/GGVPZgfUwQQAg9oA3sAzK
 FDRNQ7iLeHeA2Ud4G5Yl8SyswAa/0xsU5NTczeRWkETCmhCh7wnyp7c
X-Developer-Key: i=niko3x@proton.me; a=ed25519;
 pk=J4zNm2pudzQ/wF+pQ8xO+wW6jpcNa9EJ2C1g4DUAjhM=
X-Endpoint-Received: by B4 Relay for niko3x@proton.me/20261119 with
 auth_id=1575
X-Original-From: Ahmet Zeren <niko3x@proton.me>
Reply-To: niko3x@proton.me
Content-Transfer-Encoding: 7bit

From: Ahmet Zeren <niko3x@proton.me>

max_rate_tries is not set, so mac80211 clamps the radiotap retry count
of injected frames to zero, and the TX descriptor retry limit is never
programmed. Injected unicast frames, even NO_ACK ones, are retried up to
the default limit, so frames to an absent station stall injection. The
TX report path reports NO_ACK frames as acked or failed rather than
IEEE80211_TX_STAT_NOACK_TRANSMITTED.

Limit max_rate_tries by both the TX descriptor retry limit and
IEEE80211_MAX_TX_RETRY, and program the descriptor retry limit for
injected frames: no retries for NO_ACK frames, otherwise the radiotap
retry count if the frame has a usable radiotap rate. In the TX report,
report NO_ACK frames that were sent as IEEE80211_TX_STAT_NOACK_TRANSMITTED,
including non-injected group addressed frames. An unacked unicast NO_ACK
frame is reported as "retry over" in the V0 report, and going by the
report format as "retry drop" in V1, so count those as sent too, but
not frames dropped for their life time or by the MAC.

rtw89 got similar changes in commit 92608bb5f14f ("wifi: rtw89: honor
ASSIGN_SEQ, retries, and NO_ACK for injected frames"). The retry limit
fields are at the same place as TXDESC40_RETRY_LIMIT_* in the
RTL8192EU/RTL8723BU TX descriptor of rtl8xxxu.

Signed-off-by: Ahmet Zeren <niko3x@proton.me>
---
 drivers/net/wireless/realtek/rtw88/fw.h   |  2 ++
 drivers/net/wireless/realtek/rtw88/main.c |  1 +
 drivers/net/wireless/realtek/rtw88/main.h |  3 +++
 drivers/net/wireless/realtek/rtw88/tx.c   | 24 ++++++++++++++++++++----
 drivers/net/wireless/realtek/rtw88/tx.h   |  2 ++
 5 files changed, 28 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/fw.h b/drivers/net/wireless/realtek/rtw88/fw.h
index 48ad9ceab6e..acbc332260a 100644
--- a/drivers/net/wireless/realtek/rtw88/fw.h
+++ b/drivers/net/wireless/realtek/rtw88/fw.h
@@ -369,8 +369,10 @@ struct rtw_fw_hdr_legacy {
 /* C2H */
 #define GET_CCX_REPORT_SEQNUM_V0(c2h_payload)	(c2h_payload[6] & 0xfc)
 #define GET_CCX_REPORT_STATUS_V0(c2h_payload)	(c2h_payload[0] & 0xc0)
+#define CCX_REPORT_STATUS_V0_RETRY_OVER		BIT(7)
 #define GET_CCX_REPORT_SEQNUM_V1(c2h_payload)	(c2h_payload[8] & 0xfc)
 #define GET_CCX_REPORT_STATUS_V1(c2h_payload)	(c2h_payload[9] & 0xc0)
+#define CCX_REPORT_STATUS_V1_RETRY_DROP		0x40
 
 #define GET_SCAN_REPORT_RETURN_CODE(c2h_payload)	(c2h_payload[2] & 0xff)
 
diff --git a/drivers/net/wireless/realtek/rtw88/main.c b/drivers/net/wireless/realtek/rtw88/main.c
index 6eeb139b716..34d65f73de2 100644
--- a/drivers/net/wireless/realtek/rtw88/main.c
+++ b/drivers/net/wireless/realtek/rtw88/main.c
@@ -2276,6 +2276,7 @@ int rtw_register_hw(struct rtw_dev *rtwdev, struct ieee80211_hw *hw)
 		max_tx_headroom += RTW_SDIO_DATA_PTR_ALIGN;
 
 	hw->extra_tx_headroom = max_tx_headroom;
+	hw->max_rate_tries = min(RTW_TX_DATA_RTY_LMT_MAX + 1, IEEE80211_MAX_TX_RETRY);
 	hw->queues = IEEE80211_NUM_ACS;
 	hw->txq_data_size = sizeof(struct rtw_txq);
 	hw->sta_data_size = sizeof(struct rtw_sta_info);
diff --git a/drivers/net/wireless/realtek/rtw88/main.h b/drivers/net/wireless/realtek/rtw88/main.h
index c7402189294..0acc6b4d4f2 100644
--- a/drivers/net/wireless/realtek/rtw88/main.h
+++ b/drivers/net/wireless/realtek/rtw88/main.h
@@ -625,6 +625,9 @@ struct rtw_tx_pkt_info {
 	bool stbc;
 	bool ldpc;
 	bool dis_rate_fallback;
+	bool rty_lmt_en;
+	u8 data_rty_lmt;
+#define RTW_TX_DATA_RTY_LMT_MAX	0x3f
 	bool bmc;
 	bool use_rate;
 	bool ls;
diff --git a/drivers/net/wireless/realtek/rtw88/tx.c b/drivers/net/wireless/realtek/rtw88/tx.c
index e41c2724a16..d7760732ba1 100644
--- a/drivers/net/wireless/realtek/rtw88/tx.c
+++ b/drivers/net/wireless/realtek/rtw88/tx.c
@@ -68,7 +68,9 @@ void rtw_tx_fill_tx_desc(struct rtw_dev *rtwdev,
 		      le32_encode_bits(pkt_info->nav_use_hdr, RTW_TX_DESC_W3_NAVUSEHDR) |
 		      le32_encode_bits(pkt_info->ampdu_factor, RTW_TX_DESC_W3_MAX_AGG_NUM);
 
-	tx_desc->w4 = le32_encode_bits(pkt_info->rate, RTW_TX_DESC_W4_DATARATE);
+	tx_desc->w4 = le32_encode_bits(pkt_info->rate, RTW_TX_DESC_W4_DATARATE) |
+		      le32_encode_bits(pkt_info->rty_lmt_en, RTW_TX_DESC_W4_RTY_LMT_EN) |
+		      le32_encode_bits(pkt_info->data_rty_lmt, RTW_TX_DESC_W4_DATA_RTY_LMT);
 
 	if (rtwdev->chip->old_datarate_fb_limit)
 		tx_desc->w4 |= le32_encode_bits(0x1f, RTW_TX_DESC_W4_DATARATE_FB_LIMIT);
@@ -220,13 +222,15 @@ void rtw_tx_report_enqueue(struct rtw_dev *rtwdev, struct sk_buff *skb, u8 sn)
 EXPORT_SYMBOL(rtw_tx_report_enqueue);
 
 static void rtw_tx_report_tx_status(struct rtw_dev *rtwdev,
-				    struct sk_buff *skb, bool acked)
+				    struct sk_buff *skb, bool acked, bool sent)
 {
 	struct ieee80211_tx_info *info;
 
 	info = IEEE80211_SKB_CB(skb);
 	ieee80211_tx_info_clear_status(info);
-	if (acked)
+	if (sent && info->flags & IEEE80211_TX_CTL_NO_ACK)
+		info->flags |= IEEE80211_TX_STAT_NOACK_TRANSMITTED;
+	else if (acked)
 		info->flags |= IEEE80211_TX_STAT_ACK;
 	else
 		info->flags &= ~IEEE80211_TX_STAT_ACK;
@@ -240,6 +244,7 @@ void rtw_tx_report_handle(struct rtw_dev *rtwdev, struct sk_buff *skb, int src)
 	struct rtw_c2h_cmd *c2h;
 	struct sk_buff *cur, *tmp;
 	unsigned long flags;
+	bool retry_over;
 	u8 sn, st;
 	u8 *n;
 
@@ -248,9 +253,11 @@ void rtw_tx_report_handle(struct rtw_dev *rtwdev, struct sk_buff *skb, int src)
 	if (src == C2H_CCX_TX_RPT) {
 		sn = GET_CCX_REPORT_SEQNUM_V0(c2h->payload);
 		st = GET_CCX_REPORT_STATUS_V0(c2h->payload);
+		retry_over = st == CCX_REPORT_STATUS_V0_RETRY_OVER;
 	} else {
 		sn = GET_CCX_REPORT_SEQNUM_V1(c2h->payload);
 		st = GET_CCX_REPORT_STATUS_V1(c2h->payload);
+		retry_over = st == CCX_REPORT_STATUS_V1_RETRY_DROP;
 	}
 
 	spin_lock_irqsave(&tx_report->q_lock, flags);
@@ -258,7 +265,8 @@ void rtw_tx_report_handle(struct rtw_dev *rtwdev, struct sk_buff *skb, int src)
 		n = (u8 *)IEEE80211_SKB_CB(cur)->status.status_driver_data;
 		if (*n == sn) {
 			__skb_unlink(cur, &tx_report->queue);
-			rtw_tx_report_tx_status(rtwdev, cur, st == 0);
+			rtw_tx_report_tx_status(rtwdev, cur, st == 0,
+						st == 0 || retry_over);
 			break;
 		}
 	}
@@ -414,6 +422,14 @@ static void rtw_tx_injected_pkt_info_update(struct rtw_dev *rtwdev,
 	struct ieee80211_tx_rate *rate = &info->control.rates[0];
 	u8 nss, mcs;
 
+	if (info->flags & IEEE80211_TX_CTL_NO_ACK) {
+		pkt_info->rty_lmt_en = true;
+		pkt_info->data_rty_lmt = 0;
+	} else if (info->control.flags & IEEE80211_TX_CTRL_RATE_INJECT) {
+		pkt_info->rty_lmt_en = true;
+		pkt_info->data_rty_lmt = rate->count - 1;
+	}
+
 	if (!(info->control.flags & IEEE80211_TX_CTRL_RATE_INJECT))
 		return;
 
diff --git a/drivers/net/wireless/realtek/rtw88/tx.h b/drivers/net/wireless/realtek/rtw88/tx.h
index a68ba3b1215..d2489a5bbb4 100644
--- a/drivers/net/wireless/realtek/rtw88/tx.h
+++ b/drivers/net/wireless/realtek/rtw88/tx.h
@@ -49,6 +49,8 @@ struct rtw_tx_desc {
 #define RTW_TX_DESC_W3_MAX_AGG_NUM GENMASK(21, 17)
 #define RTW_TX_DESC_W4_DATARATE GENMASK(6, 0)
 #define RTW_TX_DESC_W4_DATARATE_FB_LIMIT GENMASK(12, 8)
+#define RTW_TX_DESC_W4_RTY_LMT_EN BIT(17)
+#define RTW_TX_DESC_W4_DATA_RTY_LMT GENMASK(23, 18)
 #define RTW_TX_DESC_W4_RTSRATE GENMASK(28, 24)
 #define RTW_TX_DESC_W5_DATA_SHORT BIT(4)
 #define RTW_TX_DESC_W5_DATA_BW GENMASK(6, 5)

-- 
2.56.1


