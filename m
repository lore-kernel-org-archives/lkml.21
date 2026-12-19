Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660017;
	b=gkyIhaKQzxEsRdPjeXHXl7+wx2GyI5Y1xYUs6nB/nZWT4Tu2U6fsXFXgvl5Co1N9ITvn
	 29Ecx0M1GG6ybpgEp8ziVH0BY4JA6v8cvrRcQabetKRt4QLOWj/t9/SmjD7+Atv5s2XW6
	 fqMSRYe1IWHLHPsVNoFtHVKmI9m8hJ5xl4/1naxroKNCFiIrxgZQQ7BMqmCzPGmjm2rWZ
	 PUoYmeTiRIr3vFp8gWKoI0grw9o9sNANj4kYt4IXPVU2kOy0+z6Eyi9BQI7WHjfxuSyWA
	 RnT3Fl+2oHz4PwHGBUKs6KuxQVkXc2pKa1QlnhVkKxn+sodn4yU5XDVnO0ARHXCLSpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YDn67L4A8qlyld0tWrC+ekMK+LsbKOpW8pHvO1QOM2E=;
	b=ayBlkZ5Nzc4re/5IUU4fScSmxPegylR3DnSW5zivkzO/P5jYbt6dRIl4RuBGa0BIZO7A
	 wK8ASNSNLJf/PGc4WwWuaKaj4GojQPF3nTtblvyshIuLgacp4syBJi+mj5OtFxDAAJpxq
	 KJaWeO4DAm1oQz8KY1iwgHpfwERhbY8SP3yldFmbkJ/zH0zzTph2TA8hWAT4ceTLFlt8y
	 xsPVb0PhjlGJgWNbCWhsEksbNqeIb24L4b+apn3lfEEE0P/temfHlm7MJGcRC7PxVOgmW
	 qCjCm5iEzK/fuImmSIn+eHHliMc9gv3ebakiRxXPQbtW3LfXzZIH8lm8t7He30lxmZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=AH66c9MK;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 586E3606A696
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 586E3606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=AH66c9MK
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c55995a9ca3so363948166b.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:00:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660015; x=1798264815; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YDn67L4A8qlyld0tWrC+ekMK+LsbKOpW8pHvO1QOM2E=;
        b=AH66c9MKb6vsja0t003HEZNCQ6UYY4QJyBEDa1M5kyMo4uCvlQ3Tub6KFc5VuKLJz1
         jBUto0z608aILKlZ6jsbY02LFcjBpd0qJX/hMiyaquSTf3CSBK8LBZ3XHsp7P+tpiPTx
         aD3RgYU7xnwSTZg1Cb+a8IRH6azBjvh0yL7Tbvrz0Sj2WLmIWkGES21bZiY7m7pgO0gI
         uRLovTalKEpyMJl+zR9XZac2axwg62sw50SYLTkDI8BSn5RVSUhJGbaFSgdKBOPNtFdi
         bXabk91JzL+MlAbhaIiF0YLlercAKLKkPb9E1vvLWZ+LvvvymjWvZHRBat6yl1nOAuQw
         oRzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660015; x=1798264815;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YDn67L4A8qlyld0tWrC+ekMK+LsbKOpW8pHvO1QOM2E=;
        b=yIl15F7qseF+EvjIvuVgTTUiU25t/cZ5zmfMeO7us4DTJtq2IE+cCJE7MVnUnszG/P
         6slrR1Z7RiYNXOuB2PTXX+KNz7kfB49QfrUzUgmHdl7c6jpxoO/vOjU9kKluP/U2Ax+D
         yUcOhMwoWXxmJIsc0hT+sy9xQp5bAdIN5VE0pW+F48njn4jJajXKGdpFnG/5JDx608lZ
         PH8J5i+n4c6ktEf0MoL9ZnMJ3PKj1OKpASbu/csPf0kIJnB92xYcPBuHFXSY1dlK/SnP
         3QxwbuhqAEc94W5CJU1u8ruT4V7L8usgAX1V1t71FY23cbjxzSLX//amCoPxbVPLj+li
         21tg==
