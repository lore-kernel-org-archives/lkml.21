Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798449044;
	b=CLILin1ZCbp4p39e1/xkfBmSo2ZhsdAQFs51GUN7qLmTll/xI73LsT2ss1OpbpHf4wk7
	 m+M9i9yPs2zIese9f+0LYU62EfJeZe1PmIRHHFWjP5gA0nEC20AjuRCuxrQiypxRYi8NG
	 9WU/crhhpW2Z5YK3254F5ZEk6MHUf29+wlK4O/X0VU7UwS8yefTS6DyupAffc/4ct9a26
	 vuzj1ilMv7pZsaviHPUItxplWGKAG5rLXQyrlIJqFCG2Kwm0GQsOyzmqPoIYIhLL8sjTE
	 G87JI/27yRzgbLGU4pYy0KiB0OjNNhJ26R3jULqiFB1zPQ4Rn+FKLG1RdULTTJ1ot0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798449044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=COa3tVcaFp+jNTT+cwMeh9LOE5kbJcw2yMIr7AfJkqI=;
	b=0pC6vJ8GXErb5xIlx1PP1KjDG/9BXzBuGYqXzaeZOBOkDNUZ6aNfL8U9Uc51AyZnsFhz
	 +MdT2v4DS7B86Ru8LxCw1B2DJiHv9sakVxRokCi60okVtxDDm09xmZ830W9o6dj34fd8G
	 KxbuZWMjQEUGsNW2t2/U1B5o4+0TLuruBWPhMSZudR/cYGPALrtW1bS5pG2f+fVVWhBsi
	 c3dvsme54ul4XT3wnf1NGemY11hsBX6UwLlAZAXTlthLLJ29obJBycE3R6LtTJjOokbDV
	 dsMVVTLLF2KK0bCG7yh+rMrna10QF0paySEwNASCQoV3frFXjmjBgOLrb2xnpBSvq1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gVggGJiz;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 199A1606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:10:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 199A1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gVggGJiz
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so2827642c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 01:10:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798449043; x=1799053843; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=COa3tVcaFp+jNTT+cwMeh9LOE5kbJcw2yMIr7AfJkqI=;
        b=gVggGJizf0jFqfBuL6cUtoJm6cDAX5mvYsd/WnFzZJas2whUDP5x3fT+EXieVSO0X5
         JE+1i+dif0rSW7sCyvxufWedGKy1S0qlS/gW8krZhQ7R4esrDqNlMnah8TceYtzW0BAB
         2XLN57wHBHOlqCNEWTCYmp40GCY4Ft1gk2Z6D7H6gLpODW6B/JLG1yv/UPbimcH+89x7
         hcB0e+luYampBQWhO4zFHZ0tC6D6C0L7x3M7QNlykie6JERIUiFQl7mwI/jm9pGvrNKN
         +Q8uxhxcQ02rdbi8m1NCGxKjPUuY5Fwu3DWogRqXgJjQBrV9ZwilYQmgyEBvGBH6TtI6
         o9CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798449043; x=1799053843;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=COa3tVcaFp+jNTT+cwMeh9LOE5kbJcw2yMIr7AfJkqI=;
        b=l/Lm4uuMG4NpR9TOsgl6wsDC6fMA5Z33g/h0/lOZHYDoh9mui1PlXoFOYLdB7wOyic
         KCA+u0xbEyEPwvInREpF+ZUm3bfaYGoUKVxaS7uQ7/AUEbXR/EDtxOaX2K8FkwjHARy7
         YKwRJhbzTeT8r9iRtcHL6JBmkD4yVx4WU+O3hq6xr+o3tS3CO005EiEqCJCJggJm0WoY
         f72C77ggKi9zrBs6IeOMc1T4fzIlmSw5iFUBQyVxMZHfM/QPLCKkp6mHaC78k5xt4ggL
         Lw+opkS/wF/obgvert5El/0FRmQA5aNA2N2/CnyZzE/lU0YCFSRcu0Ed2cNUOhBQL2lH
         CyBw==
