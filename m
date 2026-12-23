Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028480;
	b=lFJDmH5xDJmsmQC+6JBQH86GOfSHVCDam/JHgymuf3z6KKOkuaWrpglAABGhpr3U7A47
	 GKieFGTE53nmbi/rG4n/PEiIV3mPm1gapNw42eaOqMhb8nbIsC7QjIQhwJjw8wAPbJ7p1
	 NbINR5LfQYoS98Jc+kTcUqVGNFf/9xkj/Lj8rYpsRCNVYMHbYdxZkakGy9Wz6HiGpTq8u
	 UX5x7FlSaryXhwzBvb32Bke8z04wtZM3ZrmlM6mf1ya5qVZqqELpbp2Dv3LTH0HgqpYzG
	 n9shXLCRo9jleW5voy+sPpJ73KK94rRaQhkv//hln51qo5y2VQtLqUYEK7TUXDRixeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KYzBxHI6YIvwkuEWHbbbIzjv0F4YMc3b/+5W0DE2WIs=;
	b=XQjpTeWabCpybwIVBP00RK3o+uAYhsU3yYHJTMz2c688/1omuN9sWyBzl/6RedVBTAWq
	 rzizARfeZsSlM6bKkG51J7HxqJpRpztyv2M4sMVPUGtc22GRo4N6dp6ZiZ85Fadp9avhv
	 KirngkHYQrtM+Gru2OEU0OVfsx0+JSjhUWYx1IVqwRBcewNUlVIZFeLCnfdd4jkRm2rrT
	 FuX5saEk3EzG89rL3kFqy+SXB2nPOdwmsjPt6/v/R5ePAZrf/xn/JqzCGNYlBRR5g6zlD
	 NH6le9A/RdQZEjoSJWPriDCQN3PUSaoIcEWfhntVAT4MDCtdCjsGcdiZXk/dgwivBkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Ej+1IXo3;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E5D1606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E5D1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Ej+1IXo3
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5678b92ac1so263330366b.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028478; x=1798633278; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KYzBxHI6YIvwkuEWHbbbIzjv0F4YMc3b/+5W0DE2WIs=;
        b=Ej+1IXo3p4v2ou8uV5Ft4GeiagYUodpnY8AHOlgJ9LlZtTSHBzRfVen4B/f79uS229
         QQyuwDntWK9u7/6Mh3S3CmgCg3uOzXLP7q+3nZdgNwBt21h23aS3lSOh8IaoBLLOoR/s
         rJ8W5HR9Mww1+NNfxXfGX9JbJrJxc412WKwRx3Nhk7wc+Ae4Iv+N+cfMNmpPjJ/0Hb7G
         amEikPuyB0DAarn4vErRVAgfcRi24Vpv5l09ZcBS0oLHR/CfjWpkpOuYvgQ+m4f26GQD
         wQRxf72phLPBvMn9kC+2NdTHpMF7PLisxASVWgIss8J8sZVynWttx6D6aWWINTPwpgbg
         uhng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028478; x=1798633278;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KYzBxHI6YIvwkuEWHbbbIzjv0F4YMc3b/+5W0DE2WIs=;
        b=n5Oh2UuMsZlWhLfor0fLH9DScLzHyiobkEQxujp5z8eELCRQ+A3WcppwhhTf0xxcw3
         a5BnkeGjmDscVK9LJEnYBSEQNjbU2108SFqvyoDYkwAD4TLBrP1ghadBm7clWwavfDtw
         E9W8fWdU95OSocHDLYRFdehbKkVXWbDJu+DUnPiABMqV6xctssB+gEgFo08+reWlzYaF
         k3Xzc8xiRnnoo67TFETJ7tvPD/9TwvvueoXZ+0N8fuJeBJbLw8iuZT0iDSCEIkBb1OLM
         43WGiWgGyATMyqZ3r06ZShAGv2BN1Cg5Rz013rS2U/ALAb9zR5lyZXcnFAm698D/vNCu
         Y3yA==
