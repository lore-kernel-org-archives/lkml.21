Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798042271;
	b=mtlfPohJp/cc5qeuziAvOG1RbDaNKP5r/P/gNK8RiGNABvagRIjp+E5/ob6sCs8/ssfT
	 pWVLna8rG8JKKRQMNoInUqH3vb4pqzEKsiz2O4kpfp1lSMSJDBGix6hGqCSN2BDYekmMb
	 H5bbk/n++fjI9YJ5aEetowBDDSjZzQS7KKVVO10e2QpW6zKvGHpBtPXTO7DquMAJt0O6b
	 qDEjRCF9qUPUAJc7w97LjJY99jJpKCWkhCdn+L3n3BFXAvllOPfip7FUbwM8r84KMDjD4
	 P1OyRXqD2mzLyit2SO/KGOnQrgmCpjp+EJuesNKDLzpHE2XQxzjnu2IU8NKD/C1oFvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042271;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YLLof8VpsodC/KgE7xHeLlj/QkymFyAYgPP+sNO2GkE=;
	b=E4bDBCK0wVPuzpR9by+SRAO4VwL2MqfVf2TQFl1QnkSrnlGjNRE5vyb/ylEd4S0yACch
	 9xK6DII/gvVJP6OL5t9+4FZhb3hhPr3P6uHZDfXKVNJShQIhzalsbQm+I+Nlm5JAR4sFI
	 /HPkoz9EnHACSIKqiguiYDqguV2ACXd21jjcuIQX0dw5oyvIE/6EjIVOOmLWcIYTVYQIh
	 4eNCZWPO2TPLwi2i08IBIA3GkDqUbQyV5Og5J6ax3ubog4XxQkDasliG8P3BFYKi8Kbrq
	 k5YLG/Wc7GCuj0TaiSndbdO+I9QIDv6T9wtEVueA7/IEjFDERiYAXlR/P23hAHVaNSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HzIkNs+C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48BF7606A33E;
	Wed, 23 Dec 2026 16:11:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HzIkNs+C
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798042271;
	b=SHQNAL0soGwqBg4vOptnSIM5i/k0f7KunFcOrhlWKq6NnElBhf03OFYM0mFJAgglnuga
	 G4OBUp+B9bxvGwD+3qVX8L8ASpWH3qnw2oNmZ19XI3ULk87of1v13EGzmWE0d5f3xwXHv
	 BX0jJ0WGutqTnHu1HbmEeIxvma8UH3GvZexQlYgUY9sU2i86wQo8QsK795VUKQznocwRH
	 lI/u/CUQmihUtS7Uh2JZcoe2shJOJhfs9x9EuVashn1QEbLfRxtve2MLsa/TuU75Rc6I0
	 izgff2bSMCsrA5YmnigfY9YrSa5Kkd5W+c8e9DrtXVTS0XVzlR9k/oDYOvdNWTrsz8g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798042271;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YLLof8VpsodC/KgE7xHeLlj/QkymFyAYgPP+sNO2GkE=;
	b=lpnRfUYcHoGSwBJYXOAtGQAWaPvqKuiU6pwY9bCANoAHn2IxVzIaQvxIMRNyVKvkOmyK
	 uKuEK67JpGUr/g6RfvzeMPQmMmjPnYGmf8ENBPGHfcWRezif2TAszX836cAL3YRmrWQir
	 ypwx5jrnaglR7vUFYl4BUrVEvBfO29ro2417Q0yv+qUGiVU8BhGhpNg+fNK4jGEhATC2R
	 kGziveXT0HS72kUz84qjz0H8PVlK6w/I9woZmza0WzrTBwF32JzErdxQzfik8RniavAex
	 lUOA6gqIHzIoLKeZpm5ul82FomKN1g38FKUIpd1cnalJ1suW3rw0ddRIDQd6YCH9sHQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 230341F000DC;
	Wed, 23 Dec 2026 16:11:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042270;
	bh=YLLof8VpsodC/KgE7xHeLlj/QkymFyAYgPP+sNO2GkE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HzIkNs+CJx4q0GZGrPAvaoO4PoAiZ4gtmSkux94Fxo9vTzeocilrWTtXno38D8p2S
	 8cW8Zac3dQP/ixR13K+B/aJMGVeQ9i1r/fqpeveXU/o3MvWdCZNBT/M/B3/iHJ31Bw
	 8yU06+HuGLusnhEsqUZ2kmTm2tw+T3DI1AT157FqSai+mlPDJDGS5Jv2D0zNCMGcFO
	 tp/expc6lBaF6KtKcXFdUAGXzo+z8b5ggXSpO1+i2euirogOWEjNl9I5UXEVwuKVJl
	 fl+v6bTP8LXCUO/RYgF8BJpP1atcOi9QHTrXip5QQsbloJcQEozWpnoObgw1lRel2C
	 sqsEntTcDHYwg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9FD025705F;
	Wed, 23 Dec 2026 16:11:09 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Wed, 23 Dec 2026 10:11:10 -0600
