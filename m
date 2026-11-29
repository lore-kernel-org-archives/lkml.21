Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963348;
	b=W71bXORvjQ8S0zMTKAHsTltg03NVTjZ5R4BAqt1TOGt2wgmqUbFUCZ0NX0fCnLS6rmxH
	 NQfYc9u8akSbZbgUXHOA/GMViq7OjGzxjunVgSuz1fHuuPV5U/g/m2KKLIpPhpUoeBk88
	 67IM1Sv/9Rm9DSEw1oegxhTK1FmYTmhyDL3fUNKw+mBQ48buzhTDoPSFlIhp6PgSiO/a5
	 Vj4aoSWzhIOgyZMoWt43WPVke0W3yDyzpazcHkg7SrVl9e7rSQkcEQrxQD71g6VuxzXI+
	 Jhr+nqbRPupCAdJvFg09YVwNmyC73Ywei/eiMO/r43ucqaftFlB9Zybr1b72SuG4dZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EeBfHLm6+XB0U6YAgPYjdpRv74gX3P7C4iCv4xrTO/0=;
	b=lOyYkpfgwK0+vU06v3/AKqDaOC/XJmyTj6aHs+ymc4LZ4kyrMV17VAp+zMgQ+EsHeK7g
	 3p7d0I6HbAUYkEv1wlgW1Gah/hgVe+KqkbG1jshtQ0p1cTBozBJgP9BT0QHCkPi60gsbt
	 s9BVVaNoXb25/rDjk6XaLrW1VuWvTnIinEOknDFkj3OW6DRAD9URDlKusOq2s78oLtVOt
	 UF7EPsHIDpi+TCrRJcxjmgAiBBQQLh+Z9R2rIOdc3Gc0HL2XBlrCY3P4GQZMd9maxqy0B
	 73rHigiwxTqYItC1B6Qutph0VWWa7KtLJ4Q8qX5eGr8MmMWIv//z6EvO6ZjQ0grqdlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="U/N/XrEN";
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D99606A334
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 14:42:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3D99606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=U/N/XrEN
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c50e26763a4so627693466b.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 06:42:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795963346; x=1796568146; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EeBfHLm6+XB0U6YAgPYjdpRv74gX3P7C4iCv4xrTO/0=;
        b=U/N/XrENXzxymbXdQDPFGwiy3Ibnews8hesQfD4EFjkUckj2OTPnW9gUB+Gs/P2Obg
         5CkhrXERVhIvo8jzkZ/9d6R3cqwLnuNmdzBGG6Qnxo/wumf2as+ta0twjeUx/LxTUbq4
         OjMv2r5ynrzkVEBVLIy+TAznduYQjxPy372J0tiNdno/SSWTJrzRwoqb0QZDn4cVw/7S
         3F0Cw9Lwkl/3sDZba3NdWdjgMxzgC+gHGpNyPhlAQmDz5Xet8D5K6bk021Aj9lKmPwMB
         42dHupNLqsmBCrudU007LvxmVbUuJcEtPR0fELcpko4xiRaI/pLzqG4CVsalWmZGyvew
         xUww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963346; x=1796568146;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EeBfHLm6+XB0U6YAgPYjdpRv74gX3P7C4iCv4xrTO/0=;
        b=mAW6pvjKU4RBF43uOmkUEBXf95BqDkqaUYDS3codGAaq5Jwxryl/3FjOLD0FC3AbgO
         u91DZoLwIkmArUA2RkUQf87zDEoquMDqY3R39Jie3mzbJlQ0EE5r+8wUPcUnxD+33GPS
         RhvnC/GoCFh8Smb/fXoAN4U2c2kQWLKkDS4pMgjstE2TyDucJkbKyVChdIuIacgluOSd
         E3LLOKKLjJXe6jrXnpowDsKA8GNxHMmdFrTQbUXxv7oz5uQnzplyHEwpW4AWdMK8yTde
         ICCtpQKY9uzHy9fhhXC3ziUrslyqFuJ+MyaulPri/nFqOIbkTr+f7gzGLp/dULY8OmjJ
         BLkg==
X-Forwarded-Encrypted: i=1; AL+hErE5Z1Nrbvv0u2NzNsJsxLWKeov+zMsrwrYMXp+/w0859hzgNt6feCjNaRVqnf1lTH5HXVmjsSzxxaQR+PA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4FhuhkLlpxiQnY2Fzy5HOqpUsumUBZCtAP+bQLMav9kWUZR8+
	U7I0is2xn/de1YscQDHHW4wCfV14xqrb/c80tx1L/vez+kgh2sff0xknBN4l9n13LA==
