Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376233;
	b=Z3bDB1Mpw3qRqWiW282QXxwBkIdFKeF7rrCg8hRNqw4/z6HkQHgsdNZd16vGlMEMPqBY
	 wmV0Ld2M3L82iQMXwEIJMuMyyJ6xOF75mhwlG7iG6VXCSs9z8TzoN9uNuNONaz7JSUafi
	 Sxj5rbtqjsMEC1vdQmyQwOH1SEA3JVrbn+4AmQo9f8h5kTLy9r7gkq/P0uG01iGhDJZ7Z
	 h178E4JttBOEpgaEmmRoa4eKkB4zPs2sr9W9SVnDzwGZn1/3Eh3F1f0r6XpqI6O/d0qVv
	 xpAy9B8Jrf/+bNV6VERIrfAoqZjC++8Sx0IwPZSPLF28wV9q/atV35MUopSLqQaHSrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Du23nv/6Hx/i1hs459/UrTzIjG2IrUvuTmqOgpRcYxw=;
	b=KICAldLGqAjmcFLFi+oaJ8D8c6L4Izu/MenrOHbJGCRqCKKikrhli2Cv43ms44t9DchS
	 uFOS6ytLQowEyjMZSehI+hMb3rPkHIyD+SZ3YLV5+vysVAgs7j80qoE0ZaeE+T0xCeGEr
	 hlEycHbfC/jDUh0FtyWEaSDOHjyLi2JlHbJNd7RqBrPduIlf0+yd5WNwYJnIL79DiOwHw
	 cFAl35O6GSSRn+8zTrSwKFX3wC7FtMQ+dROzTZQnM5+rO8qqsRvhPfqi52buVHWnh7Cbu
	 XzMjbtVMagZk8PNUx17rV/gLslQWTEsg/Zc1BhOTotXXX9GhAzZPs8h6zeHlOzWaEqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gli+E58E;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5925D606A680
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5925D606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gli+E58E
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so3621725e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 01:23:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796376231; x=1796981031; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Du23nv/6Hx/i1hs459/UrTzIjG2IrUvuTmqOgpRcYxw=;
        b=gli+E58EJGo9qF0SatWPAIrQoRVkwXvsp087Iwl9+WosXgwKIh0YRDZyNrpDmwcRrl
         FJ/DAFWXhzccj6tSk2vlakJPmVsCtI9N+mopM+sVBvhRm1KHaGH2U9KISqHeDjloQBSA
         /32NzuSl3igp2Eenuu0uCbKCjIuhDsIY8pfJU/2zeXuDf0w8oi4QwP6kBvI45rEaXslB
         kG+njYU2Mp9uPxkhMXfXz3rVHSvpSli44SbZx6TONOCpIVXGQSfZbuChbXzdU9TTyc5K
         C0EEP3YtMPCCRdERQRxZkxy3lyl3/B9bwyjg2algHmLEgWVC9atC0t9lr1+d29tahFTc
         F8cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376231; x=1796981031;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Du23nv/6Hx/i1hs459/UrTzIjG2IrUvuTmqOgpRcYxw=;
        b=cvQsj+cYfoB4FYbYZM5OibX9Z8wCmisXasB6HW1/NtNFpyxFAPLSpo/chKcayMXqXs
         MW1QAlfWT2ARPYHLUGL8j3nwJ13yvZc1GacBcGHp6pZcz3TaV/RQRpA5H22sR8YcSi8u
         Ycoxrm/3najbF+fQWzAIJ4zp03kuY6tvlsf6ALT+i5tXHZSyleQYfB62BBGA/9cP+x72
         4Pfx009aTsZQJoe3c3ESSiCJFs9k8/lmNVjMg9AeldKNNZ0J9M2CsdkecBJHNG2e29bu
         skzggxH2s5alFoU4E/R6j1cCdN3AYilfh82tMPB2bkwXBv1mWTrQLRGSaEj03t3f9BkW
         Vweg==