X-Forwarded-Encrypted: i=1; AL+hErGebpOZd8ul+i4oqjZeecx0JS+wS4H2QXO9Ccs2C3lQx8U/zT8jsXlDm+cEomcTy5OZpKgDIhcxSj6yLP8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEojpKoNvH5i+xRXrlKQfsIw38Ci6r1zS41zMEM4xJDoB4Nw9UF
	e3Zf8X9a4ySWtMG92kW25XJ1hVrHSZCc8ZlP7Wbnlg0rQdkWB65mWNpSP6GGEelukrw=
X-Gm-Gg: AZFdTZeHoCO5w9PkLcB+ONM1+ihuVrK4SizftAkR/eGynZNHJZu0viXwxTB1WNBWUnJ
	Oi4ST9ItBnZRSLZ1Xcjo9DTLxaAhQN7bRSj5xKM04jR3fLksNcwyfNnaAeS5awaeTkGFzOOKZFO
	mwF3UlMz1YPwoqeEkurmwJfflqs6xmPQFuP5LV/GmQJyMcWNj9+obARPN2rUUKzJFymzuBDlPbt
	z6t1n4YTOz2RRUTUtQKifHEiYUBAFxRNu8v40W8xjGXWPWxFs+c+bbRn1NZWlVSkvJMkbmyHcv1
	pXoaypADBct/l7GhSxtXSV/PfelvfcPjX+BcY06woYNPG0iKOPTOIE77BG6MoH3XquBibMxZKDm
	WM2Cw2AeyIGHM9T/BqoFMDPIPsCZtsDBFK/JXnGjWmLo+4I5fAaFeYErl3AvqtkTlOi8xfvZLZB
	9UMncTq2uQ4oWngEw21u7QBj1MqVsvuzUgtPn2bPEhvbDDgiXNETOwLWdCmcCI70k3ciKqGlE3G
	2N8qI/FNe78NnsiIoCXUy+s577D+5sTwArVLyhPqtIaOu4ftdMHhzBMSTWcL+GAEGpaWEJOYamX
	kjIGeJpF8Fbw0SuyZ82vD4KwAWH1ZdsQo5aGwNzp6M/Wu1LDe29F0TaBS913JtomIwKvg+07vWd
	e4CqXonTR985x4rrYbuBpW1zFLk4dJw==
X-Received: by 2002:a05:701a:cc5d:20b0:1c4:aa60:2f49 with SMTP id a92af1059eb24-1c9b7db3f34mr18815841c88.14.1798449043030;
        Mon, 28 Dec 2026 01:10:43 -0800 (PST)
Received: from tofu.. ([2407:8700:0:53ab:15a4:6025:1837:c459])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm85200362c88.0.2026.12.28.01.10.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:10:42 -0800 (PST)
From: Alan Almeida <alan241093@gmail.com>
To: Jes Sorensen <Jes.Sorensen@gmail.com>,
	Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	=?UTF-8?q?Krzysztof=20Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>,
	Mehmet Fide <mehmet.fide@gmail.com>
Subject: [PATCH rtw-next v2] wifi: rtl8xxxu: advance the DTIM count and buffer group frames on 8188e
Date: Mon, 28 Dec 2026 14:40:23 +0530
Message-ID: <20261228091023.69796-1-alan241093@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

In AP mode the driver uploads a beacon once and the chip repeats it. The
DTIM count in it never changes, the multicast bit of the TIM is never set,
and group addressed frames are sent right away. Stations in power save
sleep through most of them, ARP requests included.

rtw88 lets the hardware count (REG_DTIM_COUNTER_ROOT, 0x5a8), but the
8188e does not have that counter: 0x5a8 always reads back 0. What it does
have is a high queue that holds frames until the next beacon, whatever the
DTIM count of that beacon is.

So do it like mt76x02u: get a new beacon from mac80211 for every beacon
interval, halfway between two beacons according to the TSF, and let
mac80211 buffer the group addressed frames
(IEEE80211_HW_HOST_BROADCAST_PS_BUFFERING). Once a DTIM beacon has been
uploaded, put the buffered frames in the high queue, and the chip sends
them right after it.