X-Forwarded-Encrypted: i=1; AL+hErHDOw3KcTUPvCmubLf0CWK4/KZgyh89R7AoPPq1g+HHk0m/cIIH5wPRDnXsUfTje5ngXfrLAe/DI4Q472I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsOBiTNCmOyBrNqwkAUjv/yPge934j2d3eZcEPDfTyiuQVrGah
	gbWVNRyFRwAFCSlbKtPEfunBOyx82mmE/xAXRo3OXtTGXYS9ssvyO6RQSHctVG0HFw==
X-Gm-Gg: AZFdTZeDmmTz+rqpA7HCY9FNR3jxoT4fd+s3GYn5w1mJYSCJHNSYSwOJpamCjayi7Ha
	FfSze3S1XlPV4ncgBRVzWEbFXEEMRXcbQ5OZ21bar2UHqKW8nFppzfpZoKZMBBRkEu/NmlBZjoU
	gEEmVP+F8Rp7aLbspOW976sS3MeBynqgF0525mMEGgWwiqxYb++WDaCCISz5gQz2WRucyzCWekw
	SxSTqqmgXM05q80QT0kJ10WKjBnzQyEQCVGqPI1W+QIn5A6Clg07QPhTlYkYMA/hDH493mP6BFD
	WYYwAU23mD4a9lrMuKc8qYH9NmY+ll+OlR/RG1uMnncatTUPkH7MeDsM9vFsMg2fOC2gVNsYYxB
	X90Mpq7LCe5Oln6fW18S4qCaBvl9BXZkh96/uPMiF/bBoP7wLSzlggEiyJZzaE9VTfms7/50I52
	8lIsE0ZDIz3v2HirnE60jdTqgR2thIryscrup//jY5NyN6VSMAPwC/ZXknyGYdGEcGbv4XRMWyU
	cG/9Z4Tncq5kUhi75ZjymPZhQD+qejGd0UuR5pfxwUZIxr/9Fgt9Va0ntftEbwzfu0pZU4f6WlC
	kg59yVnZBSlGqAZ7ciodPrFzvgXouIUm/lgBCI2Op6zdEP6MlBjJdAHCCmINNnbKg1mCuTvWJQk
	wZegJIQRr9MXvzBIS7MNglDyN7LPalC5RPn12Jb332lRgFjAg2O8ZJb9N7iiJpj/OrKGgXWQouj
	7tl/VO43Ei71JTJzY1cq9HtDK7SgWc2pR+85uaDxi23S4gkXXoDzTEvFeOQHtI2vtpEbR38Q5ct
	mVcUoUygW7pGMUGud7zGbCqoe8eBjGulauhh6Z9lohPn9KQ4yaDjFknwaRwt7mpaB7zS8LdPVX9
	H1Cw23Qt7y1leQ4jr6XVyA5aZDk06NhfCReRBcVAhPkB75QPGiKgUJY=
X-Received: by 2002:a17:907:2d22:b0:c55:678c:5cf0 with SMTP id a640c23a62f3a-c59ea80202emr378338266b.13.1798028477788;
        Wed, 23 Dec 2026 04:21:17 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm330889566b.24.2026.12.23.04.21.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:17 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>,
	Aditya Kumar Singh <aditya.kumar.singh@oss.qualcomm.com>,
	Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 1/7] wifi: ath11k: report radar hits during a channel switch
Date: Wed, 23 Dec 2026 13:21:09 +0100
Message-ID: <42276d3aae2720433916c90b4ac5980cee67d737.1798010044.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010044.git.julius@bairaktaris.de>
References: <cover.1798010044.git.julius@bairaktaris.de>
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

The firmware can report radar while mac80211 switches the channel context
of an AP: on the old channel until the vdev is restarted, on the new one
from then on. ath11k passes the hit to ieee80211_radar_detected() without
a context, which marks every context the driver knows, except those that
replace another one. During the switch only the old context is marked. It
is freed before the work that handles the mark gets the wiphy mutex.

A hit on the new channel is then lost, and the AP keeps transmitting on a
channel with radar. A hit on the old channel is lost as well, and the
channel stays available although it has to be left alone for 30 minutes.

