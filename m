Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994862;
	b=g2dtfALIaHDOxJ8OIU9xy3ODbWZSeT59yQ5WaalhLQQK1/RZ1SxzlnNV/sb1vxbiKtgW
	 iTAnVUsqlNUexf2UD3YihcINZEKa6JBBi9K/ri1+2NhmCkFxqLL75rpRzfR60V64QuCiT
	 h4NgfV+WqxZVKq/1DUX3wKpP2NWfLRmqq7WIhcFid/tC+r84uXdhIMlmj+u12IPbkO0lB
	 5M1bh8HKtfgnlzzfPlFiPLVddKLRrNzsH+D19SZoTw5SnCVBzK2Xwq2XXGaFSvnIrUvFO
	 bTf0/o1ot9ATW2RPk48Sf5wl3FRT1s/ci/XZ7OBEixrrCIsV2YPJeHaQ2in93c1jA2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DdLme77Ivx9YGmXCr3WP2+eE7TX2J1QxcaRHSqjWCj4=;
	b=usdlyY/N0nccMNlGae1zidp2TVp2g/KJt8qjoKAPrLSVR4Nv5RoPB5rr0BrmBeZoNz1J
	 NU9BbiW9fvctK3fsJK0sRtt5LZsdXn+IecRKC5pAC0AkeYSW91NtsYwOmRI2gQaZTU1nH
	 He4tjRGd2kIgw5eqZELOp2JUKB4f8FSxp6ldpyNsu0BSZcWzivSjCCvNE3QjcwNe7msOV
	 zXWdfdmBbneuvyI68rvK0aa+o+uKUnvhydPRS5/6c6wS4gO9+lnRrmQKZH90AF3a8EYlU
	 qask5LQYjGHgc3s4BVZbSHO7oxpeLexWz9uF0DoJIsd69Az3AZOBey0LEeQCQuJyBqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yaAvNZ1N;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C053606A689
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:01:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C053606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yaAvNZ1N
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c566cf8359cso235727266b.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:01:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994861; x=1798599661; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DdLme77Ivx9YGmXCr3WP2+eE7TX2J1QxcaRHSqjWCj4=;
        b=yaAvNZ1NooJPdnNVcVVyjRXZ2rT9lOvXTDdH7gF+0jPQsUg05+QhhhnnXGf8C7v+Gm
         a3bH1gh7fgfjZZnu8D+Nv+DAEyIatW/6Aykx9Y+2PlPG+qM/TcIjes/CdZ1UHm8h7ZRL
         ImyYO1eMvBIykhqGkUFZXOHsDLVP3hHcAIMkLGzAgpMzPmk9/UgYerlvvdt4oe9nhpNi
         VwrTj8fl4AgjOShlWIyP0NApoM9GCULR4pKeSRvqemY6XzXhgWSD0BRxL4eUft+bM/Pi
         3xXoBVlEhsp26aQjRERsFbemd+APdKDGaCgmIdKXR0llalFV8Sf8NB+z6v3rF3jLQSyW
         2GBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994861; x=1798599661;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DdLme77Ivx9YGmXCr3WP2+eE7TX2J1QxcaRHSqjWCj4=;
        b=QY8JzoIKOBgXLTFFuClrLeHudlBMXYcYbN2BcReB0jotkszPbrX7HGhTYNrp2h/e9I
         7O4wnSnvIiBT0pkkHbmCo4izLjrXvPcnnu8oYXuw0HqLH+boYIw0W1M9pMtvCv9ErUIV
         Rs7xz5mrI8cHxQa8XvJTSB6mIUKbPvMEtAHj6NbzJmnHiEQZwXBKHZdrbhjMyxk8sdUa
         xBgSx2SO5H6C/FjG29MHSb+/xnANYa9BAeSbed1aw67sZ3hwBAKwfMAV84QxUxtR5/XJ
         oiFL9ba0FD6fu0mhaVTeUJbF1jj/NR9SmSskPsEKIFlN9adEFMMyz6uAZTnLXMKXL/hk
         tGMA==
X-Forwarded-Encrypted: i=1; AL+hErFoFMtEBakerujh/JyurLJO37wNWoKP9bLQBR4JVNSaEn0UlNo9lGDcUmwrNptcIlmQ5jMKBzXaoFKkDUw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHg+u9RpKMuK8oH6oJpJvDrLRC169tCJbABloPRePRGIXybh4tr
	bflW/D63Qdn4efCE1kAyqG+lMRpr1qS2bxeFhiZXy/9rK3vZt+8KSOuBCm5Qmxm/ew==