Subject: [PATCH ath-next 2/2] wifi: ath12k: count frames that were given up
 as TX failed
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
Message-Id: <20261223-b4-ath12k-tx-retry-failed-counters-v1-2-62da6b1a6dfe@gmail.com>
References: <20261223-b4-ath12k-tx-retry-failed-counters-v1-0-62da6b1a6dfe@gmail.com>
In-Reply-To: <20261223-b4-ath12k-tx-retry-failed-counters-v1-0-62da6b1a6dfe@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Sarika Sharma <sarika.sharma@oss.qualcomm.com>, 
 Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
 Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>, 
 Jeff Johnson <jeff.johnson@oss.qualcomm.com>, 
 linux-wireless@vger.kernel.org, ath12k@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798042268; l=4267;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=+yEcinPz0bWKMFQgTEtOHhHmCYiweuZY8p0ndVqHM1I=;
 b=6rTsbvbLVPJHvt7W5nKLYGvlhhnFTglzL9SHi+3fkt1Yjhu1rbCxvEi3q/yNxgAE5cDwmlAww
 bQsh+bPU0fvBSiELERnL7mkCAlw8AfsuDv/VQMghUwKAjgjoSks4Mhv
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
Reply-To: christophergriffin05@gmail.com
Content-Transfer-Encoding: 7bit

From: Christopher Griffin <christophergriffin05@gmail.com>

mac80211 counts a frame as failed when the driver reports its TX status
without an ACK. ath12k does not report the status of frames that the
hardware or firmware removed from the queue, it only frees them. When a
station has left, those are nearly all of its frames, so its "tx failed"
stays near zero.

Count the frames that were released without an ACK in the driver, for
each link peer, and report that as TX failed. Frames sent with the no
ACK policy are left out.

A station left a QCN9274 AP without a deauthentication, and the AP kept
sending it pings. Before this series "tx failed" rose by 8 while about
130 frames were queued to it. Now it rose by 149 while about 120 were
queued, the rest being queued already. In downloads to a station in
range it stayed at zero.

The change and this message were written with Claude, an AI coding
assistant.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1

Fixes: a0b963e1da5b ("wifi: ath12k: fetch tx_retry and tx_failed from htt_ppdu_stats_user_cmpltn_common_tlv")
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
 drivers/net/wireless/ath/ath12k/dp_peer.h     |  1 +
 drivers/net/wireless/ath/ath12k/mac.c         |  4 ++++
 drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c | 17 +++++++++++++++++
 3 files changed, 22 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/dp_peer.h b/drivers/net/wireless/ath/ath12k/dp_peer.h
index 68648304b5dae..09115734996f7 100644
--- a/drivers/net/wireless/ath/ath12k/dp_peer.h
+++ b/drivers/net/wireless/ath/ath12k/dp_peer.h
@@ -115,6 +115,7 @@ struct ath12k_dp_link_peer {
 	struct ewma_avg_rssi avg_rssi;
 	struct ath12k_dp_peer_stats peer_stats;
 	u32 tx_retries;
+	u32 tx_failed;
 };
 
 void ath12k_dp_link_peer_unmap_event(struct ath12k_base *ab, u16 peer_id);
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index c8936507193da..f754dc9232e46 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -14059,7 +14059,9 @@ void ath12k_mac_op_sta_statistics(struct ieee80211_hw *hw,
 	}
 
 	sinfo->tx_retries = peer->tx_retries;
+	sinfo->tx_failed = peer->tx_failed;
 	sinfo->filled |= BIT_ULL(NL80211_STA_INFO_TX_RETRIES);
+	sinfo->filled |= BIT_ULL(NL80211_STA_INFO_TX_FAILED);
 
 	spin_unlock_bh(&dp->dp_lock);
 }
@@ -14132,7 +14134,9 @@ void ath12k_mac_op_link_sta_statistics(struct ieee80211_hw *hw,
 	link_sinfo->filled |= BIT_ULL(NL80211_STA_INFO_SIGNAL_AVG);
 
 	link_sinfo->tx_retries = peer->tx_retries;
+	link_sinfo->tx_failed = peer->tx_failed;
 	link_sinfo->filled |= BIT_ULL(NL80211_STA_INFO_TX_RETRIES);
+	link_sinfo->filled |= BIT_ULL(NL80211_STA_INFO_TX_FAILED);
 
 	/* TODO: Use real NF instead of default one. */
 	signal = peer->rssi_comb;
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
index 26435d7afd397..32c65997381b8 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
@@ -743,6 +743,19 @@ static void ath12k_wifi7_dp_tx_update_txcompl(struct ath12k_pdev_dp *dp_pdev,
 	spin_unlock_bh(&dp->dp_lock);
 }
 
+static void ath12k_wifi7_dp_tx_count_failed(struct ath12k_pdev_dp *dp_pdev,
+					    u16 peer_id)
+{
+	struct ath12k_dp *dp = dp_pdev->dp;
+	struct ath12k_dp_link_peer *peer;
+
+	spin_lock_bh(&dp->dp_lock);
+	peer = ath12k_dp_link_peer_find_by_peerid(dp_pdev, peer_id);
+	if (peer)
+		peer->tx_failed++;
+	spin_unlock_bh(&dp->dp_lock);
+}
+
 static void ath12k_wifi7_dp_tx_complete_msdu(struct ath12k_pdev_dp *dp_pdev,
 					     struct ath12k_tx_desc_params *desc_params,
 					     struct hal_tx_status *ts,
@@ -807,6 +820,10 @@ static void ath12k_wifi7_dp_tx_complete_msdu(struct ath12k_pdev_dp *dp_pdev,
 	/* skip tx rate update from ieee80211_status*/
 	info->status.rates[0].idx = -1;
 
+	if (ts->status != HAL_WBM_TQM_REL_REASON_FRAME_ACKED &&
+	    !(info->flags & IEEE80211_TX_CTL_NO_ACK))
+		ath12k_wifi7_dp_tx_count_failed(dp_pdev, ts->peer_id);
+
 	switch (ts->status) {
 	case HAL_WBM_TQM_REL_REASON_FRAME_ACKED:
 		if (!(info->flags & IEEE80211_TX_CTL_NO_ACK)) {

-- 
2.43.0


