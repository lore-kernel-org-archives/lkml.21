Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798641826;
	b=F7DUCbQDzNe8SZQ2pjKw4T1/6gWW0/JiLYzrMvkE0vkWCzofh/scYUs6tPsM5kTLcjoJ
	 OKSTU+kAVZ2lOsjOaltJQCgB30rVPO6fygCKYZLebvGRDZ2HP06QX6REKf0WTQkfeBH02
	 ozC4HMrRweeecP02YOMThuMIZGK8VGik/+5uf+kctHkwkg/xrjV/63vNy4GeE7syKiTwd
	 OSD5vl6DOofjl+6U087frWrGCYJLnMJbjo/Jmvjn7m+I5waUAZ6JdjZPdF4sgFKLLmwX2
	 /km34lDN8Zc1O2l224IvEdBSKw6FXvUy/fnUxWj3iWQR9vpSff/90AXDFOWJ6YMYP9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F6cOsXCRcjU/YgPN6rMlRkYSDHV0AYTMcooS10jEzJQ=;
	b=AyfprNBhC83qDBiKdLXRIBPBms3RQ+DKaP6qxF34gBIgZuKQ/fV/UF2UhvJdf1pijBGD
	 v7KOZSAI6RScuBBmRVt+5Ea5SZkkvoblc0aOFyCNgLQ5/xPBWVxDRMV5PCqj4PpVUWIUj
	 T+DjRZJbRG8BLY3BrKYc/d9+WosiZIW0sDrvOAJWrZiW1/TUcap1JcTs8saOD8Qw8UO5f
	 Y1S8k9F+OOzeYp3bPX5qJQdkXOLERLIAg6S3YvU0E1Ep8fpLqdvx9W3JCuaor5x7Nv8/g
	 /JLHM6pPY+x/DnAADfyQJmTnnqPQKbyZbcusjoAeSQfRZS+jmmUZRWZkjXu33jisnjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zvQS6TDB;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE2B9606A68E
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE2B9606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zvQS6TDB
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so3555846f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:43:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798641824; x=1799246624; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F6cOsXCRcjU/YgPN6rMlRkYSDHV0AYTMcooS10jEzJQ=;
        b=zvQS6TDBi3lSPHCk+co+pdHS7duTLP53sl8uhvbVLzGq1FUorZSG8Bn0P0WZyyhL07
         y4gtuoxGx2HSv4heFUW0j5T2I/xQp04CnXc239rixdJ51BEh2UjA3xe873IyFeGI8hbF
         JrM5io7SYxlWRCAu0LNv2OKMUXFiSDP2C6xH6mQcvQ/hlcag6cEAo8nNnPc9UiEGXexz
         E4o6qtr+aqRqy92eni5zvJP7u1/CNNs1z8ZM3kR8XMi2ePgeRmKbXI1z+DmnTK7BVnCs
         pIYNgnolGAg9PDdMucOkOp5UIPTvt+5qliKG20QPjITYb4k0YFrU44PuljoIlYFIRv0T
         Jvng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798641824; x=1799246624;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F6cOsXCRcjU/YgPN6rMlRkYSDHV0AYTMcooS10jEzJQ=;
        b=dInT3l6yAV8yNe9ES5FKr9hJP5WYpA28OO3u4ElCxENvBWE8ii/YSmna89qkF0WgHZ
         YkLmKhS3fTwuTvV3n+cEqxUwMSV85o9dMPwEC8MsV/baVK798+C1vLu5FV1l7URIrWMP
         TabVfErl1/Hdc20rE2yKdd1zoW+ISE2+kzl6Np7qJ/xpOlgkBXJ9AEk2Id/0sS++Dt78
         oNujxk7qL5TRus0AHAWVCYpjQKb+/YalFTcM2EhFbMtZJgzvvlfs7MwmdMpXvZdKKCk/
         w4HhXlCgum8wCaiU8oIvg74EfatQg74hRdF1R/p9sGtDLNHmWK/t+mBUR8oP7DA3+9i9
         xkKA==