X-Gm-Gg: AZFdTZfj88TN3rDc1agDhoX5bh3pnFc1mOLk6DWIBtkhVWSGEYhTr0TGbRRosckOtD9
	kJCiExEbwYV6QNAiZLdkH9uxnTAOH4RskWWflFvGUinYtiYiAVB8cGv4ziZRHbc8rqooZX1QLnE
	BEc3QAG/15A2XPhkoWh8fWJ9rvZGs7KgdPA0eFUcMRqhu8teuS3sHhMj9/qdtGRDu4RytN2Dwk8
	Ek0njI59JtEY8HiZRgH3CDtZoRToX5C/07FPB2JPl0cPnztlT6QAE7x+7QjRQdGuPGL2EnKweaL
	OuXsD9oYv22OD/JCuRKZpRYvNVhu82Y4GBdtGRbX/t5hLYIzQ/aeRdtPgRgrhQvtiJs3k3Sznhg
	MicvAR3nwn27AkRtn7A/sQYE9OPW2G3OE+8Ni4K6lUa0tD/xFPkzteCAbsiY0QdjHbV1CLW7R3H
	5G1Uddl0hVl6uKyfjZicucV3p/aI7BU0vxWJFaiU1mTvrvBvmZVS66dXYBKKOURiarClty1MWUH
	ehFB7pjlWsfcJ9/Q3oIBOmWU9rAgO1L11LWUTnxLbDDRa8mwkK+z8qeZ49sDJ8sLjv68tN1/PwL
	GJf7um7LKcuEXe8UzDeqKZSyqgjRF+5wAj9Y4yU+GkgjC5CPBl910mhKrDjJEZCs2STL0DxfVL4
	XJSxt1ogDZYHb1jqVV0JkNRpDAhE+tQi+OTBw6dr4xphPzoEG61mfz9XvG+i0GKJvWX4/hByzK7
	hCWttVkE2rj4ZtYWc9BMdl5AAo4vbzrsKuCOtwtGtTfw6h0IVW50ykEf2YW0eydu7L4uZn0kygF
	X9k+qrh/wc4ma5IwO7Co4f4XWVt5wt7vBguG8xV3Pzjt2X6je2+Ku4SFPQTlaeBRVVUpffAGNPj
	O/+ctgfdTyhZ0mhcoqpOMqeKWkdiCQ0t6A==
X-Received: by 2002:a17:907:3e9d:b0:c51:5f6:cf70 with SMTP id a640c23a62f3a-c59ea5d4b49mr279723866b.1.1797994860581;
        Tue, 22 Dec 2026 19:01:00 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.00.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:00:59 -0800 (PST)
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
	Sven Eckelmann <sven@narfation.org>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next v5 03/15] wifi: ath11k: drop decapped frames with a source other than the station
Date: Wed, 23 Dec 2026 04:00:37 +0100
Message-ID: <17001b3b6693f90fc782564b3f0a19d776f45c8a.1797994596.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994596.git.julius@bairaktaris.de>
References: <cover.1797994596.git.julius@bairaktaris.de>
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

With Ethernet decap (frame_mode=2) ath11k does not compare the source
address of a received MSDU with the station that sent it. The firmware
passes the fourth address of a 4-address frame through as that source, also
for a station the AP has not set up for 4-address use. Such a station can
send under any address, and a bridge on the AP learns that address on the
Wi-Fi port. mac80211 makes this check only for the A-MSDU subframes it
splits itself.

On an AP vdev, drop a frame whose source is not the address of the station,
unless the station uses four addresses.

hostapd sets up a WDS station when mac80211 reports a 4-address frame of
it. Hand that frame to mac80211 with its 802.11 header: on an AP interface
mac80211 reports and drops it. ath12k does the same.

Compare the address after base_lock is dropped, because it is the first
read of the payload and TX completions take the same lock. The RX and TX
paths do not hold the lock use_4addr_set is written under, use READ_ONCE()
and WRITE_ONCE() for it.