X-Gm-Gg: AZFdTZfJ+Ro7Uc6TrvZCBSLSmYtS5wOBXrE/bHjARqi+yJ6WVMJN53spV/xP3jE/MnT
	bevfx00LH+FRXziz2tEWB86cGLBePzFRVnpV2K8SZxLiLA3npishs2KRec/pRtoRV3/1McZESkL
	Zta++O6fYvNoq2BBr9cC249aw1mS0w1jIaOB1MKXuzJJtqDzyMNelARKWTVBsVVCH3akljKEMvm
	2kMObMv6spoNZsSq52g3NRdpD6BFcpceQlDF4tLzHBLQocLSiGrpwjLMtZ9v7eihorHIwNaAmTJ
	W3th8gkkcIhb7ZR1VX6ce6JpMJ0H9Bk9BBYeLpZWwTeoXtHnmrhjCOS52dxFQMQKeAvrRoxFGCP
	++4iffbGTzQuKUgTR5xsS0BFdbQxkLoy3CGuvrvMd06t15Iu+DGb/igPZCp+dA/KsR0uav6XzKv
	uejYLsNu9zF/h9j/U4CpqUnlVYt20wTKR/iNuOXc2n4ojTUTjuqd3SxGh5n47KTPsHnx54y5Azt
	qG3vjDlYac2Fv725SGfwebmVsghGJcmN7RdpUOc2BJuuo/H3IrmdRGWKu6vyd7gnEIs7VFyrGzj
	xxDXxCDfC0VHBGUQjTo0GTSkKfhlFUfcy3dUhmwDY/OJZ8VktISCiVKFFguqEhZ0rX8Cu156bCw
	VT6DUPeaSxZpLDgpnGQ137XBWMbW2mKSXJYpbasaharr67c1/bLZl1VgxL3Of4Ow+YnwwBbuKUB
	Krqwbbkb5dpAk/zxQxIvBiZQuR7EIwmw/jk9q2M0UF/84m0brNtmg49yhoo8vaFZS20P3x/idMT
	Ibn7arwRFhTja0pys0OrYnLy7jmYmGPY3yVasTeIUXElfHWg/pc3Sj944Tl/k2nQyOJZ4hJCKdh
	/wPtM0dKcBYE
X-Received: by 2002:a17:906:88d:b0:c49:91a9:c7e4 with SMTP id a640c23a62f3a-c513ab0430amr1724848766b.27.1795963346013;
        Sun, 29 Nov 2026 06:42:26 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad01ae8sm1114653966b.9.2026.11.29.06.42.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:42:25 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Felix Fietkau <nbd@nbd.name>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	Jose Ignacio Tornos Martinez <jtornosm@redhat.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
Subject: [PATCH ath-next 2/3] wifi: ath11k: keep a lone low-rate PPDU from the rate given to mac80211
Date: Sun, 29 Nov 2026 15:42:18 +0100
Message-ID: <20261129144219.1443259-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129144219.1443259-1-julius@bairaktaris.de>
References: <20261129144219.1443259-1-julius@bairaktaris.de>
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

mac80211 estimates the airtime of each frame it dequeues from the rate
of the station's last TX status, and AQL charges the station that
estimate. ath11k reports the rate of the station's last PPDU, so one
PPDU sent at a basic rate makes every frame dequeued until the next
PPDU statistics cost tens of times its airtime, and AQL holds the
station back for that time. On an IPQ8074 AP, 0.14 % of the data PPDUs
to a station receiving 89 Mbit/s went out at 6 Mbit/s, about 11 a
second.

Keep a running average of the station's PPDU rates, and do not report
a rate more than four times below it unless eight PPDUs in a row have
one, so that a real drop of the rate still reaches mac80211 after eight
PPDUs. The station's statistics still show the rate of each PPDU.


Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.h  |  5 ++++
 drivers/net/wireless/ath/ath11k/dp_rx.c |  2 +-
 drivers/net/wireless/ath/ath11k/dp_tx.c |  2 +-
 drivers/net/wireless/ath/ath11k/mac.c   | 37 +++++++++++++++++++++++++
 drivers/net/wireless/ath/ath11k/mac.h   |  2 ++
 5 files changed, 46 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index d28e0c043f5ed..16bea4c4d9bc9 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -533,6 +533,8 @@ struct ath11k_per_ppdu_tx_stats {
 };
 
 DECLARE_EWMA(avg_rssi, 10, 8)
