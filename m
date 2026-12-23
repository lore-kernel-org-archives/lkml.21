Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032406;
	b=JbD3QUCu+7LOPC6udLxc24Wzr246hJCZfXvuNYjMKce2VTpXn9mVz1F/aYqNV7zmXcYz
	 bxobeFKJ24/B+N8t/t/i+eAWo3Nkt5nHriUo38+KSXiTiaP+BDxzoC3Y2epGCTvpLW+L6
	 mNNr7BBW/2jwuR4WoLwzbBdH3jGJkL/RlUcu5Qu80hvf/c3XKRuoeyFjQuULyD5IPiH45
	 fN8hK4OOBiybXZYjtDAW7Ok7OIHlTiH1nmHQ19hizKNi5dgIZx9B/oCQoamLPtdkVtyTS
	 Og9lW2Rmh8PAaDUxLAaC9XC1AYSGwmG9mG6RX2dQbEhSRAxJ0l29SQy0+h8g/hSuhug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6roNM74xJ0R3JfEsgdPNivJ0nihAjlFcmjj/kBaa0JE=;
	b=Gj4IT1XrPQ/7i6ET9/rK5XXjDVULL1iMyXHqZU9X+h7isdVR1j/elDFVfsgPv0THuBPc
	 ++e04SqBaGld9vqK4dWUPCJDgE0P8urmWbK1rviljanJ+Wc1sXooA8qqUgD/Hcj31fLDe
	 kDeYU4ylhF9Mev0M/vLS0hhAo9F3VkgJsw5lY3LajiMYF/SMN0bA5JibpBh0kRG7B88Rt
	 ndlEIXqfNBhxwVpCt2/pB0VpJPLMUDulCTKKb6uQrcbEMdeQUAbm8gao1jxZpsrKdZ8u+
	 ydCbD3GZHr2ct28rFG3FM/setiH6PSqJUczEZ6sZ7y4uxvxNa0zeqlLP5gw7ljjaa2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=w76IMJLF;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDC53606A69C
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:26:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDC53606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=w76IMJLF
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c599d98db65so246882766b.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:26:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032404; x=1798637204; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6roNM74xJ0R3JfEsgdPNivJ0nihAjlFcmjj/kBaa0JE=;
        b=w76IMJLFGiBagS5tAwqaRtbKvhmHFekjrKlTJW9g9ui4SZvIFWFHa++galvLdCn1A6
         zlZ+tWM3zI0vO4LixPb6bIS/xjNpWIZMVQz2qWOW6sxUDJ/AWcjisKOpI8JEmRKqPJPS
         Wc+ZnkH80Zu0EYzGR4196wjsdw5BypUQ+U2Z1sf+3dJt2llKgeGwqVg/bupDnclEZDaF
         B+ZaCT7B94gSNGydg5vLXbo2kb9DmFoLXZD+oXSA2mg+eXqOwnk1y87IllFppSiUo8UD
         I1cZCpO+ne1iiushHZ8SMnJVUpCXZcLcAcFBfvHaDhy4BGrr0YsLEOrmR7zwCLoFuqJU
         Fg8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032404; x=1798637204;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6roNM74xJ0R3JfEsgdPNivJ0nihAjlFcmjj/kBaa0JE=;
        b=zxb+K5yVcz0pYSOMFh2/z+qqM1LlLhvVmDpTlqwyeBAlUYN4mdYB113BbTPI40xZdO
         Qgepn+QIBDZtj5gTRS3D8xP+3oNCM6sdtrFdiWraHz6JF0B870glmPlI+4JaA/62Tnfa
         P3KKEvERogcL2lYDZCfYHo6ApOmAPP5+p5lCDKNmLA4QwoROBX3tLX69fwT5trtdils1
         vBSB8OgFugxly0Tw85va6rmURKlCHs4fCmVkxHlVcIWUR2yTxAYrl4Tz3VEAvs8on19r
         6fI6nZIfRxqy0gAy50tGK44JI9mo3vAfaS+jZQUY2NkCKFT/7nEMwUmmAStxNP62OH8t
         j41Q==
X-Forwarded-Encrypted: i=1; AL+hErGVh1G21Ty/b/Kbe64MLrOBGavoO63HLoayHByshSstYweAy4vxS8YSXeotyJaj1H1BJV8iIr32AaSZWNw=@vger.kernel.org
X-Gm-Message-State: AB4q+uElq3MKZ7aqGR5f60jLAuP0I74JyCVFhwTKVtzcQnmO4LsA2wsH
	ruKwzt50NiuA7IymiCANRvmqzk12pFWJmRsHDpw9oyMMvHyi8HhP9E5wkRziAZlRoA==