X-Forwarded-Encrypted: i=1; AL+hErGTnIdaDyilBsU/3JA6FvlawlG2n+ChLpeePBoifOHGYR11P51trTssD2R/qv7Tb7jK7+GvEt2y3AkZ7I0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvHXveFJBvlep3WFNIg3PDM307F64fgMUSZBm39StlNGDZU5Sy
	ucmPOcs+Up91XrRocXcZ5DIQRMzZ77g2ZBgvHCLr4EDs2JYjOzK5Njwr
X-Gm-Gg: AZFdTZfQCDvZHO7TM1FEJ8QKCoGnbnoi+R/spWocLXLzXWpRZWwj8UM1eLTqDDSDqjY
	+YeMmE5qEWhv/z+h+NPyydJY0cpzs6PTJy8uPLKHNtccZ+Vzaqi6ikP2RN46hK8GDIRIu1tjcYU
	rbuVAmHnC/HmztAiYOEYz1MFbZe4scsTui4L90V78xDC6WHBCdkK9p0MxyrOH2UOrbvoOAEmlAi
	H7N94Mo6XLpmirto5VK6kA59VxSXo3pkyW7lxrawaVwwEN9RD+wuyYNVVKDuopDjH+d377OwJMT
	eGXbfArqrnMlfqCt5Hzz9KO+QKPoDhMpKNw/1REsPLlhMwH6pJCbBW/6rwY4Zr5GmWpbfNYvH0J
	LizGB36VH9BcFqu9YrrryoeoYHP6/pVwuJPlWIDSFajzhX6UH83tQnVXYcbq+R4GKpdFrEDk8TA
	qGIPyLTbZhdfcAwWZhTmL6wNOR3qcxTCYI1WSHXpjk86P2JphCaJYB/OSZNK9hz85nVO20bkBhk
	jyJQT0/Pq3vGR3Yrb6C9PDs0p1SrXWfm7itgguKJaLiE9tFM45Ftni6SEYp22zZ0zL7un/XKi/T
	jH3Wi7B7UGNnWTP1QhqCIuNVjj67YbnOQ4XlHtT1Y6ut+0EfMxELvDZq
X-Received: by 2002:a05:6000:290a:b0:4f1:3f54:2c5 with SMTP id ffacd0b85a97d-4f13f54033emr35718130f8f.42.1798641824160;
        Wed, 30 Dec 2026 06:43:44 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm65321046f8f.27.2026.12.30.06.43.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:43:43 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Luka Gejak <luka.gejak@linux.dev>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next v3 1/2] wifi: rtw88: raise the TBTT hold time while beaconing
Date: Wed, 30 Dec 2026 15:43:40 +0100
Message-ID: <20261230144342.3746453-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261230144342.3746453-1-mehmet.fide@gmail.com>
References: <20261230144342.3746453-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

A beacon that cannot start within the TBTT hold time (3.2 ms) is not
sent: next to a neighbour's 6.8 ms beacon an RTL8822BU AP lost 387 of
2210 beacons, 26 with 8.2 ms. Hold 8.2 ms while beaconing, at most a
quarter of the interval, and keep CSA downloads clear of the hold and
of the beacon that follows it.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---