+/* a bitrate in 100 kbit/s, over about the last 16 PPDUs */
+DECLARE_EWMA(txrate, 4, 16)
 
 struct ath11k_per_peer_cfr_capture {
 	enum ath11k_cfr_capture_method cfr_method;
@@ -555,7 +557,10 @@ struct ath11k_sta {
 	struct work_struct set_4addr_wk;
 	struct rate_info txrate;
 	u32 peer_nss;
+	/* the rate given to mac80211, ath11k_mac_sta_report_txrate() */
 	struct rate_info last_txrate;
+	struct ewma_txrate txrate_avg;
+	u8 txrate_low;
 	u64 rx_duration;
 	u64 tx_duration;
 	u8 rssi_comb;
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 1e4080caaa80d..2c80bd8066fed 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1511,7 +1511,7 @@ ath11k_update_per_peer_tx_stats(struct ath11k *ar,
 	if (tx_duration)
 		ieee80211_sta_register_airtime(sta, airtime_tid, tx_duration, 0);
 
-	memcpy(&arsta->last_txrate, &arsta->txrate, sizeof(struct rate_info));
+	ath11k_mac_sta_report_txrate(arsta);
 
 	/* PPDU stats reported for mgmt packet doesn't have valid tx bytes.
 	 * So skip peer stats update for mgmt packets.
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index fc3e3cb8f8b29..db1ece088bbe4 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -692,7 +692,7 @@ void ath11k_dp_tx_update_txcompl(struct ath11k *ar, struct hal_tx_status *ts)
 	 * mac80211, which estimates airtime from it.
 	 */
 	if (ab->hw_params.single_pdev_only)
-		arsta->last_txrate = arsta->txrate;
+		ath11k_mac_sta_report_txrate(arsta);
 
 	if (ath11k_debugfs_is_extd_tx_stats_enabled(ar))
 		ath11k_debugfs_sta_add_tx_stats(arsta, peer_stats, rate_idx);
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index e82efca9ac8d7..b7b9ebfacf3ec 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6637,6 +6637,43 @@ static void ath11k_mac_wait_reconfigure(struct ath11k_base *ab)
 				    ATH11K_RECONFIGURE_TIMEOUT_HZ);
 }
 
+/* A PPDU rate this many times below the average is an outlier, and this many
+ * outliers in a row are the station's rate.
+ */
+#define ATH11K_TXRATE_OUTLIER_DIV	4
+#define ATH11K_TXRATE_OUTLIER_RUN	8
+
+/**
+ * ath11k_mac_sta_report_txrate() - set the rate given to mac80211
+ * @arsta: the station, with the rate of its last PPDU in txrate
+ *
+ * mac80211 estimates the airtime of each frame it hands to the driver from
+ * the rate of the last TX status, and AQL charges the station that
+ * estimate. A single PPDU sent at a rate far below the station's usual
+ * one, a basic rate for example, would multiply the charge of every frame
+ * dequeued until the next PPDU is reported. Keep such a rate from the
+ * reported one, unless ATH11K_TXRATE_OUTLIER_RUN PPDUs in a row have it.
+ *
+ * Context: holds ab->base_lock.
+ */
+void ath11k_mac_sta_report_txrate(struct ath11k_sta *arsta)
+{
+	unsigned long avg = ewma_txrate_read(&arsta->txrate_avg);
+	u32 rate = cfg80211_calculate_bitrate(&arsta->txrate);
+
+	if (!rate)
+		return;
+
+	ewma_txrate_add(&arsta->txrate_avg, rate);
+
+	if ((unsigned long)rate * ATH11K_TXRATE_OUTLIER_DIV < avg &&
+	    ++arsta->txrate_low < ATH11K_TXRATE_OUTLIER_RUN)
+		return;
+
+	arsta->txrate_low = 0;
+	arsta->last_txrate = arsta->txrate;
+}
+
 static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 {
 	struct ath11k *ar = hw->priv;
diff --git a/drivers/net/wireless/ath/ath11k/mac.h b/drivers/net/wireless/ath/ath11k/mac.h
index b78a357b5472e..4e9fd2efca308 100644
--- a/drivers/net/wireless/ath/ath11k/mac.h
+++ b/drivers/net/wireless/ath/ath11k/mac.h
@@ -13,6 +13,7 @@
 
 struct ath11k;
 struct ath11k_base;
+struct ath11k_sta;
 
 struct ath11k_generic_iter {
 	struct ath11k *ar;
@@ -161,6 +162,7 @@ struct ath11k *ath11k_mac_get_ar_by_vdev_id(struct ath11k_base *ab, u32 vdev_id)
 struct ath11k *ath11k_mac_get_ar_by_pdev_id(struct ath11k_base *ab, u32 pdev_id);
 
 void ath11k_mac_drain_tx(struct ath11k *ar);
+void ath11k_mac_sta_report_txrate(struct ath11k_sta *arsta);
 void ath11k_mac_tx_push_pending(struct ath11k *ar, u8 ac);
 void ath11k_mac_peer_cleanup_all(struct ath11k *ar);
 void ath11k_mac_tx_mgmt_pending_free(struct ath11k *ar);
-- 
2.53.0