Limit how much is queued per DTIM to what fits in the 12 ms ATIM window.
The frames go out at 1 Mbps, and about 10 frames with 60 bytes of payload
or a single one with 1400 bytes were seen per beacon. The rest waits in
mac80211, so it cannot fill the TX buffer of the chip.

This is only enabled for the 8188e, the other chips are not tested.

Signed-off-by: Alan Almeida <alan241093@gmail.com>
---
This applies on top of the AP mode series for the 8188e [1], which is not
merged yet.

v2:
 - no longer RFC
 - do not set control.vif, mac80211 has already set it (Ping-Ke)
 - test with three stations at once (Ping-Ke)
 - move the test results from the commit message to these notes
 - use lore links
 - drop the Assisted-by tag and disclose the LLM use here instead

v1: https://lore.kernel.org/linux-wireless/20261227204822.831800-1-alan241093@gmail.com/

Tested on RTL8188EUS (TL-WN722N v2/v3) with a DTIM period of 2, and with
[2] and [3] applied as well.

v2, three stations at once (mt7921u and two phones with the screen locked),
all three asleep in 22 of 36 samples and two of them in the other 14:

- The DTIM count is right in all 371 beacons. All 145 group addressed
  frames seen on air follow a DTIM beacon that has the multicast bit set.
- The mt7921u receives 40 of 40 broadcast frames.
- The phones answer 36 and 21 of 50 broadcast ARP requests. The requests
  they did not answer are on air as well. The second phone answered 16 of
  the first 17 and then only a few, I assume it went into a deeper sleep.

v1, one station at a time:

- A phone with the screen locked answers 45 and 48 of 50 broadcast ARP
  requests in two runs, and 5 of 50 without this change and [3].
- With a station asleep and 50 broadcast frames per second offered,
  mac80211 fills its buffer of 128 frames, no beacon update fails, and
  after that a station still joins in 0.4 s and answers 25 of 25 pings.

Stopping the AP can log "Failed to read beacon valid bit" once, when the
update runs after mac80211 has removed the beacon. The driver could do
that before this change too.

Not tested: channel switch announcements, other beacon intervals than 100,
and AP mode together with a second interface.

[1] https://lore.kernel.org/linux-wireless/20261215125548.2635981-1-mehmet.fide@gmail.com/
[2] https://lore.kernel.org/linux-wireless/20261220-rtw-next-v2-1-cd1e04506a1b@gmail.com/
[3] https://lore.kernel.org/linux-wireless/20261228082714.5882-1-alan241093@gmail.com/

LLM disclosure: Claude (claude-opus-5-6) was used to find the bug and to
write the patch, the commit message and the test scripts. I ran the tests
on my own hardware.

 8188e.c    |  1 +
 core.c     | 89 ++++++++++++++++++++++++++++++++++++++++++++++++++----
 rtl8xxxu.h |  7 +++++
 3 files changed, 91 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/8188e.c b/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