Notes:
    v3: CSA guard is the hold plus the airtime of the downloaded beacon at
    the reserved page rate instead of 1.8 ms (Luka); rebased on rtw-next
    
    v2: hold capped at a quarter of the interval, 0x064 during a scan;
    CSA guard is the hold plus 1.8 ms instead of 5 ms; rebased on rtw-next
    
    Neighbour beacon (1 Mb/s, 829 bytes) starting -6..+2 ms around our
    TBTT, 300 s runs, and full CSA countdowns (count 5, 30 min), 0x064 vs
    the new hold:
    
              lost beacons           full countdowns
      8822BU  387/2210 -> 26/2164    95/117 -> 104/120
      8821CU  170/738  -> 12/730     64/108 ->  91/115
      8822CE  149/752  -> 64/733     (third AP 3.4 ms after our TBTT)
    
    Full countdowns with the v3 guard, v2 the same day: 8822BU 122/141
    (125/143), 8821CU 107/128 (98/126).
    
    Hold read back right at 15-100 TU, after a stop and a FW recovery.
    
    RFC: https://lore.kernel.org/linux-wireless/20261119102953.4035731-1-mehmet.fide@gmail.com/

 drivers/net/wireless/realtek/rtw88/fw.c       | 32 +++++++++++++++----
 drivers/net/wireless/realtek/rtw88/mac80211.c |  6 +++-
 drivers/net/wireless/realtek/rtw88/main.c     | 27 ++++++++++++++++
 drivers/net/wireless/realtek/rtw88/main.h     |  3 ++
 drivers/net/wireless/realtek/rtw88/reg.h      |  4 +++
 5 files changed, 64 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/fw.c b/drivers/net/wireless/realtek/rtw88/fw.c
index f13c68e622e7..48a905d5968a 100644
--- a/drivers/net/wireless/realtek/rtw88/fw.c
+++ b/drivers/net/wireless/realtek/rtw88/fw.c
@@ -1772,6 +1772,17 @@ static int rtw_download_beacon(struct rtw_dev *rtwdev, struct sk_buff *beacon)
 	return ret;
 }
 
+static u32 rtw_fw_bcn_airtime(struct rtw_dev *rtwdev, u32 len)
+{
+	len += FCS_LEN;
+
+	/* 1 Mb/s with the long preamble on 2.4 GHz, 6 Mb/s on 5 GHz */
+	if (rtwdev->hal.current_band_type == RTW_BAND_2G)
+		return 192 + len * 8;
+
+	return 20 + DIV_ROUND_UP(22 + len * 8, 24) * 4;
+}
+
 int rtw_fw_download_rsvd_page(struct rtw_dev *rtwdev)
 {
 	struct sk_buff *beacon = NULL;
@@ -1802,6 +1813,8 @@ int rtw_fw_download_rsvd_page(struct rtw_dev *rtwdev)
 		goto free;
 	}
 
+	rtwdev->bcn_airtime = rtw_fw_bcn_airtime(rtwdev, beacon->len);
+
 free:
 	dev_kfree_skb(beacon);
 	kfree(buf);
@@ -1817,7 +1830,6 @@ bool rtw_fw_csa_active(struct rtw_dev *rtwdev)
 }
 
 #define RTW_CSA_TBTT_MARGIN_US	10000
-#define RTW_CSA_TBTT_AFTER_US	5000
 
 static u64 rtw_fw_read_tsf(struct rtw_dev *rtwdev)
 {
@@ -1839,9 +1851,15 @@ static u32 rtw_fw_csa_margin(u32 interval)
 	return min_t(u32, RTW_CSA_TBTT_MARGIN_US, interval / 4);
 }
 
-static u32 rtw_fw_csa_after(u32 interval)
+static u32 rtw_fw_csa_guard(struct rtw_dev *rtwdev, u32 interval)
+{
+	return rtw_tbtt_hold_us(interval) + rtwdev->bcn_airtime;
+}
+
+static u32 rtw_fw_csa_after(struct rtw_dev *rtwdev, u32 interval)
 {
-	return max_t(u32, rtw_fw_csa_margin(interval), RTW_CSA_TBTT_AFTER_US);
+	return max_t(u32, rtw_fw_csa_margin(interval),
+		     rtw_fw_csa_guard(rtwdev, interval));
 }
 
 static u32 rtw_fw_csa_hold(struct rtw_dev *rtwdev, u32 interval)