X-Forwarded-Encrypted: i=1; AL+hErHwfxjGDO5YsyIbJFdKCx/z6Y9hirVgUd0jnFXFcOPN/N9FAnOQD6H/DteMowcolSQV3hPCBFAhzXvhfMw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zjDo3nDr7ajaBLRD2qsDSndo4YCTPceDcJa47+W+CoEeCqkWx
	48HIOZaxKv/GUzBuBlqqe3Zrfr9Ce8fxC4Uamyj0s+GlCFNqoWYG9ZKl
X-Gm-Gg: AZFdTZdywG3UoO/n58BiEl9bWw40wxPLqHuVtEmDY3Y8VjJPPb6jyAWKTm0zhSbM6Pn
	DXnZaMm2WXhsvzoHSrN5MU+6UxRsEdcToUmLvXZliURbqi6BD4Yj0rhoh9rqTQmJNHQJjDB7692
	M8hWQglUDqQnwoPpmPj5ewBMJr+Orv1MCcAZeUPM+/v8dsrNXgrUHv60gSEYuAUThtgGYeW2CqF
	vyV3xqMB+AWvyeVTvtku89LC0mQLQudSuNvi4AoR+vrpRZFhStm8IoBp72wh47fmSJFd0EQz9M4
	eBZFt89K5LKcTXibpfpA2S8IU62aV/Qa+KaoM4krE/G1A5qeFrBdnRIpSceSjp/xquonPKZ3Kx7
	wCP4H79/9BICFW8Z6a/FYcBG6mZ16y2ViC4chFe/dLCiwzZvZsCBsuVhiiciF3DZ9zhCyBI0deP
	eYUpuXLG+fNnrgP6Z58nQbSkipWj3pJc1pzK45YOrGRkr5m65ack/kR7+6P6YsiMqEqaJEPbO/4
	o6fXFj5vC6SCWBlzPFraS2ueLD9GX+paKmhYgATplrfLohN6KPjOfhGnDBSCmkhbBBekCoha3fS
	VLgSLLYpcX/Z3/HAF87PXa8r0PNx/VvBW7A=
X-Received: by 2002:a05:600c:3e14:b0:4a7:7f3f:6f8e with SMTP id 5b1f17b1804b1-4bbeb601f56mr25542075e9.0.1796376230773;
        Fri, 04 Dec 2026 01:23:50 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a30absm143279705e9.10.2026.12.04.01.23.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:23:50 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Luka Gejak <luka.gejak@linux.dev>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next v18 2/3] wifi: rtw88: support channel switch in AP mode
Date: Fri,  4 Dec 2026 10:23:46 +0100
Message-ID: <20261204092347.2233531-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261204092347.2233531-1-mehmet.fide@gmail.com>
References: <20261204092347.2233531-1-mehmet.fide@gmail.com>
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

The firmware repeats the beacon of the first reserved page, so the
driver has to count a channel switch down itself. Do it in a delayed
work that downloads the page once per beacon interval, set
WIPHY_FLAG_HAS_CHANNEL_SWITCH, and calibrate after the channel change.
An AP refuses a switch while a second interface is up.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---

Notes:
    v18: check for NL80211_IFTYPE_AP (Ping-Ke); leave LPS before the
    calibration after a channel change (Sashiko); shorter commit message
    (Luka, Ping-Ke); Luka's Reviewed-by on v17 not carried (new LPS line)
    v17: phy_calibration() runs on any channel change outside a scan and
    outside an off-channel period while an AP is up or a station is
    associated, so also for a count of 0 or 1 and for a station that
    follows a switch (Luka); the switch_calibration op of v16 is gone
    (Ping-Ke)
    v16: the RTL8822B, RTL8821C and RTL8822C run the IQK of the new channel
    after a switch, the RTL8822C without GAPK and DPK (Luka); a switch is
    refused while a second interface is up (Luka)
    v15: the CSA state is in struct rtw_csa (Ping-Ke); the countdown no
    longer starts again after a WoWLAN resume, csa_wow_vif is gone
    (Ping-Ke)

 drivers/net/wireless/realtek/rtw88/fw.c       | 97 ++++++++++++++++++-
 drivers/net/wireless/realtek/rtw88/fw.h       |  5 +
 drivers/net/wireless/realtek/rtw88/mac80211.c | 59 +++++++++--
 drivers/net/wireless/realtek/rtw88/main.c     |  9 +-
 drivers/net/wireless/realtek/rtw88/main.h     |  9 ++
 5 files changed, 167 insertions(+), 12 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/fw.c b/drivers/net/wireless/realtek/rtw88/fw.c
