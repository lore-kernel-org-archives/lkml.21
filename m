Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028482;
	b=j20suioaXnYdjP8DePMWfSeBPU+s3MOZfhRiLYyLtAweSqQ60xAAzKPf6NtfXsRf9Qhw
	 4HntdjLuRPWDsy9AIlF59bklL+vbZwMmtjVyFOQCy2c2FbwKmLE0ohK7KA/+IpvR+kbax
	 /pIe619fEJ3qB30GvcNVyhWaFMjk9xT/avjuyNVQinAm8quhWzw5Di6QTWhVUWE+ZhKgP
	 oFk/0A4dY64Yhs9g6Qtcxw6svovCkMdYBx2mXxdio2TY5ju8qcRJarXANE+xfqIHy/l8+
	 xxNf2XDJYASfwgK8unYZJW+AM9r32EsISne1+dLvlMytqgV8iXwZ+gj+QqakTMn6wVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gbf0dA6DLwqmtVclNib3091xv1bn4RIzBB/xcH9mCKQ=;
	b=kFE7TPdeilqJ1llvZgU9tS+7RpvBcqTR8K8Hiy6UerwBjsnJajZO3ok2uySUgXeDlDsG
	 tINFgnClZxi1BXMjWheKOeWighJd3IfGYrKKM8ipDQDw3L8Z772eZe73aitVwJA3u1Bv8
	 Wl7T9lt2Z+tqOaGxzf3LWykHpD4XIx9DioXTqGvtnMKaJA654daLwgwnJR881zHXYqb1Z
	 C8mElVI2Yomcm9WzU6BeZV3+Q/pKnugfHxY4L98PbW7FZkUBCptyQmz5wOhLbYVH3jo0M
	 Gx1OVWGk/cmJsXYGS9YSVlSqRndJn15IVIj8KiwZIiB2mm/nss722IaNiUD07nM0DQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aw8a3tlr;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DC37606A68D
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:21:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DC37606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aw8a3tlr
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55e785b41fso286092866b.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:21:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028480; x=1798633280; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gbf0dA6DLwqmtVclNib3091xv1bn4RIzBB/xcH9mCKQ=;
        b=aw8a3tlrvUjgdm9aUE0z1MWbYemNdkXfguKqbc7dNaojlmllKSzhmHb8vG+HaQtOuZ
         XfNgeo4qz/oSnv524CMPAmygVqtmfj/a4GVo8Zs+hPb8szaRa4mNh8cDCgDUZuAic095
         owgtCrenmU1fZgl/jeclTLGQeZOxVlaprj3oiQ1pUk+ZwJvS4yhCh1W1SdmEVUzQtYKL
         FWg2JqR5l1kjVRnVd1kSiyGsqqANon2WeFMwom63eXH583zx5yo+ZWHprCYFmg1sfgok
         XioP24NeJdmlmZAQE3zb3jbhKf6vNWxWzm7sdUiCi2pw9XcnxLGaKnKJLt2ijWvg2Ton
         mxvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028480; x=1798633280;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gbf0dA6DLwqmtVclNib3091xv1bn4RIzBB/xcH9mCKQ=;
        b=GYOdgqc8XZxnuvSis98V8MXUVsQXZ8D/w2B5jSRMqdvnwnyTAg9PSal/FLq3mxpvW9
         YkMwkTh+TNqrHw8V0U3V9xow6fSZKsuNwIqpxzHCbX35qxQSYWMuKlamYxdmLa1ov0fQ
         lI4AUquIUC4rAErNnTz4R0wXA5g/W/tJYtiNO6NfUqgmiD62hjW/FFtjXgHnVs5zeTJE
         UbXO/+iKJB9yUSeM294/peUISy53rpHlNeUKQy5HJPxkaO3jhhmqVgzR11VIFX1LWyAK
         HPKE8f/jnJG9GpVLtZMelFZmEyIWr1zup1f58itPTv7GATLZZqLEobJUZgIU79dQ0tsL
         3r6g==