index 226bf74..4de51c9 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
@@ -1909,6 +1909,7 @@ struct rtl8xxxu_fileops rtl8188eu_fops = {
 	.gen2_thermal_meter = 1,
 	.hw_feature_report = 0,
 	.supports_ap = 1,
+	.sw_dtim = 1,
 	.max_macid_num = 32,
 	.max_sec_cam_num = 32,
 	.adda_1t_init = 0x0b1b25a0,
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/core.c b/drivers/net/wireless/realtek/rtl8xxxu/core.c
index 713ab67..01acc99 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
@@ -4530,7 +4530,9 @@ static int rtl8xxxu_set_tim(struct ieee80211_hw *hw, struct ieee80211_sta *sta,
 {
 	struct rtl8xxxu_priv *priv = hw->priv;
 
-	schedule_delayed_work(&priv->update_beacon_work, 0);
+	/* With sw_dtim the next periodic update picks up the new TIM. */
+	if (!priv->fops->sw_dtim)
+		schedule_delayed_work(&priv->update_beacon_work, 0);
 
 	return 0;
 }
@@ -5022,11 +5024,13 @@ rtl8xxxu_bss_info_changed(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 			rtl8xxxu_start_tx_beacon(priv);
 			schedule_delayed_work(&priv->update_beacon_work, 0);
 		} else {
+			if (priv->fops->sw_dtim)
+				cancel_delayed_work_sync(&priv->update_beacon_work);
 			rtl8xxxu_stop_tx_beacon(priv);
 		}
 	}
 
-	if (changed & BSS_CHANGED_BEACON)
+	if (changed & BSS_CHANGED_BEACON && bss_conf->enable_beacon)
 		schedule_delayed_work(&priv->update_beacon_work, 0);
 
 error:
@@ -5072,12 +5076,17 @@ static u32 rtl8xxxu_80211_to_rtl_queue(u32 queue)
 	return rtlqueue;
 }
 