Handle the event in a wiphy work, which runs after the switch. Find the
context by the frequency in the event and report the hit for this context
only. If the frequency belongs to the channel that was left, mark that
channel unavailable. If the channel is not known, report every context as
before.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.h | 13 ++++
 drivers/net/wireless/ath/ath11k/mac.c  | 85 ++++++++++++++++++++++++++
 drivers/net/wireless/ath/ath11k/mac.h  |  1 +
 drivers/net/wireless/ath/ath11k/wmi.c  |  2 +-
 4 files changed, 100 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef24..52326c9db6aac 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -790,6 +790,19 @@ struct ath11k {
 	struct ath11k_spectral spectral;
 #endif
 	bool dfs_block_radar_events;
+
+	/* Radar hits wait here for the wiphy mutex, so that a channel switch
+	 * in progress is over when they are reported.
+	 */
+	struct wiphy_work radar_work;
+	/* protected by data_lock, 0 when the channel is not known */
+	u32 radar_freq;
+	bool radar_pending;
+	/* The channel that a switch left while a radar hit was waiting,
+	 * protected by the wiphy mutex.
+	 */
+	struct cfg80211_chan_def prev_chandef;
+
 	struct ath11k_thermal thermal;
 	u32 vdev_id_11d_scan;
 	struct completion completed_11d_scan;
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..524dcbbddd7a9 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6807,6 +6807,9 @@ static void ath11k_mac_op_stop(struct ieee80211_hw *hw, bool suspend)
 
 	synchronize_rcu();
 
+	wiphy_work_cancel(hw->wiphy, &ar->radar_work);
+	ar->radar_pending = false;
+
 	atomic_set(&ar->num_pending_mgmt_tx, 0);
 }
 
@@ -7783,6 +7786,76 @@ ath11k_mac_change_chanctx_fill_iter(void *data, u8 *mac,
 	arg->next_vif++;
 }
 