X-Forwarded-Encrypted: i=1; AL+hErEeWIIhEabhHiWMCd7fxKQyMoHFQAm+CWLc8a8Ph0heVuhUKktOfzsmRGMF0tkJ5roG1OqxPQ28UJgdlOk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMN+KrACjhGS0QhNMMdnIkq6mwIZ2gB8w5mtRABw60TC0rhM/O
	JpeCkNjGr/zqCdq9hsN+VF7Yz/gjxhPM8kCnlqUdlTGbhe8s7cIFxOpL7MKC2obI+A==
X-Gm-Gg: AZFdTZdDi96KS9KAjL8O5VYRt81hQCB7DOT0ephd4G5thc0c7pPGw46NT4zqq/War9E
	+BuhiMpvcdq3DOdqU8c5xDOoHZIH6807J4/vy66YZ+vnFBdWfnEaNEzlxK8e9Alc88pwUmV3al3
	V87VCcVCxCDC7z3mbrN+qEcjGK9vcWUqmmqz476+mRgkiMz4WiDRyCsVh3Z9MoeOT5euEWVOODQ
	9Oi4fRlslQPReZioyU+D/T3g4ll1gT42EMog1l6/KqM4dcniHPS4MN9hFh3cAVKk+XMo3yTX3jt
	FBI0cZ3geppn9RK7bat1IWZUx21CQ6Dgs5bhwjQS61EiHTE4k0Kcu9NSP+ByGyISr+fMvIxwd2i
	6TsFzAmWpgJDGqRZvDex1rIRk0QSbXO7P0DYUxKl66sFS/bEVZ5Fi7lg1h40YX7ccg8fAn+6VFr
	pvsLloJJamue1qUf8N5Ew+lD1EvTjhZO6/TnwFKHVXu5HYTEYKefKczOJbEFzDlkPFXzU5wyFCm
	oEWtH0LDTi4IGvEMntGGOEX+mgB41mM62VjAdkx+3gaIm26z4RFxk20GUJYVk9VlXPNFBf8pj2k
	XgHcVQkuPZ9V2OK4z+uwrOJCRk/IccxuM9rJVH6JLTiLjJrl2wXUYO0QYS7oOTz3j6vzSUMl4/V
	K27iI2bpMlgcLHYVnryfkzVDumyrEmcQaxexr+CntMlJKmjyawH7syu190v46ZIlHx+O5AVOX2b
	PXYnyzNZfxBukzBDhvgSRpp47OPujSHrtLUzyrCL7/qXJVj+Ka2szWveyk0Mq++sG6YhW2v1yDk
	+eS+k6NHzCJMTwlcUwYR8eewjYXJqopYX7r02estiJLefpXQKy7uxKm1dTjPkBZtvSkSKGEUaRy
	obknWRwafDPFG3o7kt/xXRtWI5QNhPwn5w==
X-Received: by 2002:a17:907:9443:b0:c55:8652:d13b with SMTP id a640c23a62f3a-c599c655826mr30041866b.16.1797660014629;
        Fri, 18 Dec 2026 22:00:14 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.22.00.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:14 -0800 (PST)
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
Subject: [PATCH ath-next v2 08/15] wifi: ath11k: do not fail a station state change down the list
Date: Sat, 19 Dec 2026 06:59:49 +0100
Message-ID: <20261219055956.3803827-9-julius@bairaktaris.de>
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

mac80211 moves a station down its states whatever the driver returns,
and it warns when the driver fails such a change ("Driver is not allowed
to fail if the sta_state is transitioning down the list", and
WARN_ON_ONCE() in __sta_info_destroy_part2()). ath11k_mac_op_sta_state()
returns the error of the peer delete for NONE to NOTEXIST and of the
disassociation for ASSOC to AUTH. These fail whenever the firmware does
not answer, for example with -ESHUTDOWN from the WMI layer while the
firmware is down for a recovery, or after the WMI timeouts of a crashed
firmware that is not being recovered, so a station that leaves then
triggers the warnings.