index 4575073d0149..d85364cdedaa 100644
--- a/drivers/net/wireless/realtek/rtw88/fw.c
+++ b/drivers/net/wireless/realtek/rtw88/fw.c
@@ -1226,6 +1226,7 @@ static struct sk_buff *rtw_lps_pg_info_get(struct ieee80211_hw *hw)
 static struct sk_buff *rtw_get_rsvd_page_skb(struct ieee80211_hw *hw,
 					     struct rtw_rsvd_page *rsvd_pkt)
 {
+	struct ieee80211_mutable_offsets offs = {};
 	struct ieee80211_vif *vif;
 	struct rtw_vif *rtwvif;
 	struct sk_buff *skb_new;
@@ -1249,7 +1250,14 @@ static struct sk_buff *rtw_get_rsvd_page_skb(struct ieee80211_hw *hw,
 
 	switch (rsvd_pkt->type) {
 	case RSVD_BEACON:
-		skb_new = ieee80211_beacon_get_tim(hw, vif, &tim_offset, NULL, 0);
+		if (vif->bss_conf.csa_active) {
+			skb_new = ieee80211_beacon_get_template(hw, vif, &offs,
+								0);
+			tim_offset = offs.tim_offset;
+		} else {
+			skb_new = ieee80211_beacon_get_tim(hw, vif, &tim_offset,
+							   NULL, 0);
+		}
 		rsvd_pkt->tim_offset = tim_offset;
 		break;
 	case RSVD_PS_POLL:
@@ -1800,14 +1808,97 @@ int rtw_fw_download_rsvd_page(struct rtw_dev *rtwdev)
 	return ret;
 }
 
+bool rtw_fw_csa_active(struct rtw_dev *rtwdev)
+{
+	lockdep_assert_held(&rtwdev->mutex);
+
+	return !!rtwdev->csa.vif;
+}
+
+static void rtw_fw_csa_queue(struct rtw_dev *rtwdev, struct ieee80211_vif *vif)
+{
+	u32 interval = ieee80211_tu_to_usec(vif->bss_conf.beacon_int);
+	s64 delay;
+
+	rtwdev->csa.due = ktime_add_us(rtwdev->csa.due, interval);
+	delay = ktime_us_delta(rtwdev->csa.due, ktime_get());
+	ieee80211_queue_delayed_work(rtwdev->hw, &rtwdev->csa.beacon_work,
+				     usecs_to_jiffies(max(delay, 0)));
+}
+
+void rtw_fw_csa_start(struct rtw_dev *rtwdev, struct ieee80211_vif *vif,
+		      bool retry)
+{
+	lockdep_assert_held(&rtwdev->mutex);
+
+	if (rtwdev->csa.vif == vif ||
+	    !test_bit(RTW_FLAG_RUNNING, rtwdev->flags))
+		return;
+
+	rtwdev->csa.vif = vif;
+	rtwdev->csa.retry = retry;
+	rtwdev->csa.count = ieee80211_beacon_cntdwn_is_complete(vif, 0) ? 1 : 0;
+	rtwdev->csa.due = ktime_get();
+	rtw_fw_csa_queue(rtwdev, vif);
+}
+
+void rtw_fw_csa_stop(struct rtw_dev *rtwdev, struct ieee80211_vif *vif)
+{
+	lockdep_assert_held(&rtwdev->mutex);
+
+	if (!vif || rtwdev->csa.vif != vif)
+		return;
+
+	rtwdev->csa.vif = NULL;
+	cancel_delayed_work(&rtwdev->csa.beacon_work);
+}
+
 void rtw_fw_update_beacon_work(struct work_struct *work)
 {
 	struct rtw_dev *rtwdev = container_of(work, struct rtw_dev,
 					      update_beacon_work);
 
 	mutex_lock(&rtwdev->mutex);
-	rtw_fw_download_rsvd_page(rtwdev);
-	rtw_send_rsvd_page_h2c(rtwdev);
+
+	if (!rtw_fw_csa_active(rtwdev)) {
+		rtw_fw_download_rsvd_page(rtwdev);
+		rtw_send_rsvd_page_h2c(rtwdev);
+	}
+
+	mutex_unlock(&rtwdev->mutex);
+}
+
+void rtw_fw_csa_beacon_work(struct work_struct *work)
+{
+	struct rtw_dev *rtwdev = container_of(work, struct rtw_dev,
+					      csa.beacon_work.work);
+	struct ieee80211_vif *vif;
+	u8 count;
+
+	mutex_lock(&rtwdev->mutex);
+
+	vif = rtwdev->csa.vif;
+	if (!vif || !vif->bss_conf.csa_active)
+		goto out;
+
+	if (!rtwdev->csa.retry) {
+		if (rtwdev->csa.count == 1) {
+			ieee80211_csa_finish(vif, 0);
+			goto out;
+		}
+
+		count = ieee80211_beacon_update_cntdwn(vif, 0);
+		if (!count)
+			goto out;
+		rtwdev->csa.count = count;
+	}
+
+	rtwdev->csa.retry = !!rtw_fw_download_rsvd_page(rtwdev);
+	if (!rtwdev->csa.retry)
+		rtw_send_rsvd_page_h2c(rtwdev);
+	rtw_fw_csa_queue(rtwdev, vif);
+
+out:
 	mutex_unlock(&rtwdev->mutex);
 }
 
diff --git a/drivers/net/wireless/realtek/rtw88/fw.h b/drivers/net/wireless/realtek/rtw88/fw.h
index 48ad9ceab6ea..14bcddbd786d 100644
--- a/drivers/net/wireless/realtek/rtw88/fw.h
+++ b/drivers/net/wireless/realtek/rtw88/fw.h
@@ -863,7 +863,12 @@ void rtw_add_rsvd_page_pno(struct rtw_dev *rtwdev,
 void rtw_add_rsvd_page_sta(struct rtw_dev *rtwdev,
 			   struct rtw_vif *rtwvif);
 int rtw_fw_download_rsvd_page(struct rtw_dev *rtwdev);
+bool rtw_fw_csa_active(struct rtw_dev *rtwdev);
+void rtw_fw_csa_start(struct rtw_dev *rtwdev, struct ieee80211_vif *vif,
+		      bool retry);
+void rtw_fw_csa_stop(struct rtw_dev *rtwdev, struct ieee80211_vif *vif);
 void rtw_fw_update_beacon_work(struct work_struct *work);
+void rtw_fw_csa_beacon_work(struct work_struct *work);
 void rtw_send_rsvd_page_h2c(struct rtw_dev *rtwdev);
 int rtw_dump_drv_rsvd_page(struct rtw_dev *rtwdev,
 			   u32 offset, u32 size, u32 *buf);
diff --git a/drivers/net/wireless/realtek/rtw88/mac80211.c b/drivers/net/wireless/realtek/rtw88/mac80211.c
index b14d7fffb98f..8ec4198c9dff 100644
--- a/drivers/net/wireless/realtek/rtw88/mac80211.c
+++ b/drivers/net/wireless/realtek/rtw88/mac80211.c
@@ -95,8 +95,14 @@ static int rtw_ops_config(struct ieee80211_hw *hw, int radio_idx, u32 changed)
 		}
 	}
 
-	if (changed & IEEE80211_CONF_CHANGE_CHANNEL)
+	if (changed & IEEE80211_CONF_CHANGE_CHANNEL) {
 		rtw_set_channel(rtwdev);
+		if (!(hw->conf.flags & IEEE80211_CONF_OFFCHANNEL) &&
+		    (rtwdev->ap_active || rtw_is_assoc(rtwdev))) {
+			rtw_leave_lps(rtwdev);
+			rtw_chip_prepare_tx(rtwdev);
+		}
+	}
 
 	if ((changed & IEEE80211_CONF_CHANGE_IDLE) &&
 	    (hw->conf.flags & IEEE80211_CONF_IDLE) &&
@@ -246,6 +252,8 @@ static void rtw_ops_remove_interface(struct ieee80211_hw *hw,
 
 	mutex_lock(&rtwdev->mutex);
 
+	rtw_fw_csa_stop(rtwdev, vif);
+
 	rtw_leave_lps_deep(rtwdev);
 
 	rtw_txq_cleanup(rtwdev, vif->txq);
@@ -394,6 +402,7 @@ static void rtw_ops_bss_info_changed(struct ieee80211_hw *hw,
 	struct rtw_coex *coex = &rtwdev->coex;
 	struct rtw_coex_stat *coex_stat = &coex->stat;
 	u32 config = 0;
+	int ret;
 
 	mutex_lock(&rtwdev->mutex);
 
@@ -404,8 +413,10 @@ static void rtw_ops_bss_info_changed(struct ieee80211_hw *hw,
 		if (vif->cfg.assoc) {
 			rtw_coex_connect_notify(rtwdev, COEX_ASSOCIATE_FINISH);
 
-			rtw_fw_download_rsvd_page(rtwdev);
-			rtw_send_rsvd_page_h2c(rtwdev);
+			if (!rtw_fw_csa_active(rtwdev)) {
+				rtw_fw_download_rsvd_page(rtwdev);
+				rtw_send_rsvd_page_h2c(rtwdev);
+			}
 			rtw_fw_default_port(rtwdev, rtwvif);
 			rtw_coex_media_status_notify(rtwdev, vif->cfg.assoc);
 			if (rtw_bf_support)
@@ -450,8 +461,12 @@ static void rtw_ops_bss_info_changed(struct ieee80211_hw *hw,
 
 	if (changed & BSS_CHANGED_BEACON) {
 		rtw_set_dtim_period(rtwdev, conf->dtim_period);
-		rtw_fw_download_rsvd_page(rtwdev);
+		ret = rtw_fw_download_rsvd_page(rtwdev);
 		rtw_send_rsvd_page_h2c(rtwdev);
+		if (conf->csa_active)
+			rtw_fw_csa_start(rtwdev, vif, !!ret);
+		else
+			rtw_fw_csa_stop(rtwdev, vif);
 	}
 
 	if (changed & BSS_CHANGED_BEACON_ENABLED) {
@@ -461,6 +476,10 @@ static void rtw_ops_bss_info_changed(struct ieee80211_hw *hw,
 		else
 			rtw_write32_clr(rtwdev, REG_FWHW_TXQ_CTRL,
 					BIT_EN_BCNQ_DL);
+		if (!conf->enable_beacon)
+			rtw_fw_csa_stop(rtwdev, vif);
+		else if (conf->csa_active)
+			rtw_fw_csa_start(rtwdev, vif, rtwdev->csa.retry);
 	}
 	if (changed & BSS_CHANGED_CQM)
 		rtw_fw_beacon_filter_config(rtwdev, true, vif);
@@ -504,14 +523,32 @@ static void rtw_ops_stop_ap(struct ieee80211_hw *hw,
 	struct rtw_dev *rtwdev = hw->priv;
 
 	mutex_lock(&rtwdev->mutex);
+	rtw_fw_csa_stop(rtwdev, vif);
 	rtw_write32_clr(rtwdev, REG_TCR, BIT_TCR_UPDATE_HGQMD);
 	rtw_write16(rtwdev, REG_ATIMWND, ATIMWND_DEFAULT);
 	rtwdev->ap_active = false;
-	if (!rtw_core_check_sta_active(rtwdev))
+	if (!rtw_core_check_sta_active(rtwdev)) {
 		rtw_clear_op_chan(rtwdev);
+	} else {
+		rtw_fw_download_rsvd_page(rtwdev);
+		rtw_send_rsvd_page_h2c(rtwdev);
+	}
 	mutex_unlock(&rtwdev->mutex);
 }
 
+static int rtw_ops_pre_channel_switch(struct ieee80211_hw *hw,
+				      struct ieee80211_vif *vif,
+				      struct ieee80211_channel_switch *chsw)
+{
+	struct rtw_dev *rtwdev = hw->priv;
+
+	if (vif->type == NL80211_IFTYPE_AP &&
+	    bitmap_weight(rtwdev->hw_port, RTW_PORT_NUM) > 1)
+		return -EBUSY;
+
+	return 0;
+}
+
 static int rtw_ops_conf_tx(struct ieee80211_hw *hw,
 			   struct ieee80211_vif *vif,
 			   unsigned int link_id, u16 ac,
@@ -640,7 +677,8 @@ static int rtw_ops_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 	}
 
 	/* download new cam settings for PG to backup */
-	if (rtw_get_lps_deep_mode(rtwdev) == LPS_DEEP_MODE_PG)
+	if (rtw_get_lps_deep_mode(rtwdev) == LPS_DEEP_MODE_PG &&
+	    !rtw_fw_csa_active(rtwdev))
 		rtw_fw_download_rsvd_page(rtwdev);
 
 out:
@@ -860,6 +898,7 @@ static int rtw_ops_suspend(struct ieee80211_hw *hw,
 	int ret;
 
 	mutex_lock(&rtwdev->mutex);
+	rtw_fw_csa_stop(rtwdev, rtwdev->csa.vif);
 	ret = rtw_wow_suspend(rtwdev, wowlan);
 	if (ret)
 		rtw_err(rtwdev, "failed to suspend for wow %d\n", ret);
@@ -907,20 +946,23 @@ static int rtw_ops_hw_scan(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 	struct rtw_dev *rtwdev = hw->priv;
 	int ret;
 
+	guard(mutex)(&rtwdev->mutex);
+
+	if (rtw_fw_csa_active(rtwdev))
+		return -EBUSY;
+
 	if (!rtw_fw_feature_check(&rtwdev->fw, FW_FEATURE_SCAN_OFFLOAD))
 		return 1;
 
 	if (test_bit(RTW_FLAG_SCANNING, rtwdev->flags))
 		return -EBUSY;
 
-	mutex_lock(&rtwdev->mutex);
 	rtw_hw_scan_start(rtwdev, vif, req);
 	ret = rtw_hw_scan_offload(rtwdev, vif, true);
 	if (ret) {
 		rtw_hw_scan_abort(rtwdev);
 		rtw_err(rtwdev, "HW scan failed with status: %d\n", ret);
 	}
-	mutex_unlock(&rtwdev->mutex);
 
 	return ret;
 }
@@ -983,6 +1025,7 @@ const struct ieee80211_ops rtw_ops = {
 	.bss_info_changed	= rtw_ops_bss_info_changed,
 	.start_ap		= rtw_ops_start_ap,
 	.stop_ap		= rtw_ops_stop_ap,
+	.pre_channel_switch	= rtw_ops_pre_channel_switch,
 	.conf_tx		= rtw_ops_conf_tx,
 	.sta_add		= rtw_ops_sta_add,
 	.sta_remove		= rtw_ops_sta_remove,
diff --git a/drivers/net/wireless/realtek/rtw88/main.c b/drivers/net/wireless/realtek/rtw88/main.c
index 19b5c6f55daa..d9fbfebf5d43 100644
--- a/drivers/net/wireless/realtek/rtw88/main.c
+++ b/drivers/net/wireless/realtek/rtw88/main.c
@@ -1556,11 +1556,13 @@ void rtw_core_stop(struct rtw_dev *rtwdev)
 
 	clear_bit(RTW_FLAG_RUNNING, rtwdev->flags);
 	clear_bit(RTW_FLAG_FW_RUNNING, rtwdev->flags);
+	rtwdev->csa.vif = NULL;
 
 	mutex_unlock(&rtwdev->mutex);
 
 	cancel_work_sync(&rtwdev->c2h_work);
 	cancel_work_sync(&rtwdev->update_beacon_work);
+	cancel_delayed_work_sync(&rtwdev->csa.beacon_work);
 	cancel_delayed_work_sync(&rtwdev->watch_dog_work);
 	cancel_delayed_work_sync(&coex->bt_relink_work);
 	cancel_delayed_work_sync(&coex->bt_reenable_work);
@@ -1573,6 +1575,9 @@ void rtw_core_stop(struct rtw_dev *rtwdev)
 
 	mutex_lock(&rtwdev->mutex);
 
+	rtwdev->csa.vif = NULL;
+	cancel_delayed_work(&rtwdev->csa.beacon_work);
+
 	rtwdev->chip->ops->power_off(rtwdev);
 }
 
@@ -2176,6 +2181,7 @@ int rtw_core_init(struct rtw_dev *rtwdev)
 	INIT_WORK(&rtwdev->ips_work, rtw_ips_work);
 	INIT_WORK(&rtwdev->fw_recovery_work, rtw_fw_recovery_work);
 	INIT_WORK(&rtwdev->update_beacon_work, rtw_fw_update_beacon_work);
+	INIT_DELAYED_WORK(&rtwdev->csa.beacon_work, rtw_fw_csa_beacon_work);
 	INIT_WORK(&rtwdev->ba_work, rtw_txq_ba_work);
 	skb_queue_head_init(&rtwdev->c2h_queue);
 	skb_queue_head_init(&rtwdev->coex.queue);
@@ -2299,7 +2305,8 @@ int rtw_register_hw(struct rtw_dev *rtwdev, struct ieee80211_hw *hw)
 	hw->wiphy->available_antennas_rx = hal->antenna_rx;
 
 	hw->wiphy->flags |= WIPHY_FLAG_SUPPORTS_TDLS |
-			    WIPHY_FLAG_TDLS_EXTERNAL_SETUP;
+			    WIPHY_FLAG_TDLS_EXTERNAL_SETUP |
+			    WIPHY_FLAG_HAS_CHANNEL_SWITCH;
 
 	hw->wiphy->features |= NL80211_FEATURE_SCAN_RANDOM_MAC_ADDR;
 	hw->wiphy->max_scan_ssids = RTW_SCAN_MAX_SSIDS;
diff --git a/drivers/net/wireless/realtek/rtw88/main.h b/drivers/net/wireless/realtek/rtw88/main.h
index 1401eff4397c..73184e55c614 100644
--- a/drivers/net/wireless/realtek/rtw88/main.h
+++ b/drivers/net/wireless/realtek/rtw88/main.h
@@ -2061,6 +2061,14 @@ struct rtw_hw_scan_info {
 	u8 op_bw;
 };
 
+struct rtw_csa {
+	struct delayed_work beacon_work;
+	struct ieee80211_vif *vif;
+	ktime_t due;
+	u8 count;
+	bool retry;
+};
+
 struct rtw_dev {
 	struct ieee80211_hw *hw;
 	struct device *dev;
@@ -2096,6 +2104,7 @@ struct rtw_dev {
 	struct work_struct ips_work;
 	struct work_struct fw_recovery_work;
 	struct work_struct update_beacon_work;
+	struct rtw_csa csa;
 
 	/* used to protect txqs list */
 	spinlock_t txq_lock;
-- 
2.56.0