@@ -1849,10 +1867,10 @@ static u32 rtw_fw_csa_hold(struct rtw_dev *rtwdev, u32 interval)
 	u32 rem;
 
 	div_u64_rem(rtw_fw_read_tsf(rtwdev), interval, &rem);
-	if (rem < RTW_CSA_TBTT_AFTER_US)
-		return rtw_fw_csa_after(interval) - rem;
+	if (rem < rtw_fw_csa_guard(rtwdev, interval))
+		return rtw_fw_csa_after(rtwdev, interval) - rem;
 	if (interval - rem < rtw_fw_csa_margin(interval))
-		return interval - rem + rtw_fw_csa_after(interval);
+		return interval - rem + rtw_fw_csa_after(rtwdev, interval);
 
 	return 0;
 }
@@ -1866,7 +1884,7 @@ static void rtw_fw_csa_queue(struct rtw_dev *rtwdev, struct ieee80211_vif *vif)
 	delay = interval - rem;
 	if (delay < rtw_fw_csa_margin(interval))
 		delay += interval;
-	delay += rtw_fw_csa_after(interval);
+	delay += rtw_fw_csa_after(rtwdev, interval);
 
 	ieee80211_queue_delayed_work(rtwdev->hw, &rtwdev->csa.beacon_work,
 				     usecs_to_jiffies(delay));