Both branches tear down the host's state for the station whatever the
firmware returns, except for two early returns. On a vdev_start_delay
device, ath11k_mac_station_remove() returns before it frees the rx tid
queues, deletes the peer and frees the station's stats when the early
vdev stop fails; mac80211 frees the station all the same, so these leak.
ath11k_station_disassoc() returns before it clears the peer's keys when
the RTS/CTS protection update fails. Log both failures and go on, and
return 0 for a change down the list; the warnings still say what the
firmware failed.

The firmware needs the BSS peer to handle a vdev stop, as found in
commit b4a0f54156ac ("ath11k: move peer delete after vdev stop of
station for QCA6390 and WCN6855"). When the early vdev stop fails while
the firmware is up, keep that order: delete the peer after the vdev stop
that ath11k_mac_op_unassign_vif_chanctx() sends, through
ath11k_peer_delete(), and keep it until then without the station that
mac80211 frees. If that vdev stop or the delete fails, drop the host's
entry for the peer as ath11k_mac_op_sta_state() does for a peer that
failed to go.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: with the firmware up, delete the peer after the vdev stop when the
    early stop failed; drop the duplicate warning (Sashiko). A failed
    deferred delete drops the host's peer entry.

 drivers/net/wireless/ath/ath11k/core.h |   3 +
 drivers/net/wireless/ath/ath11k/mac.c  | 103 +++++++++++++++++++++----
 2 files changed, 92 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index 2f7fd664346e5..6fdffaaea95a4 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -416,6 +416,9 @@ struct ath11k_vif {
 	struct ath11k_rekey_data rekey_data;
 	u32 num_stations;
 	bool reinstall_group_keys;
+	/* BSS peer whose firmware delete waits for the next vdev stop */
+	u8 deferred_peer_addr[ETH_ALEN];
+	bool deferred_peer_delete;
 
 	struct ath11k_reg_tpc_power_info reg_tpc_info;
 
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 4b19d6b0a24f2..4e630a19f3ff9 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -4979,9 +4979,8 @@ static int ath11k_station_disassoc(struct ath11k *ar,
 
 	if (!sta->wme) {
 		arvif->num_legacy_stations--;
-		ret = ath11k_recalc_rtscts_prot(arvif);
-		if (ret)
-			return ret;
+		/* warns on failure; the keys are cleared in any case */
+		ath11k_recalc_rtscts_prot(arvif);
 	}
 
 	ret = ath11k_clear_peer_keys(arvif, sta->addr);
@@ -7984,6 +7983,54 @@ static int ath11k_mac_start_vdev_delay(struct ieee80211_hw *hw,
 	return 0;
 }
 
+/* Delete the BSS peer that ath11k_mac_station_remove() left for after the
+ * vdev stop, if the vdev did stop.
+ */
+static void ath11k_mac_deferred_peer_delete(struct ath11k_vif *arvif,
+					    bool vdev_stopped)
+{
+	u8 *addr = arvif->deferred_peer_addr;
+	struct ath11k *ar = arvif->ar;
+	struct ath11k_base *ab = ar->ab;
+	struct ath11k_peer *peer;
+	int ret;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
+	if (!arvif->deferred_peer_delete)
+		return;
+
+	arvif->deferred_peer_delete = false;
+
+	if (!vdev_stopped) {
+		ath11k_warn(ab, "vdev %i not stopped, peer %pM not deleted\n",
+			    arvif->vdev_id, addr);
+	} else {
+		ret = ath11k_peer_delete(ar, arvif->vdev_id, addr);
+		if (!ret)
+			return;
+
+		ath11k_warn(ab, "failed to delete peer %pM after vdev %i stop: %d\n",
+			    addr, arvif->vdev_id, ret);
+	}
+
+	/*
+	 * The station is gone: drop what the host keeps of its peer, as
+	 * ath11k_mac_op_sta_state() does for a peer that failed to go.
+	 */
+	mutex_lock(&ab->tbl_mtx_lock);
+	spin_lock_bh(&ab->base_lock);
+	peer = ath11k_peer_find(ab, arvif->vdev_id, addr);
+	if (peer) {
+		ath11k_peer_rhash_delete(ab, peer);
+		list_del(&peer->list);
+		kfree(peer);
+		ar->num_peers--;
+	}
+	spin_unlock_bh(&ab->base_lock);
+	mutex_unlock(&ab->tbl_mtx_lock);
+}
+
 static int ath11k_mac_stop_vdev_early(struct ieee80211_hw *hw,
 				      struct ieee80211_vif *vif)
 {
@@ -8530,6 +8577,7 @@ ath11k_mac_op_unassign_vif_chanctx(struct ieee80211_hw *hw,
 		return;
 	}
 
+	ret = 0;
 	if (arvif->is_started) {
 		ret = ath11k_mac_vdev_stop(arvif);
 		if (ret)
@@ -8539,6 +8587,8 @@ ath11k_mac_op_unassign_vif_chanctx(struct ieee80211_hw *hw,
 		arvif->is_started = false;
 	}
 
+	ath11k_mac_deferred_peer_delete(arvif, !ret);
+
 	if (ab->hw_params.vdev_start_delay &&
 	    arvif->vdev_type == WMI_VDEV_TYPE_MONITOR)
 		ath11k_wmi_vdev_down(ar, arvif->vdev_id);
@@ -9908,27 +9958,44 @@ static int ath11k_mac_station_remove(struct ath11k *ar,
 {
 	struct ath11k_base *ab = ar->ab;
 	struct ath11k_vif *arvif = ath11k_vif_to_arvif(vif);
-	int ret;
+	struct ath11k_peer *peer;
+	int ret = 0;
 
 	if (ab->hw_params.vdev_start_delay &&
 	    arvif->is_started &&
 	    arvif->vdev_type != WMI_VDEV_TYPE_AP) {
 		ret = ath11k_mac_stop_vdev_early(ar->hw, vif);
-		if (ret) {
+		if (ret)
 			ath11k_warn(ab, "failed to do early vdev stop: %d\n", ret);
-			return ret;
-		}
 	}
 
 	ath11k_dp_peer_cleanup(ar, arvif->vdev_id, sta->addr);
 
-	ret = ath11k_peer_delete(ar, arvif->vdev_id, sta->addr);
-	if (ret)
-		ath11k_warn(ab, "Failed to delete peer: %pM for VDEV: %d\n",
-			    sta->addr, arvif->vdev_id);
-	else
-		ath11k_dbg(ab, ATH11K_DBG_MAC, "Removed peer: %pM for VDEV: %d\n",
-			   sta->addr, arvif->vdev_id);
+	/*
+	 * The firmware needs the BSS peer to handle a vdev stop. If the early
+	 * stop failed while the firmware is up, the peer is deleted after the
+	 * stop in ath11k_mac_op_unassign_vif_chanctx(). Until then it stays
+	 * without the station, which mac80211 frees once this returns. A
+	 * firmware that is down has no peers left to delete.
+	 */
+	if (ret && ret != -ESHUTDOWN) {
+		ether_addr_copy(arvif->deferred_peer_addr, sta->addr);
+		arvif->deferred_peer_delete = true;
+
+		spin_lock_bh(&ab->base_lock);
+		peer = ath11k_peer_find(ab, arvif->vdev_id, sta->addr);
+		if (peer && peer->sta == sta)
+			peer->sta = NULL;
+		spin_unlock_bh(&ab->base_lock);
+	} else {
+		ret = ath11k_peer_delete(ar, arvif->vdev_id, sta->addr);
+		if (ret)
+			ath11k_warn(ab, "Failed to delete peer: %pM for VDEV: %d\n",
+				    sta->addr, arvif->vdev_id);
+		else
+			ath11k_dbg(ab, ATH11K_DBG_MAC, "Removed peer: %pM for VDEV: %d\n",
+				   sta->addr, arvif->vdev_id);
+	}
 
 	ath11k_mac_dec_num_stations(arvif, sta);
 	ath11k_mac_station_cleanup(sta);
@@ -10071,6 +10138,14 @@ static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 				    sta->addr);
 	}
 
+	/*
+	 * mac80211 moves the station down whatever is returned, and warns
+	 * if the driver fails such a change. The host side is torn down above
+	 * in any case, and the warning says what the firmware failed.
+	 */
+	if (new_state < old_state)
+		ret = 0;
+
 	mutex_unlock(&ar->conf_mutex);
 	return ret;
 }
-- 
2.53.0

