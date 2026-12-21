Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797889036;
	b=qCCkE3h59E8QnWblh2e+IUyT6DlDP1TlitTlomkCQa+frE0TAhUw0hZjCsLbdBcGKwR3
	 GNjQuPl64km5EzVHUpEUQ4IJCmTAMBw2IV2TURCoFD5zeEXXuiOyOo1LP4RAEl+3ATWd6
	 wMB5JehI2lX4w2WDaXAx+1x8NupfjKMdN+NX8aq3lCanChoc9/ypfwzbX8TD0uJQrf1f5
	 p4hpT48xeoyPaqIAaKq4RfLikBR9yKEY4EU0a0ODlf2l7oHxSFGSfoaPREAtlF8sjBSxd
	 twxLCCwOna2nMNwsZvIPlHGufLeq+Oo5sJ8rsNd5fu3oyB1MaathaqWBoNR9xEK1Tpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889036;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=V6td3Z0mT7nT0r8upUxYFzGRQEcC6t8aGfSZAo2uAoI=;
	b=VcBx/BSmX3134qMzzUDf1pA9NSRaqAgfyKlLyeuYBtzmB7Tjih6YrHieX1B8f9QUGy1A
	 HhuAer2uPXWhQFl/z1+q8HNkhJ92BrlX3/kDIygXbfeEUrGzp4Pubn7mnMMbnRARGBZI3
	 /lfosCmYQ1NaePIslYeHRc1R4eNmCYYMCOBmSyzV46aRPRV6yzTJoldr7dC40+wraN4Vx
	 L2k67vK2U9fnRFZFtJ5rltWMHV46OBk+8DUCmoVDdol+5AjwDDqWpnjOoS6uBdqv4N0cP
	 8Xyx9yDEcT9TTSX5LqOPFPrULUdyhhnZqO+LxjqRJTqf1sJeZKA0DVZvmvk2AwcQ3eA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BO6AmpCL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B189606A334;
	Mon, 21 Dec 2026 21:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BO6AmpCL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797889036;
	b=NutnLLI+Vz6ojaDIIcDNYOOV9jzTodYlAxYl24+Tz8gW1VMlSYS4s4FhGsgAT1KuHuJU
	 bt6RYKeOA240zO7uPrPLzjkuAfiR90cHmY/WilUvUIkDOIvpYA1ecCB/w5WIAs1Y+bXAG
	 7WT7JJVpjNRTk77Dd+IhhC6HhqluevHheyZgzQFw04z7ZmRB9CcgAfj9/TW7kvOlkNbxR
	 k3MH9rLfL9ZwZvFULUWeuM3rKofAHoJ2ctzOCyOL8gcMenJQ3lqOLYlCKbNypjudotPmF
	 +a/ZaxDCuYdGTjCoF2JHR/5ye71OLwgOloFJEHyAZ9fPbaGYbLlfJxFynARyfd2ZluA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797889036;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=V6td3Z0mT7nT0r8upUxYFzGRQEcC6t8aGfSZAo2uAoI=;
	b=yU6LmKUbpx1w2/RGa204xtLbID1/o1z7MACbwhu20d2/eoAviV+yH+Gg3dXVLVZ73R0+
	 VQ3ndnYRIXP5m0GnPbLxPDCg0W53XOyXEfQRgVeyEp8Cu2aY0bA+Dk8o9trZPpwzr51vI
	 cg6O8HGpKhpzfWWKMoX9StllPCLIH4yP4uzE+xLMwkF9IDAm/cIoI8cuCsEwbKi2uXlc+
	 cjAB+hW4Yl95iev98J+ZUWWlI121jT4DM6UKlnVUV0rWsPM94ZEIk5hZt2bJ/KiW6CYZK
	 oPkJRgc/cQG/qcIGcalSkq1dZMhulaIfW0q1MYvRQXtY0X7YU1oRAB1c2dGaEDP0FaA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5C66E1F000DB;
	Mon, 21 Dec 2026 21:37:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797889036;
	bh=V6td3Z0mT7nT0r8upUxYFzGRQEcC6t8aGfSZAo2uAoI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BO6AmpCLZQhxYCzjhVkSkxLEivEruOJp8gP+kqMBi6hkeYiGq7YpdNHkaf2iFx6Cb
	 cx1jxcTyJZpBZsRHGWcaGGFPS4ZpvRGLLpQ1aYOHTvBQeNxUeTt82nVMdzMz2bu1nr
	 QyPn8mAf7yfAArvF+ihMU8RTQJn8qKTVI7jyjwsRhQxh0TDu5OBMnEZ0lmbhVXJMwJ
	 vFNRGrkldl0BeJkIc/y/jOVffXD6Knxt93R8v85tW9wD3gys/BpD2DVdeDrdgvzUzB
	 rah7FT3wj4rIBEkRiYFOc0Im/01LLGunoZ6CMoLrpyu0gsZtefNjlE/n0qH3rFomVr
	 lyXm1wlU+UlKQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DC0D056495;
	Mon, 21 Dec 2026 21:37:14 +0000 (UTC)