Fixes: 2167fa606c0f ("ath11k: Add support for RX decapsulation offload")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.h  |  2 +
 drivers/net/wireless/ath/ath11k/dp_rx.c | 90 ++++++++++++++++++++++---
 drivers/net/wireless/ath/ath11k/dp_tx.c |  2 +-
 drivers/net/wireless/ath/ath11k/mac.c   |  2 +-
 4 files changed, 83 insertions(+), 13 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef24..23ac48920c442 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -131,6 +131,8 @@ struct ath11k_skb_rxcb {
 	bool is_continuation;
 	bool is_mcbc;
 	bool is_eapol;
+	/* converted back to an 802.11 frame */
+	bool eth_native;
 	struct hal_rx_desc *rx_desc;
 	u8 err_rel_src;
 	u8 err_code;
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index e31cb1099d260..c5ba68a233522 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2243,7 +2243,8 @@ static void ath11k_dp_rx_h_undecap(struct ath11k *ar, struct sk_buff *msdu,
 		/* PN for mcast packets will be validated in mac80211;
 		 * remove eth header and add 802.11 header.
 		 */
-		if (ATH11K_SKB_RXCB(msdu)->is_mcbc && decrypted)
+		if ((ATH11K_SKB_RXCB(msdu)->is_mcbc && decrypted) ||
+		    ATH11K_SKB_RXCB(msdu)->eth_native)
 			ath11k_dp_rx_h_undecap_eth(ar, msdu, first_hdr,
 						   enctype, status);
 		break;
@@ -2275,24 +2276,73 @@ ath11k_dp_rx_h_find_peer(struct ath11k_base *ab, struct sk_buff *msdu)
 	return peer;
 }
 
-static void ath11k_dp_rx_h_mpdu(struct ath11k *ar,
-				struct sk_buff *msdu,
-				struct hal_rx_desc *rx_desc,
-				struct ieee80211_rx_status *rx_status)
+/*
+ * The hardware takes the source of an Ethernet-decapped frame from address 4
+ * of a four-address frame, which a station can send although the access point
+ * did not set it up for four addresses.
+ */
+static bool ath11k_dp_rx_h_peer_is_3addr_sta(struct ath11k_base *ab,
+					     struct ath11k_peer *peer)
+{
+	struct ath11k_sta *arsta;
+
+	lockdep_assert_held(&ab->base_lock);
+
+	if (!peer->sta)
+		return false;
+
+	arsta = ath11k_sta_to_arsta(peer->sta);
+
+	return arsta->arvif->vdev_type == WMI_VDEV_TYPE_AP &&
+	       !READ_ONCE(arsta->use_4addr_set);
+}
+
+static bool ath11k_dp_rx_h_eth_sa_valid(struct sk_buff *msdu, const u8 *addr)
+{
+	struct ethhdr *eth = (struct ethhdr *)msdu->data;
+
+	return msdu->len >= ETH_HLEN && ether_addr_equal(eth->h_source, addr);
+}
+
+/*
+ * Only the descriptor of the first MSDU of an MPDU holds the 802.11 header. In
+ * the others the sender decides what is in its place.
+ */
+static bool ath11k_dp_rx_h_has_a4(struct ath11k_base *ab, struct sk_buff *msdu,
+				  struct hal_rx_desc *rx_desc)
+{
+	struct ieee80211_hdr *hdr;
+
+	if (!ATH11K_SKB_RXCB(msdu)->is_first_msdu)
+		return false;
+
+	hdr = (struct ieee80211_hdr *)ath11k_dp_rx_h_80211_hdr(ab, rx_desc);
+
+	return ieee80211_has_a4(hdr->frame_control);
+}
+
+static int ath11k_dp_rx_h_mpdu(struct ath11k *ar,
+			       struct sk_buff *msdu,
+			       struct hal_rx_desc *rx_desc,
+			       struct ieee80211_rx_status *rx_status)
 {
 	bool  fill_crypto_hdr;
 	enum hal_encrypt_type enctype;
+	bool check_sa = false;
 	bool is_decrypted = false;
 	struct ath11k_skb_rxcb *rxcb;
 	struct ieee80211_hdr *hdr;
 	struct ath11k_peer *peer;
 	struct rx_attention *rx_attention;
+	u8 peer_addr[ETH_ALEN] __aligned(2);
 	u32 err_bitmap;
+	u8 decap;
 
 	/* PN for multicast packets will be checked in mac80211 */
 	rxcb = ATH11K_SKB_RXCB(msdu);
 	fill_crypto_hdr = ath11k_dp_rx_h_attn_is_mcbc(ar->ab, rx_desc);
 	rxcb->is_mcbc = fill_crypto_hdr;
+	decap = ath11k_dp_rx_h_msdu_start_decap_type(ar->ab, rx_desc);
 
 	if (rxcb->is_mcbc) {
 		rxcb->peer_id = ath11k_dp_rx_h_mpdu_start_peer_id(ar->ab, rx_desc);
@@ -2306,11 +2356,24 @@ static void ath11k_dp_rx_h_mpdu(struct ath11k *ar,
 			enctype = peer->sec_type_grp;
 		else
 			enctype = peer->sec_type;
+		if (decap == DP_RX_DECAP_TYPE_ETHERNET2_DIX &&
+		    ath11k_dp_rx_h_peer_is_3addr_sta(ar->ab, peer)) {
+			ether_addr_copy(peer_addr, peer->addr);
+			check_sa = true;
+		}
 	} else {
 		enctype = ath11k_dp_rx_h_mpdu_start_enctype(ar->ab, rx_desc);
 	}
 	spin_unlock_bh(&ar->ab->base_lock);
 
+	/* The payload is not in the cache yet: read it without base_lock */
+	if (check_sa && !ath11k_dp_rx_h_eth_sa_valid(msdu, peer_addr)) {
+		if (!ath11k_dp_rx_h_has_a4(ar->ab, msdu, rx_desc))
+			return -EINVAL;
+		/* mac80211 reports it to hostapd before it drops it */
+		rxcb->eth_native = true;
+	}
+
 	rx_attention = ath11k_dp_rx_get_attention(ar->ab, rx_desc);
 	err_bitmap = ath11k_dp_rx_h_attn_mpdu_err(rx_attention);
 	if (enctype != HAL_ENCRYPT_TYPE_OPEN && !err_bitmap)
@@ -2344,13 +2407,14 @@ static void ath11k_dp_rx_h_mpdu(struct ath11k *ar,
 			       enctype, rx_status, is_decrypted);
 
 	if (!is_decrypted || fill_crypto_hdr)
-		return;
+		return 0;
 
-	if (ath11k_dp_rx_h_msdu_start_decap_type(ar->ab, rx_desc) !=
-	    DP_RX_DECAP_TYPE_ETHERNET2_DIX) {
+	if (decap != DP_RX_DECAP_TYPE_ETHERNET2_DIX) {
 		hdr = (void *)msdu->data;
 		hdr->frame_control &= ~__cpu_to_le16(IEEE80211_FCTL_PROTECTED);
 	}
+
+	return 0;
 }
 
 static void ath11k_dp_rx_h_rate(struct ath11k *ar, struct hal_rx_desc *rx_desc,
@@ -2487,6 +2551,7 @@ static void ath11k_dp_rx_deliver_msdu(struct ath11k *ar, struct napi_struct *nap
 	u8 decap = DP_RX_DECAP_TYPE_RAW;
 	bool is_mcbc = rxcb->is_mcbc;
 	bool is_eapol = rxcb->is_eapol;
+	bool eth_native = rxcb->eth_native;
 
 	if (status->encoding == RX_ENC_HE &&
 	    !(status->flag & RX_FLAG_RADIOTAP_HE) &&
@@ -2543,7 +2608,7 @@ static void ath11k_dp_rx_deliver_msdu(struct ath11k *ar, struct napi_struct *nap
 	 * eapol packets are sent in slow path.
 	 */
 	if (decap == DP_RX_DECAP_TYPE_ETHERNET2_DIX && !is_eapol &&
-	    !(is_mcbc && rx_status->flag & RX_FLAG_DECRYPTED))
+	    !eth_native && !(is_mcbc && rx_status->flag & RX_FLAG_DECRYPTED))
 		rx_status->flag |= RX_FLAG_8023;
 
 	ieee80211_rx_napi(ar->hw, pubsta ? &pubsta->deflink : NULL, msdu, napi);
@@ -2648,7 +2713,9 @@ static int ath11k_dp_rx_process_msdu(struct ath11k *ar,
 	}
 
 	ath11k_dp_rx_h_ppdu(ar, rx_desc, rx_status);
-	ath11k_dp_rx_h_mpdu(ar, msdu, rx_desc, rx_status);
+	ret = ath11k_dp_rx_h_mpdu(ar, msdu, rx_desc, rx_status);
+	if (ret)
+		goto free_out;
 
 	rx_status->flag |= RX_FLAG_SKIP_MONITOR | RX_FLAG_DUP_VALIDATED;
 
@@ -4040,7 +4107,8 @@ static int ath11k_dp_rx_h_null_q_desc(struct ath11k *ar, struct sk_buff *msdu,
 
 	ath11k_dp_rx_h_ppdu(ar, desc, status);
 
-	ath11k_dp_rx_h_mpdu(ar, msdu, desc, status);
+	if (ath11k_dp_rx_h_mpdu(ar, msdu, desc, status))
+		return -EINVAL;
 
 	rxcb->tid = ath11k_dp_rx_h_mpdu_start_tid(ar->ab, desc);
 
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index cac970c92806a..3e8e419b8f799 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -144,7 +144,7 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 
 	if (ieee80211_has_a4(hdr->frame_control) &&
 	    is_multicast_ether_addr(hdr->addr3) && arsta &&
-	    arsta->use_4addr_set) {
+	    READ_ONCE(arsta->use_4addr_set)) {
 		ti.meta_data_flags = arsta->tcl_metadata;
 		ti.flags0 |= FIELD_PREP(HAL_TCL_DATA_CMD_INFO1_TO_FW, 1);
 	} else {
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..558c2cf6646e3 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -5319,7 +5319,7 @@ static void ath11k_mac_op_sta_set_4addr(struct ieee80211_hw *hw,
 
 	if (enabled && !arsta->use_4addr_set) {
 		ieee80211_queue_work(ar->hw, &arsta->set_4addr_wk);
-		arsta->use_4addr_set = true;
+		WRITE_ONCE(arsta->use_4addr_set, true);
 	}
 }
 
-- 
2.53.0

