Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660019;
	b=yE3AAL92nrhcv4ml+JxP3VrAixtOYHEDuz1Tvj9JMhwbofPPf+jyKv2zK7JY6SyPLrGs
	 WEcCQ2xSW51mpPKXzgFrd7Vhv2i9TTn+knwtX/Sa1bpJvBoEzDsRmKTTZQuajpWFBnKoi
	 ovJVwxFmwxFnYE/z7bXbRBbSxL9wHOzNsRDg0U5ybo/NbOy08K6XjQVnjm67xbMAWxjQH
	 qkH/7OQpWFaZintMMkbOVdC8a8QjLO3xrJEmGfzpHA0q1TBhzTbe6fc86eWK1cW8jlOG+
	 Sat5da+sYZ1J5FFRWESJPXniIQKyVEC5WkaBWSE55rPKCqkq/dEBPTSMvMpPqMUmkLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hnCigvfPftdlFVcRpJy8citUniI7N8QUG8qaibPaVPc=;
	b=15aRxFxEmvMNGsN2Suf97nZlx0CP/sO2ky15+ENHaboUGMLy/whaKaQFTJE+3bLHNgIj
	 ULvwOD2sv+bBQTjg6rCOGmfmPixLcF54xmQ5RY4gomXjJn8SyCaPKx+Hk6X/MiJh6OxtY
	 nn9MTwnc1u18HojJRnWKYNgFV5i0clK1JyBV1acFkTxbMbhu+CgnoPJTkSi7ku3gYX1lR
	 rTNa9Cz/3KtKOKqVOKDs2UpDJhgTpgPkI0KroR7O/iq1VcXrLSthckgB2dTTvjFPsFM7V
	 Z0e9qq7uojWoqBXkWSC0fqtcGZGIHTE7qBbsVwYfahAyF1Fe9SbMfmo8Ki0XKllIEpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WN6MSeqr;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00756606A68A
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:00:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00756606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WN6MSeqr
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c598afac7ebso134678366b.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:00:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660017; x=1798264817; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hnCigvfPftdlFVcRpJy8citUniI7N8QUG8qaibPaVPc=;
        b=WN6MSeqrDvAq10g6KAdvU6oTdG1dSDdIwpNDOQTbi8uYSE9smliXq4aTwSAk/6S9/e
         JRMKNSsBOocVCtitqgh808MyPtBjlg17+WgMAHQsNqFcSwf+uRiZkWOTGoRVfNC2jNWg
         +GoUWZkxlLkPxb3o3uZhEE1fsuPYpUaRiau9ca/7+LK188rv2WTZQSyxbahdsO0Ws5fp
         9Ax1v0+eYo4s5dk9IGv2pbpLaGY3VzymfszgQeFRutAZ3K8G9Baq5V7cPK8CxFCkA6HZ
         XDO6lek1h9dkMTGKB/CGBm7peXkMELdxrF0ESFOOwCG812dHtvp6C2z9q7BcEGcy7X7T
         Xdlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660017; x=1798264817;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hnCigvfPftdlFVcRpJy8citUniI7N8QUG8qaibPaVPc=;
        b=dPe6iRDEO3O1Qg48vY+jVcYrp9vGVX36Dxe6hQp54m6szAng0ZXlLoDjSELU/KVX8w
         oGBqJwhCfK4ctUpk4XUqQFWN9PZ4BbIWJ5kJQrfVJnKtsd8Q5uePWjE5r774uXseVm0w
         uCx8EV1sAil5dYveMfvm+peUxLWFqjJcxHuHKGMUv1OHoWVXZ6qMZzjjtd1hvmOF3qH+
         qUilmNra9eihDjEZ1aG6iXu5coVMUfM3KpzKHPoeY5Ps3F8vjf8I81jJFPSY/YWTvw+x
         9jTVqo/+feTvWQ4/Zh0xGe3hReZWL/2xUu8cWhof2gUPXHOFWV+YS594Bybj0tX9PlnX
         /e7w==
X-Forwarded-Encrypted: i=1; AL+hErHIWoppzErBda768KetQXbLPm1I7An82aeVlqs3C3FYn0TDRcrOU7uVFwYBD133a2td2JZ1C/3v9JDRfhc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWrZYcmZN3F0iLcBDagCttk8IJXZ5/azLjgMhOqJtFQcuYOrw7
	3zhpWMN21Ya16WGVrDXRoESC1U8NQ68BvdLmoNOZxToSltg5XSi37TRV8mzIyYu0tQ==