From: Ahmet Zeren via B4 Relay <devnull+niko3x.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 00:37:11 +0300
Subject: [PATCH rtw-next v4 2/2] wifi: rtw88: honour the retry count and
 NO_ACK of injected frames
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
Message-Id: <20261222-b4-rtw88-inject-v4-2-c9bf511b7e30@proton.me>
References: <20261222-b4-rtw88-inject-v4-0-c9bf511b7e30@proton.me>
In-Reply-To: <20261222-b4-rtw88-inject-v4-0-c9bf511b7e30@proton.me>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org, Luka Gejak <luka.gejak@linux.dev>, 
 Bitterblue Smith <rtl8821cerfe2@gmail.com>, Martin <martin@rfdeck.de>, 
 linux-kernel@vger.kernel.org, Ahmet Zeren <niko3x@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797889033; l=7407;
 i=niko3x@proton.me; s=20261119; h=from:subject:message-id;
 bh=KJ2NteGFlilCDRuEj/mG6XLTLgujPVidO2UhqMvVMkA=;
 b=+M80Aj2rwGxDqzk5yVAFTL4KKVuyEBbCnofaqPH7ugZtRVqkl+TU7dUBTk7uH6v0AotCMs7eq
 Y3fDQ4x0rfgCFW23S/BAn8xw6ET8UjvMCsrjt5PjqjEC1GvdJEnBssx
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
frame is reported as "retry over" in the V0 report and as "retry drop"
in V1, so count those as sent too, but not frames dropped for their life
time or by the MAC.

rtw89 got similar changes in commit 92608bb5f14f ("wifi: rtw89: honor
ASSIGN_SEQ, retries, and NO_ACK for injected frames"). The retry limit
fields are at the same place as TXDESC40_RETRY_LIMIT_* in the
RTL8192EU/RTL8723BU TX descriptor of rtl8xxxu.

Tested-by: Martin <martin@rfdeck.de>
Signed-off-by: Ahmet Zeren <niko3x@proton.me>
---
 drivers/net/wireless/realtek/rtw88/fw.h   |  2 ++
 drivers/net/wireless/realtek/rtw88/main.c |  1 +
 drivers/net/wireless/realtek/rtw88/main.h |  3 +++
 drivers/net/wireless/realtek/rtw88/tx.c   | 24 ++++++++++++++++++++----
 drivers/net/wireless/realtek/rtw88/tx.h   |  2 ++
 5 files changed, 28 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/fw.h b/drivers/net/wireless/realtek/rtw88/fw.h
index 14bcddbd786..8bf6e076620 100644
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
index fd814bcc7d1..483caff50cb 100644
--- a/drivers/net/wireless/realtek/rtw88/main.c
+++ b/drivers/net/wireless/realtek/rtw88/main.c
@@ -2286,6 +2286,7 @@ int rtw_register_hw(struct rtw_dev *rtwdev, struct ieee80211_hw *hw)
 		max_tx_headroom += RTW_SDIO_DATA_PTR_ALIGN;
 
 	hw->extra_tx_headroom = max_tx_headroom;
+	hw->max_rate_tries = min(RTW_TX_DATA_RTY_LMT_MAX + 1, IEEE80211_MAX_TX_RETRY);
 	hw->queues = IEEE80211_NUM_ACS;
 	hw->txq_data_size = sizeof(struct rtw_txq);
 	hw->sta_data_size = sizeof(struct rtw_sta_info);
diff --git a/drivers/net/wireless/realtek/rtw88/main.h b/drivers/net/wireless/realtek/rtw88/main.h
index 42d1bb4e36e..e9dd1a9a198 100644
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
index 1afd32273f2..4ea937fc1f9 100644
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
@@ -235,13 +237,15 @@ void rtw_tx_report_enqueue(struct rtw_dev *rtwdev, struct sk_buff *skb, u8 sn)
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
@@ -255,6 +259,7 @@ void rtw_tx_report_handle(struct rtw_dev *rtwdev, struct sk_buff *skb, int src)
 	struct rtw_c2h_cmd *c2h;
 	struct sk_buff *cur, *tmp;
 	unsigned long flags;
+	bool retry_over;
 	u8 sn, st;
 	u8 *n;
 
@@ -263,9 +268,11 @@ void rtw_tx_report_handle(struct rtw_dev *rtwdev, struct sk_buff *skb, int src)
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
@@ -273,7 +280,8 @@ void rtw_tx_report_handle(struct rtw_dev *rtwdev, struct sk_buff *skb, int src)
 		n = (u8 *)IEEE80211_SKB_CB(cur)->status.status_driver_data;
 		if (*n == sn) {
 			__skb_unlink(cur, &tx_report->queue);
-			rtw_tx_report_tx_status(rtwdev, cur, st == 0);
+			rtw_tx_report_tx_status(rtwdev, cur, st == 0,
+						st == 0 || retry_over);
 			break;
 		}
 	}
@@ -429,6 +437,14 @@ static void rtw_tx_injected_pkt_info_update(struct rtw_dev *rtwdev,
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
index f5f14d2610a..1bc4ca8788a 100644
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