X-Gm-Gg: AZFdTZcK+8SDgU0traqLVIMxuOCAaa/A4I25XI7hIteh6OVRxV6B2HeQYh7YLnDmy3z
	Ym8+44Z3gBz7lITcgePTuS5DuKGxotuI82TnAI1SNEUzzDMLOMwpIpk1/D23Orv3fNMvmxj7Q1j
	Adk6xOTfvV6GRgvhOBjzn+i5hTeAWWGEAr1SXA3V+CZhwIMdUeOzPvqgoJI4W+Q599DLfXz1rqj
	+AQZQ53/XlyL7NOETP1Q0x2SODb/xpM6w+ryl/K4pnO8VtPe610xqb7GA9CbldYrofivS9ys75K
	GHeLOsl1oSS1DrTI9xaK0WDR11/izOZ/BMBwQLgDZYOm2xYeQcwysIqPuJB0+B+SWXjCM5KR5WA
	E6gXvUO+sHZlFwqt4bQk7ud8kyt0cceMxUy8kOzyalpZ19Db2mquzEtlvSwHXszkAmUI9fwJg3e
	ylJeHMGOPlX8Lp9HwFJ1/4UbxTNpFn3gi6I1XGXcgAGxabWGr5301GJx25kj81LRe7R4RU8hiaM
	P+3twv0xUaqn2l+DZy/GSnTng08KsHK6M8IhMmdZzQzfPRGejrEAq1WUXdZjBgbvn2FxmMlJ5bS
	lKpseuqiIDHI6hdtcjcz96YozdfYr36f4k9atSiuzijs0VCX+DI5jZw8EwHq8SbusfNJb0buh9g
	vonE/s8PI2/TFDP9Lbs9lZ9Lzba5ARQ6qeE/agv5eECBnzUaD5kBBRXWWLv8SH7c1M5gLvDcE2U
	sFWQtyqYeNeGSWQimrpksuCoKz96GrehXFa0bJ9hQmLmv0Qzxkc4lpnhCa5iW/octblVG4mSGZ7
	sTVn0ATS3gnruIVIMhO/haiD5nyA7zcwhpod0jpg1x+xCAuJ+ZcHvxoaajyn7yuyfwoNREr5mzF
	3YFESL/ASCt4FLBgEgFznehVhvXt/qGvXw==
X-Received: by 2002:a17:907:94cd:b0:c59:9e88:5d93 with SMTP id a640c23a62f3a-c59ea961fbfmr398572266b.48.1798032404290;
        Wed, 23 Dec 2026 05:26:44 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:43 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Reshma Immaculate Rajkumar <reshma.rajkumar@oss.qualcomm.com>,
	Giuseppe Piscitelli <ooonea@gmail.com>
Subject: [PATCH ath-next v2 07/14] wifi: ath11k: clear a station's peer before mac80211's grace period
Date: Wed, 23 Dec 2026 14:26:26 +0100
Message-ID: <4b32e646f1cb7c2c8b402ec456552f1ffa6e5aeb.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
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
which mac80211 calls before that grace period. A reader that took the
station before is in a section the grace period waits for, and a reader
after finds none, which each of them handles. Look the peer up by vdev
and address: a band change takes it out of the hash tables while the
station still uses it.

The fallback in sta_state that frees a host peer entry left by a failed
delete can no longer compare peer->sta and goes by vdev and address
alone, which only one peer can have.

Fixes: 2167fa606c0f ("ath11k: Add support for RX decapsulation offload")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..87c9c596a1673 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -9948,6 +9948,22 @@ static int ath11k_mac_station_remove(struct ath11k *ar,
 	return ret;
 }
 
+static void ath11k_mac_op_sta_pre_rcu_remove(struct ieee80211_hw *hw,
+					     struct ieee80211_vif *vif,
+					     struct ieee80211_sta *sta)
+{
+	struct ath11k_vif *arvif = ath11k_vif_to_arvif(vif);
+	struct ath11k *ar = hw->priv;
+	struct ath11k_base *ab = ar->ab;
+	struct ath11k_peer *peer;
+
+	spin_lock_bh(&ab->base_lock);
+	peer = ath11k_peer_find(ab, arvif->vdev_id, sta->addr);
+	if (peer)
+		peer->sta = NULL;
+	spin_unlock_bh(&ab->base_lock);
+}
+
 static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 				   struct ieee80211_vif *vif,
 				   struct ieee80211_sta *sta,
@@ -9993,11 +10009,10 @@ static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 		mutex_lock(&ar->ab->tbl_mtx_lock);
 		spin_lock_bh(&ar->ab->base_lock);
 		peer = ath11k_peer_find(ar->ab, arvif->vdev_id, sta->addr);
-		if (peer && peer->sta == sta) {
+		if (peer) {
 			ath11k_warn(ar->ab, "Found peer entry %pM n vdev %i after it was supposedly removed\n",
 				    vif->addr, arvif->vdev_id);
 			ath11k_peer_rhash_delete(ar->ab, peer);
-			peer->sta = NULL;
 			list_del(&peer->list);
 			kfree(peer);
 			ar->num_peers--;
@@ -10104,6 +10119,7 @@ static const struct ieee80211_ops ath11k_ops = {
 	.set_key                        = ath11k_mac_op_set_key,
 	.set_rekey_data	                = ath11k_mac_op_set_rekey_data,
 	.sta_state                      = ath11k_mac_op_sta_state,
+	.sta_pre_rcu_remove		= ath11k_mac_op_sta_pre_rcu_remove,
 	.sta_set_4addr                  = ath11k_mac_op_sta_set_4addr,
 	.sta_set_txpwr			= ath11k_mac_op_sta_set_txpwr,
 	.link_sta_rc_update		= ath11k_mac_op_sta_rc_update,
-- 
2.53.0