+static bool ath11k_mac_chandef_has_freq(const struct cfg80211_chan_def *def,
+					u32 freq)
+{
+	int half_width = cfg80211_chandef_get_width(def) / 2;
+
+	if (!def->chan)
+		return false;
+
+	if (def->width == NL80211_CHAN_WIDTH_80P80)
+		half_width = 40;
+
+	return abs((int)freq - (int)def->center_freq1) < half_width ||
+	       (def->center_freq2 &&
+		abs((int)freq - (int)def->center_freq2) < half_width);
+}
+
+struct ath11k_mac_radar_arg {
+	u32 freq;
+	struct ieee80211_chanctx_conf *ctx;
+};
+
+static void ath11k_mac_radar_iter(struct ieee80211_hw *hw,
+				  struct ieee80211_chanctx_conf *ctx,
+				  void *data)
+{
+	struct ath11k_mac_radar_arg *arg = data;
+
+	if (ath11k_mac_chandef_has_freq(&ctx->def, arg->freq))
+		arg->ctx = ctx;
+}
+
+static void ath11k_mac_radar_work(struct wiphy *wiphy, struct wiphy_work *work)
+{
+	struct ath11k *ar = container_of(work, struct ath11k, radar_work);
+	struct ath11k_mac_radar_arg arg = {};
+	struct cfg80211_chan_def prev;
+
+	spin_lock_bh(&ar->data_lock);
+	arg.freq = ar->radar_freq;
+	ar->radar_pending = false;
+	spin_unlock_bh(&ar->data_lock);
+
+	ieee80211_iter_chan_contexts_mtx(ar->hw, ath11k_mac_radar_iter, &arg);
+
+	prev = ar->prev_chandef;
+	ar->prev_chandef.chan = NULL;
+
+	if (!arg.ctx && prev.chan &&
+	    (!arg.freq || ath11k_mac_chandef_has_freq(&prev, arg.freq))) {
+		cfg80211_radar_event(wiphy, &prev, GFP_KERNEL);
+		if (arg.freq)
+			return;
+	}
+
+	ieee80211_radar_detected(ar->hw, arg.ctx);
+}
+
+void ath11k_mac_radar_detected(struct ath11k *ar, u32 freq)
+{
+	spin_lock_bh(&ar->data_lock);
+	/* The work reports one channel. After hits on two, report all. */
+	if (ar->radar_pending && ar->radar_freq != freq)
+		freq = 0;
+	ar->radar_freq = freq;
+	ar->radar_pending = true;
+	spin_unlock_bh(&ar->data_lock);
+
+	wiphy_work_queue(ar->hw->wiphy, &ar->radar_work);
+}
+
 static void
 ath11k_mac_update_vif_chan(struct ath11k *ar,
 			   struct ieee80211_vif_chanctx_switch *vifs,
@@ -8568,8 +8641,19 @@ ath11k_mac_op_switch_vif_chanctx(struct ieee80211_hw *hw,
 	ath11k_dbg(ar->ab, ATH11K_DBG_MAC,
 		   "chanctx switch n_vifs %d mode %d\n",
 		   n_vifs, mode);
+	if (n_vifs)
+		ar->prev_chandef = vifs[0].old_ctx->def;
+
 	ath11k_mac_update_vif_chan(ar, vifs, n_vifs);
 
+	/* A hit on the old channel is reported before the answer to the
+	 * restart, so none can follow.
+	 */
+	spin_lock_bh(&ar->data_lock);
+	if (!ar->radar_pending)
+		ar->prev_chandef.chan = NULL;
+	spin_unlock_bh(&ar->data_lock);
+
 	mutex_unlock(&ar->conf_mutex);
 
 	return 0;
@@ -10828,6 +10912,7 @@ int ath11k_mac_allocate(struct ath11k_base *ab)
 		INIT_WORK(&ar->channel_update_work, ath11k_regd_update_chan_list_work);
 		INIT_LIST_HEAD(&ar->channel_update_queue);
 		INIT_WORK(&ar->regd_update_work, ath11k_regd_update_work);
+		wiphy_work_init(&ar->radar_work, ath11k_mac_radar_work);
 
 		INIT_WORK(&ar->wmi_mgmt_tx_work, ath11k_mgmt_over_wmi_tx_work);
 		skb_queue_head_init(&ar->wmi_mgmt_tx_queue);
diff --git a/drivers/net/wireless/ath/ath11k/mac.h b/drivers/net/wireless/ath/ath11k/mac.h
index 127cb476b44b7..85ee431c03921 100644
--- a/drivers/net/wireless/ath/ath11k/mac.h
+++ b/drivers/net/wireless/ath/ath11k/mac.h
@@ -169,6 +169,7 @@ enum nl80211_he_ru_alloc ath11k_mac_phy_he_ru_to_nl80211_he_ru_alloc(u16 ru_phy)
 enum nl80211_he_ru_alloc ath11k_mac_he_ru_tones_to_nl80211_he_ru_alloc(u16 ru_tones);
 enum ath11k_supported_bw ath11k_mac_mac80211_bw_to_ath11k_bw(enum rate_info_bw bw);
 enum hal_encrypt_type ath11k_dp_tx_get_encrypt_type(u32 cipher);
+void ath11k_mac_radar_detected(struct ath11k *ar, u32 freq);
 void ath11k_mac_handle_beacon(struct ath11k *ar, struct sk_buff *skb);
 void ath11k_mac_handle_beacon_miss(struct ath11k *ar, u32 vdev_id);
 void ath11k_mac_bcn_tx_event(struct ath11k_vif *arvif);
diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 82f85df481cbf..d21d75d034249 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -8492,7 +8492,7 @@ ath11k_wmi_pdev_dfs_radar_detected_event(struct ath11k_base *ab, struct sk_buff
 	if (ar->dfs_block_radar_events)
 		ath11k_info(ab, "DFS Radar detected, but ignored as requested\n");
 	else
-		ieee80211_radar_detected(ar->hw, NULL);
+		ath11k_mac_radar_detected(ar, ev->chan_freq);
 
 exit:
 	rcu_read_unlock();
-- 
2.53.0