X-Forwarded-Encrypted: i=1; AL+hErG83NFa55xyvMr/9AxPyg1Ys/x9/luXvYeHMV5HeRochXs974w+7Ju7Ry20kDmCPBC9HGmvkqr1HNO+630=@vger.kernel.org
X-Gm-Message-State: AB4q+uFM8Ax1GY8AEsXOLHnmE/t1OPklxlZVuus0r/yiuX3GXFziUuZg
	OtrnYY4PJDfzrmyz5Gm2PSoUP2Fp0IiuUSE2xIVTQ/E/LpemrjCGc+6ose/UR7uEsg==
X-Gm-Gg: AZFdTZfc3T+oimkaRvpfr+Ln+1SyTgRbGF+kmPJ9y/PaWjLgiW/2FeWKVu8HU3my+e5
	hVHhWBdhd2r2dr6A8l+QyJnqy0Yv3IiKWt4FIN14j3GeTNfPRrgL32ACbkapS4cceFXt54aVhBe
	fR4DyRB/lDW+sCwOx8YPnrrSp/dy7DFSZL2HQxgHnQN4qOU1fFzT/UpMsHYIU1jdMzTULYIQOIX
	b2tO6LAjh6yTW5g9+2/GOmPeAnyZCyPKUCbZN+2gB4TldiCUR9//KFh/PRYUFWIUbsJV4W15RM+
	UStc4uBDUfrGSCEzJANn8aNeadJ1sE7Isdq0sww7JPdDzBJ33hxDw2yuXDAfyJY7Cf59ZfIXgdb
	ZP4KFKMzlu/yLkWsiHOImydTd4h8YdR49qZFnl+SC4Vul3K07LJRPl/Yvu+I0mnWuSloFph5Qfx
	TbZMKJC3CKaVvb6ho0sTbyxTVQe8DT+ua1tWBIPw5YR+jlAaJI4ZIQt7mOB8ROGIPjMotG/zWlN
	bb+fAlFvwnvRZvPyQ18wmzvkMJB8oPWGLOgJ9ZQRPIgI8o4XhUarPVHNAbj5gYn9LCXiDYneXsh
	FJdp7hJaFwAIcmPal5MGoAlsavEHWNGCd8oQK2sRkm/juzG/z13NnTRmuTjTwXFa58ma5k/Yu8g
	lnYGDSfv7T08+AqDUFc2w13STHqWuAmcNFFf5Zq59NCOoLc76dqWleUfdVUMBm6TddUYrVk7mlF
	vUu4fR2ytPbKpsyZ1GprD5NDpXMG7/iEA3n+4L2VCmRLdERvbMYXKvF9vwj1TGpcRSquG4DBBfw
	HCddu2vgx9eAR9XoZ6zW7uAAfGIy57dR6Qq/ewmDNFotVJNNokTLpm8XD2OGmUyDehZWJi2Aetv
	pdK9aSop3rW28ATGyLdFpPa/+8Ss+CD+Lw==
X-Received: by 2002:a17:907:da5:b0:c56:5dfa:d22b with SMTP id a640c23a62f3a-c59ea80cc66mr381538466b.31.1798028479774;
        Wed, 23 Dec 2026 04:21:19 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm330889566b.24.2026.12.23.04.21.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:18 -0800 (PST)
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
Subject: [PATCH ath-next 2/7] wifi: ath12k: report radar hits during a channel switch
Date: Wed, 23 Dec 2026 13:21:10 +0100
Message-ID: <79d2e4d71def8fb8c5f0097230a9138903966cea.1798010044.git.julius@bairaktaris.de>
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
from then on. ath12k reports the hit for the context of the radio that the
driver knows at that moment. During the switch this is the old context. It
is freed before the work that handles the report gets the wiphy mutex.

A hit on the new channel is then lost, and the AP keeps transmitting on a
channel with radar. A hit on the old channel is lost as well, and the
channel stays available although it has to be left alone for 30 minutes.