-static u32 rtl8xxxu_queue_select(struct ieee80211_hdr *hdr, struct sk_buff *skb)
+static u32 rtl8xxxu_queue_select(struct rtl8xxxu_priv *priv,
+				 struct ieee80211_hdr *hdr, struct sk_buff *skb)
 {
+	struct ieee80211_tx_info *tx_info = IEEE80211_SKB_CB(skb);
 	u32 queue;
 
 	if (unlikely(ieee80211_is_beacon(hdr->frame_control)))
 		queue = TXDESC_QUEUE_BEACON;
+	else if (priv->fops->sw_dtim &&
+		 tx_info->flags & IEEE80211_TX_CTL_SEND_AFTER_DTIM)
+		queue = TXDESC_QUEUE_HIGH;
 	else if (ieee80211_is_mgmt(hdr->frame_control))
 		queue = TXDESC_QUEUE_MGNT;
 	else
@@ -5698,7 +5707,7 @@ static void rtl8xxxu_tx(struct ieee80211_hw *hw,
 	if (control && control->sta)
 		sta = control->sta;
 
-	queue = rtl8xxxu_queue_select(hdr, skb);
+	queue = rtl8xxxu_queue_select(priv, hdr, skb);
 
 	tx_desc = skb_push(skb, tx_desc_size);
 
@@ -5843,6 +5852,66 @@ static void rtl8xxxu_send_beacon_frame(struct ieee80211_hw *hw,
 		dev_err(dev, "%s: Failed to read beacon valid bit\n", __func__);
 }
 
+/*
+ * The chip sends the frames in the high queue right after the next beacon,
+ * whatever its DTIM count is, so hand them over only once the DTIM beacon is
+ * in place. What does not fit in the ATIM window stays in mac80211 until the
+ * next DTIM, otherwise the high queue fills up the TX buffer of the chip.
+ */
+static void rtl8xxxu_send_buffered_bc(struct ieee80211_hw *hw,
+				      struct ieee80211_vif *vif)
+{
+	struct sk_buff *skb, *next;
+	struct ieee80211_hdr *hdr;
+	u32 bytes = 0;
+
+	skb = ieee80211_get_buffered_bc(hw, vif);
+
+	while (skb) {
+		bytes += skb->len + RTL8XXXU_BC_OVERHEAD;
+		next = bytes < RTL8XXXU_BC_BYTES_PER_DTIM ?
+		       ieee80211_get_buffered_bc(hw, vif) : NULL;
+
+		if (!next) {
+			hdr = (struct ieee80211_hdr *)skb->data;
+			hdr->frame_control &= ~cpu_to_le16(IEEE80211_FCTL_MOREDATA);
+		}
+
+		rtl8xxxu_tx(hw, NULL, skb);
+		skb = next;
+	}
+}
+
+static u64 rtl8xxxu_read_tsf(struct rtl8xxxu_priv *priv)
+{
+	u32 low, high, high2;
+
+	high = rtl8xxxu_read32(priv, REG_TSFTR + 4);
+	low = rtl8xxxu_read32(priv, REG_TSFTR);
+	high2 = rtl8xxxu_read32(priv, REG_TSFTR + 4);
+	if (high != high2)
+		low = rtl8xxxu_read32(priv, REG_TSFTR);
+
+	return (u64)high2 << 32 | low;
+}
+
+/*
+ * The chip repeats the beacon it has been given, so mac80211 can only advance
+ * the DTIM count if the driver fetches a new beacon for every interval. The
+ * beacons are sent when the TSF is a multiple of the interval; do the next
+ * update halfway between two of them.
+ */
+static void rtl8xxxu_schedule_next_beacon(struct rtl8xxxu_priv *priv,
+					  struct ieee80211_vif *vif)
+{
+	u32 interval = ieee80211_tu_to_usec(vif->bss_conf.beacon_int);
+	u32 phase;
+
+	div_u64_rem(rtl8xxxu_read_tsf(priv), interval, &phase);
+	mod_delayed_work(system_percpu_wq, &priv->update_beacon_work,
+			 usecs_to_jiffies(interval + interval / 2 - phase));
+}
+
 static void rtl8xxxu_update_beacon_work_callback(struct work_struct *work)
 {
 	struct rtl8xxxu_priv *priv =
@@ -5860,10 +5929,16 @@ static void rtl8xxxu_update_beacon_work_callback(struct work_struct *work)
 			ieee80211_csa_finish(vif, 0);
 			return;
 		}
-		schedule_delayed_work(&priv->update_beacon_work,
-				      msecs_to_jiffies(vif->bss_conf.beacon_int));
+		if (!priv->fops->sw_dtim)
+			schedule_delayed_work(&priv->update_beacon_work,
+					      msecs_to_jiffies(vif->bss_conf.beacon_int));
 	}
 	rtl8xxxu_send_beacon_frame(hw, vif);
+
+	if (priv->fops->sw_dtim) {
+		rtl8xxxu_send_buffered_bc(hw, vif);
+		rtl8xxxu_schedule_next_beacon(priv, vif);
+	}
 }
 
 static inline bool rtl8xxxu_is_packet_match_bssid(struct rtl8xxxu_priv *priv,
@@ -8180,6 +8255,8 @@ static int rtl8xxxu_probe(struct usb_interface *interface,
 	ieee80211_hw_set(hw, AMPDU_AGGREGATION);
 	ieee80211_hw_set(hw, MFP_CAPABLE);
 	ieee80211_hw_set(hw, RX_INCLUDES_FCS);
+	if (priv->fops->sw_dtim)
+		ieee80211_hw_set(hw, HOST_BROADCAST_PS_BUFFERING);
 
 	wiphy_ext_feature_set(hw->wiphy, NL80211_EXT_FEATURE_CQM_RSSI_LIST);
 
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h b/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
index aebff0e..7d34b45 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
+++ b/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
@@ -1786,6 +1786,12 @@ struct rtl8xxxu_cfo_tracking {
 #define RTL8XXXU_MAX_MAC_ID_NUM	128
 #define RTL8XXXU_BC_MC_MACID	0
 #define RTL8XXXU_BC_MC_MACID1	1
+/*
+ * Group addressed frames go out at 1 Mbps, so a byte takes 8 us. This fills
+ * most of the 12 ms ATIM window. The overhead covers preamble and contention.
+ */
+#define RTL8XXXU_BC_BYTES_PER_DTIM	1200
+#define RTL8XXXU_BC_OVERHEAD		48
 #define RTL8XXXU_MAX_SEC_CAM_NUM	64
 
 struct rtl8xxxu_hw_feature {
@@ -2028,6 +2034,7 @@ struct rtl8xxxu_fileops {
 	u8 ustime_tsf_edca;
 	u16 max_aggr_num;
 	u8 supports_ap:1;
+	u8 sw_dtim:1;
 	u16 max_macid_num;
 	u16 max_sec_cam_num;
 	u32 adda_1t_init;
-- 
2.43.0