X-Gm-Gg: AZFdTZeejaUSyC85HsAG6sHQfrKHH92WMc6JMgF6UjE+MdMD1cTfd2qq0R3O6IHxhMd
	F1sSZo3C4YzjNev4MGul8BEUuVf9wdOKgbHA+4aw9dyngiTNz83xGXOZEwtmCoKe/1+kWMuHsw3
	tRJ6nYb4m7oJ1MK8GNVgqVGb3rxLEtaeovM+b3yfz8GT8Yttc4wOehUTMVpN2hgVWXJsrbqH1yT
	SFPyE17+R+zZ0chz4lWJS52o/PuF7KkpN6nF2yNITJU/5dgF3cGBMnZfE16drcOlVBJb9kUm9LB
	iTZ9678sR6TZa05ha2tkQfii0vbz2eDeYRfW0O06Ggxas5zjcBWDJ6C/NqocoFdbWEaZYZfxuPj
	wltYk+MGvTjqQTIsTvHd4Jx/Qd48OFg5zNWEEoHsqtukm3nlsR+niWKSupIN0e/YjGgboVt5Vc7
	AfUZPL7VpnrLZWe7VT4eii/rok1V5N1f62M1WGPZAQnclg2tFHASLuXiT4wd6yDrqW464d6Pm0h
	W1JJ89BAZ5ZXv/iIc0HEbE2+wgfPVJBJqudnnEAL8mt8V5byhO7zTaLXjuhzELtmb3cGxqOQg6l
	QLvpV5fUYJX9iXwKYNJW7MtvHQzAIwpgBeA/9RFPNPEANjTmtjjWjjMtVN0jVtvPfdQGvQxvyHK
	7GI8Dyh5XIhcMv8JS8lsTG7iVZsugtAVvbmyp9mfNEPyUgTuNCVBuiiMOxdIcVcLzLoFbbCEc1w
	6n8nXGt9D1pyIP6euY8W3g5+Wxh0LYT5j2t0JOGm6P6xi0rZ1DFf0Tg5RiG6AlbvcKKCFQeIkZg
	kNHMS++USh/H9f5ePF8fgkCNxzc7moHoOWECrJaOsaoYM0ZTgMF0f/kAyNeTo2afOmESNAgz2L5
	mH02rTcUcJemL8rQ9KnlAZP1FF4oImDoDXM=
X-Received: by 2002:a17:907:9686:b0:c55:8609:1d33 with SMTP id a640c23a62f3a-c599c693f6fmr28263166b.24.1797660017255;
        Fri, 18 Dec 2026 22:00:17 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.22.00.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:16 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	lkp@intel.com,
	Harshitha Prem <harshitha.prem@oss.qualcomm.com>,
	Harsh Kumar Bijlani <harsh.bijlani@oss.qualcomm.com>,
	Ripan Deuri <quic_rdeuri@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>
Subject: [PATCH ath-next v2 09/15] wifi: ath11k: clear a station's peer before mac80211's grace period
Date: Sat, 19 Dec 2026 06:59:50 +0100
Message-ID: <20261219055956.3803827-10-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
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

The RX and TX completion paths and the WMI peer power save event look up
the peer under base_lock, take peer->sta and use it after dropping the
lock, in softirq context or under rcu_read_lock(). mac80211 waits for a
grace period after it unhashes a station, but calls drv_sta_state() for
NONE -> NOTEXIST only after that, and frees the station as soon as the
call returns. ath11k deletes the peer inside that call, so a CPU that
read peer->sta just before the peer went away can still pass the station
to mac80211 after it has been freed.

Clear peer->sta under base_lock in the sta_pre_rcu_remove callback,
which mac80211 calls before that grace period, as ath10k does. A reader
that took the station before is in a section the grace period waits for,
and a reader after finds none, which each of them handles. The fallback
in sta_state that frees a host peer entry left by a failed delete now
finds it by vdev and address alone, skipping the peer kept for the
delete after the vdev stop.