Handle the event in a wiphy work, which runs after the switch. Find the
context by the frequency in the event and report the hit for this context
only. If the frequency belongs to the channel that was left, mark that
channel unavailable. If the channel is not known, report every context of
the radio.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/core.h | 13 ++++
 drivers/net/wireless/ath/ath12k/mac.c  | 96 ++++++++++++++++++++++++++
 drivers/net/wireless/ath/ath12k/mac.h  |  1 +
 drivers/net/wireless/ath/ath12k/wmi.c  | 12 +---
 4 files changed, 111 insertions(+), 11 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 172a02dd24e1e..4a2503202de55 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -766,6 +766,19 @@ struct ath12k {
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
 	bool monitor_vdev_created;
 	bool monitor_started;
 	int monitor_vdev_id;
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d8..b5604fa08355c 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -10248,6 +10248,9 @@ static void ath12k_mac_stop(struct ath12k *ar)
 
 	synchronize_rcu();
 
+	wiphy_work_cancel(ath12k_ar_to_hw(ar)->wiphy, &ar->radar_work);
+	ar->radar_pending = false;
+
 	atomic_set(&ar->num_pending_mgmt_tx, 0);
 
 	spin_lock_bh(&ar->data_lock);
@@ -12691,6 +12694,87 @@ ath12k_mac_op_unassign_vif_chanctx(struct ieee80211_hw *hw,
 }
 EXPORT_SYMBOL(ath12k_mac_op_unassign_vif_chanctx);
 
+static bool ath12k_mac_chandef_has_freq(const struct cfg80211_chan_def *def,
+					u32 freq)
+{
+	int half_width = cfg80211_chandef_get_width(def) / 2;
+
+	if (def->width == NL80211_CHAN_WIDTH_80P80)
+		half_width = 40;
+
+	return abs((int)freq - (int)def->center_freq1) < half_width ||
+	       (def->center_freq2 &&
+		abs((int)freq - (int)def->center_freq2) < half_width);
+}
+
+struct ath12k_mac_radar_arg {
+	struct ath12k *ar;
+	/* 0 for each channel of the radio */
+	u32 freq;
+	bool reported;
+};
+
+static void ath12k_mac_radar_iter(struct ieee80211_hw *hw,
+				  struct ieee80211_chanctx_conf *ctx,
+				  void *data)
+{
+	struct ath12k_mac_radar_arg *arg = data;
+
+	if (ath12k_get_ar_by_ctx(hw, ctx) != arg->ar ||
+	    (arg->freq && !ath12k_mac_chandef_has_freq(&ctx->def, arg->freq)))
+		return;
+
+	ieee80211_radar_detected(hw, ctx);
+	arg->reported = true;
+}
+
+static void ath12k_mac_radar_work(struct wiphy *wiphy, struct wiphy_work *work)
+{
+	struct ath12k *ar = container_of(work, struct ath12k, radar_work);
+	struct ieee80211_hw *hw = ath12k_ar_to_hw(ar);
+	struct ath12k_mac_radar_arg arg = { .ar = ar };
+	struct cfg80211_chan_def prev;
+
+	spin_lock_bh(&ar->data_lock);
+	arg.freq = ar->radar_freq;
+	ar->radar_pending = false;
+	spin_unlock_bh(&ar->data_lock);
+
+	prev = ar->prev_chandef;
+	ar->prev_chandef.chan = NULL;
+
+	if (arg.freq) {
+		ieee80211_iter_chan_contexts_mtx(hw, ath12k_mac_radar_iter, &arg);
+		if (arg.reported)
+			return;
+	}
+
+	if (prev.chan &&
+	    (!arg.freq || ath12k_mac_chandef_has_freq(&prev, arg.freq))) {
+		cfg80211_radar_event(wiphy, &prev, GFP_KERNEL);
+		if (arg.freq)
+			return;
+	}
+
+	arg.freq = 0;
+	ieee80211_iter_chan_contexts_mtx(hw, ath12k_mac_radar_iter, &arg);
+	if (!arg.reported)
+		ath12k_warn(ar->ab, "failed to find valid chanctx_conf in radar detected event\n");
+}
+
+void ath12k_mac_radar_detected(struct ath12k *ar, u32 freq)
+{
+	spin_lock_bh(&ar->data_lock);
+	/* The work reports one channel. After hits on two, report all. */
+	if (ar->radar_pending && ar->radar_freq != freq)
+		freq = 0;
+	ar->radar_freq = freq;
+	ar->radar_pending = true;
+	spin_unlock_bh(&ar->data_lock);
+
+	wiphy_work_queue(ath12k_ar_to_hw(ar)->wiphy, &ar->radar_work);
+}
+
 int
 ath12k_mac_op_switch_vif_chanctx(struct ieee80211_hw *hw,
 				 struct ieee80211_vif_chanctx_switch *vifs,
@@ -12774,7 +12858,18 @@ ath12k_mac_op_switch_vif_chanctx(struct ieee80211_hw *hw,
 		ath12k_dbg(group_ar->ab, ATH12K_DBG_MAC,
 			   "mac chanctx switch n_vifs %d mode %d\n",
 			   count, mode);
+
+		group_ar->prev_chandef = group_vifs[0].old_ctx->def;
+
 		ath12k_mac_update_vif_chan(group_ar, group_vifs, count);
+
+		/* A hit on the old channel is reported before the answer to
+		 * the restart, so none can follow.
+		 */
+		spin_lock_bh(&group_ar->data_lock);
+		if (!group_ar->radar_pending)
+			group_ar->prev_chandef.chan = NULL;
+		spin_unlock_bh(&group_ar->data_lock);
 	}
 	return 0;
 }
@@ -15471,6 +15566,7 @@ static int ath12k_mac_setup(struct ath12k *ar)
 
 	INIT_DELAYED_WORK(&ar->scan.timeout, ath12k_scan_timeout_work);
 	wiphy_work_init(&ar->scan.vdev_clean_wk, ath12k_scan_vdev_clean_work);
+	wiphy_work_init(&ar->radar_work, ath12k_mac_radar_work);
 	INIT_WORK(&ar->regd_channel_update_work, ath12k_regd_update_chan_list_work);
 	INIT_LIST_HEAD(&ar->regd_channel_update_queue);
 	INIT_WORK(&ar->regd_update_work, ath12k_regd_update_work);
diff --git a/drivers/net/wireless/ath/ath12k/mac.h b/drivers/net/wireless/ath/ath12k/mac.h
index 61c2ec8865a39..c93ef21222c3f 100644
--- a/drivers/net/wireless/ath/ath12k/mac.h
+++ b/drivers/net/wireless/ath/ath12k/mac.h
@@ -191,6 +191,7 @@ int ath12k_mac_mlo_setup(struct ath12k_hw_group *ag);
 int ath12k_mac_mlo_ready(struct ath12k_hw_group *ag);
 void ath12k_mac_mlo_teardown(struct ath12k_hw_group *ag);
 int ath12k_mac_vdev_stop(struct ath12k_link_vif *arvif);
+void ath12k_mac_radar_detected(struct ath12k *ar, u32 freq);
 void ath12k_mac_get_any_chanctx_conf_iter(struct ieee80211_hw *hw,
 					  struct ieee80211_chanctx_conf *conf,
 					  void *data);
diff --git a/drivers/net/wireless/ath/ath12k/wmi.c b/drivers/net/wireless/ath/ath12k/wmi.c
index d082d043837f9..6414230ceb572 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -9594,7 +9594,6 @@ static void
 ath12k_wmi_pdev_dfs_radar_detected_event(struct ath12k_base *ab, struct sk_buff *skb)
 {
 	const void **tb;
-	struct ath12k_mac_get_any_chanctx_conf_arg arg;
 	const struct ath12k_wmi_pdev_radar_event *ev;
 	struct ath12k *ar;
 	int ret;
@@ -9629,22 +9628,13 @@ ath12k_wmi_pdev_dfs_radar_detected_event(struct ath12k_base *ab, struct sk_buff
 		goto exit;
 	}
 
-	arg.ar = ar;
-	arg.chanctx_conf = NULL;
-	ieee80211_iter_chan_contexts_atomic(ath12k_ar_to_hw(ar),
-					    ath12k_mac_get_any_chanctx_conf_iter, &arg);
-	if (!arg.chanctx_conf) {
-		ath12k_warn(ab, "failed to find valid chanctx_conf in radar detected event\n");
-		goto exit;
-	}
-
 	ath12k_dbg(ar->ab, ATH12K_DBG_REG, "DFS Radar Detected in pdev %d\n",
 		   ev->pdev_id);
 
 	if (ar->dfs_block_radar_events)
 		ath12k_info(ab, "DFS Radar detected, but ignored as requested\n");
 	else
-		ieee80211_radar_detected(ath12k_ar_to_hw(ar), arg.chanctx_conf);
+		ath12k_mac_radar_detected(ar, le32_to_cpu(ev->chan_freq));
 
 exit:
 	rcu_read_unlock();
-- 
2.53.0