diff --git a/drivers/net/wireless/realtek/rtw88/mac80211.c b/drivers/net/wireless/realtek/rtw88/mac80211.c
index 0349fc5bc5cd..8e0b4383c198 100644
--- a/drivers/net/wireless/realtek/rtw88/mac80211.c
+++ b/drivers/net/wireless/realtek/rtw88/mac80211.c
@@ -460,9 +460,12 @@ static void rtw_ops_bss_info_changed(struct ieee80211_hw *hw,
 			coex_stat->wl_beacon_interval = conf->beacon_int;
 		else if ((vif->type == NL80211_IFTYPE_AP ||
 			  vif->type == NL80211_IFTYPE_ADHOC) &&
-			 rtwvif->port == RTW_PORT_0)
+			 rtwvif->port == RTW_PORT_0) {
 			rtw_write16(rtwdev, REG_MBSSID_BCN_SPACE,
 				    conf->beacon_int);
+			if (conf->enable_beacon)
+				rtw_core_set_tbtt_hold(rtwdev, true);
+		}
 	}
 
 	if (changed & BSS_CHANGED_BEACON) {
@@ -484,6 +487,7 @@ static void rtw_ops_bss_info_changed(struct ieee80211_hw *hw,
 		else
 			rtw_write32_clr(rtwdev, REG_FWHW_TXQ_CTRL,
 					BIT_EN_BCNQ_DL);
+		rtw_core_set_tbtt_hold(rtwdev, conf->enable_beacon);
 		if (!conf->enable_beacon)
 			rtw_fw_csa_stop(rtwdev, vif);
 		else if (conf->csa_active)
diff --git a/drivers/net/wireless/realtek/rtw88/main.c b/drivers/net/wireless/realtek/rtw88/main.c
index e0aee595e470..6c142b4f2672 100644
--- a/drivers/net/wireless/realtek/rtw88/main.c
+++ b/drivers/net/wireless/realtek/rtw88/main.c
@@ -2484,17 +2484,44 @@ bool rtw_core_check_sta_active(struct rtw_dev *rtwdev)
 	return false;
 }
 
+static u32 rtw_tbtt_hold_time(u32 interval)
+{
+	return clamp_t(u32, interval / 4 / TBTT_HOLD_TIME_UNIT_US,
+		       TBTT_HOLD_TIME_STOP_BCN, TBTT_HOLD_TIME_BCN);
+}
+
+u32 rtw_tbtt_hold_us(u32 interval)
+{
+	return rtw_tbtt_hold_time(interval) * TBTT_HOLD_TIME_UNIT_US;
+}
+
+void rtw_core_set_tbtt_hold(struct rtw_dev *rtwdev, bool beaconing)
+{
+	u32 hold = TBTT_HOLD_TIME_STOP_BCN;
+	u16 bcn_int;
+
+	if (beaconing) {
+		bcn_int = rtw_read16(rtwdev, REG_MBSSID_BCN_SPACE);
+		hold = rtw_tbtt_hold_time(ieee80211_tu_to_usec(bcn_int));
+	}
+
+	rtw_write32_mask(rtwdev, REG_TBTT_PROHIBIT, BIT_MASK_TBTT_HOLD_TIME_AP,
+			 hold);
+}
+
 void rtw_core_enable_beacon(struct rtw_dev *rtwdev, bool enable)
 {
 	if (!rtwdev->ap_active)
 		return;
 
 	if (enable) {
+		rtw_core_set_tbtt_hold(rtwdev, true);
 		rtw_write32_set(rtwdev, REG_BCN_CTRL, BIT_EN_BCN_FUNCTION);
 		rtw_write8_clr(rtwdev, REG_TXPAUSE, BIT_HIGH_QUEUE);
 	} else {
 		rtw_write32_clr(rtwdev, REG_BCN_CTRL, BIT_EN_BCN_FUNCTION);
 		rtw_write8_set(rtwdev, REG_TXPAUSE, BIT_HIGH_QUEUE);
+		rtw_core_set_tbtt_hold(rtwdev, false);
 	}
 }
 
diff --git a/drivers/net/wireless/realtek/rtw88/main.h b/drivers/net/wireless/realtek/rtw88/main.h
index f10733ddfd76..a2afe45a83fb 100644
--- a/drivers/net/wireless/realtek/rtw88/main.h
+++ b/drivers/net/wireless/realtek/rtw88/main.h
@@ -2104,6 +2104,7 @@ struct rtw_dev {
 	struct work_struct fw_recovery_work;
 	struct work_struct update_beacon_work;
 	struct rtw_csa csa;
+	u32 bcn_airtime;
 
 	/* used to protect txqs list */
 	spinlock_t txq_lock;
@@ -2305,6 +2306,8 @@ void rtw_update_channel(struct rtw_dev *rtwdev, u8 center_channel,
 			enum rtw_bandwidth bandwidth);
 void rtw_core_port_switch(struct rtw_dev *rtwdev, struct ieee80211_vif *vif);
 bool rtw_core_check_sta_active(struct rtw_dev *rtwdev);
+u32 rtw_tbtt_hold_us(u32 interval);
+void rtw_core_set_tbtt_hold(struct rtw_dev *rtwdev, bool beaconing);
 void rtw_core_enable_beacon(struct rtw_dev *rtwdev, bool enable);
 void rtw_set_ampdu_factor(struct rtw_dev *rtwdev, struct ieee80211_vif *vif,
 			  struct ieee80211_bss_conf *bss_conf);
diff --git a/drivers/net/wireless/realtek/rtw88/reg.h b/drivers/net/wireless/realtek/rtw88/reg.h
index fc717ff603e3..bf870947dfe2 100644
--- a/drivers/net/wireless/realtek/rtw88/reg.h
+++ b/drivers/net/wireless/realtek/rtw88/reg.h
@@ -492,6 +492,10 @@
 #define BIT_DIS_STBC_CFE	BIT(8)
 #define REG_TBTT_PROHIBIT	0x0540
 #define BIT_SHIFT_TBTT_HOLD_TIME_AP 8
+#define BIT_MASK_TBTT_HOLD_TIME_AP GENMASK(19, 8)
+#define TBTT_HOLD_TIME_UNIT_US	32
+#define TBTT_HOLD_TIME_STOP_BCN	0x064
+#define TBTT_HOLD_TIME_BCN	0x0ff
 #define REG_RD_NAV_NXT		0x0544
 #define REG_NAV_PROT_LEN	0x0546
 #define REG_BCN_CTRL		0x0550
-- 
2.56.0