Fixes: 2167fa606c0f ("ath11k: Add support for RX decapsulation offload")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: new in v2.

 drivers/net/wireless/ath/ath11k/mac.c | 41 ++++++++++++++++++++-------
 1 file changed, 31 insertions(+), 10 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 4e630a19f3ff9..a201243684ddc 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -9958,7 +9958,6 @@ static int ath11k_mac_station_remove(struct ath11k *ar,
 {
 	struct ath11k_base *ab = ar->ab;
 	struct ath11k_vif *arvif = ath11k_vif_to_arvif(vif);
-	struct ath11k_peer *peer;
 	int ret = 0;
 
 	if (ab->hw_params.vdev_start_delay &&
@@ -9975,18 +9974,12 @@ static int ath11k_mac_station_remove(struct ath11k *ar,
 	 * The firmware needs the BSS peer to handle a vdev stop. If the early
 	 * stop failed while the firmware is up, the peer is deleted after the
 	 * stop in ath11k_mac_op_unassign_vif_chanctx(). Until then it stays
-	 * without the station, which mac80211 frees once this returns. A
+	 * without the station, see ath11k_mac_op_sta_pre_rcu_remove(). A
 	 * firmware that is down has no peers left to delete.
 	 */
 	if (ret && ret != -ESHUTDOWN) {
 		ether_addr_copy(arvif->deferred_peer_addr, sta->addr);
 		arvif->deferred_peer_delete = true;
-
-		spin_lock_bh(&ab->base_lock);
-		peer = ath11k_peer_find(ab, arvif->vdev_id, sta->addr);
-		if (peer && peer->sta == sta)
-			peer->sta = NULL;
-		spin_unlock_bh(&ab->base_lock);
 	} else {
 		ret = ath11k_peer_delete(ar, arvif->vdev_id, sta->addr);
 		if (ret)
@@ -10003,6 +9996,28 @@ static int ath11k_mac_station_remove(struct ath11k *ar,
 	return ret;
 }
 
+/*
+ * The RX and TX completion paths and the WMI peer power save event take
+ * peer->sta under base_lock and use it after dropping the lock, in softirq
+ * context or under rcu_read_lock(). Clear it before the grace period that
+ * mac80211 waits for between this call and freeing the station.
+ */
+static void ath11k_mac_op_sta_pre_rcu_remove(struct ieee80211_hw *hw,
+					     struct ieee80211_vif *vif,
+					     struct ieee80211_sta *sta)
+{
+	struct ath11k *ar = hw->priv;
+	struct ath11k_base *ab = ar->ab;
+	struct ath11k_peer *peer;
+
+	spin_lock_bh(&ab->base_lock);
+	list_for_each_entry(peer, &ab->peers, list) {
+		if (peer->sta == sta)
+			peer->sta = NULL;
+	}
+	spin_unlock_bh(&ab->base_lock);
+}
+
 static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 				   struct ieee80211_vif *vif,
 				   struct ieee80211_sta *sta,
@@ -10047,12 +10062,17 @@ static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 
 		mutex_lock(&ar->ab->tbl_mtx_lock);
 		spin_lock_bh(&ar->ab->base_lock);
+		/*
+		 * peer->sta is cleared already; the peer left for the delete
+		 * after the vdev stop is not one that failed to go.
+		 */
 		peer = ath11k_peer_find(ar->ab, arvif->vdev_id, sta->addr);
-		if (peer && peer->sta == sta) {
+		if (peer && !(arvif->deferred_peer_delete &&
+			      ether_addr_equal(arvif->deferred_peer_addr,
+					       sta->addr))) {
 			ath11k_warn(ar->ab, "Found peer entry %pM n vdev %i after it was supposedly removed\n",
 				    vif->addr, arvif->vdev_id);
 			ath11k_peer_rhash_delete(ar->ab, peer);
-			peer->sta = NULL;
 			list_del(&peer->list);
 			kfree(peer);
 			ar->num_peers--;
@@ -10167,6 +10187,7 @@ static const struct ieee80211_ops ath11k_ops = {
 	.set_key                        = ath11k_mac_op_set_key,
 	.set_rekey_data	                = ath11k_mac_op_set_rekey_data,
 	.sta_state                      = ath11k_mac_op_sta_state,
+	.sta_pre_rcu_remove		= ath11k_mac_op_sta_pre_rcu_remove,
 	.sta_set_4addr                  = ath11k_mac_op_sta_set_4addr,
 	.sta_set_txpwr			= ath11k_mac_op_sta_set_txpwr,
 	.link_sta_rc_update		= ath11k_mac_op_sta_rc_update,
-- 
2.53.0

