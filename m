Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575461;
	b=Vd9Fm9z/ZbVRSrEFHNDGHnGGGV9GWTLMl5QJiyqstLz9MpqzvlWOJ0N4B5592ZSAtyTb
	 UGfSTuHpt5bqWg3Fcpi4JMAbwWZxmwoLlD8szn8tgIvJ3skMhLbuAs2hajQ1+DjS8qViD
	 TR/AZk2RN6gnltooQC6PG1mqlN13K25l3rJRCTaDg8ttMdGXYlFyZb3IpFlFoCkcBS7JG
	 S0FNRzrsy39zZOiPzVwf9hHtRW4qcc3wfk8W/rRPLTuiM5dGDeOotlzV9j2AP0No3Rtus
	 6gFT/S0r3B+DWGQhzh3RMqzNRWu4qwGwlbv0eYocV0st/XKPPvedWQNYj7DdEK//pgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z15cRfyTH9t/DWXROPcJXDHjDDDNcs1J9XvMBp5VCyk=;
	b=zt7pmUG5oS85hCWu1i4a+/9Uk8p762ge2Grjy6QDMlW9NLYJcnwIwGf7csaUOqpswtRQ
	 QOhJlWGq6TW2VT8D9XVCJHDVTa13UlQ29LmC/b4ZQ9hPIdlvHB0dx9VWTtrovC9oKjKJO
	 OnCnybtkqAcOPtx19HM7vko+1sFA69xukNoha7s2/vtYMhSzQQVJruMzF98H7vyR7Y8OA
	 SWXXkJFokzkzoQgmrxcO056UCL7manSVwz3P2fY5edNjxn7Kh2HyINNW6RGYR+O7SApZH
	 o70pVpOxEIxqksv4TPC5chwsMHgpj5rYDOnSAwrEXpRIfLOycabTOm9jIgvJXXcMEvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=UxRHaLVZ;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 997B2606A682
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 997B2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=UxRHaLVZ
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6ba1e22ff4dso3025425a12.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:44:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575460; x=1797180260; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z15cRfyTH9t/DWXROPcJXDHjDDDNcs1J9XvMBp5VCyk=;
        b=UxRHaLVZHRxbcZNYmmL5djFTEAhJVhOCrwHP41Syo/23LE3tRYBwHYSyfoKinAgpUS
         RK5grkaqvykm4qNT1j7WV/BGB172uR9YDVGmIx+UB6Is4tYgRYqtGQPwVM51+80LOu3R
         JK9Ofzct6xYDec7emH0/fyjHW4nzRsg404GJnwckhveaAXDbequyhTebfJ5TyoBPRSZE
         ykkP/Z4nW8Ss3O1+e5nro4LT5ZGrbwLXEcmRlw2NTJ+u1qcwlPKvQRZi5P4WsxW+Xdle
         GqXPk1X/Xjk+Ut/V86bL5OXv29AR3D3fXrx+1bhyWT9HkcMa/cy1fYZBY+2hd2bhj6CG
         pCBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575460; x=1797180260;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z15cRfyTH9t/DWXROPcJXDHjDDDNcs1J9XvMBp5VCyk=;
        b=BcGGxU8Cfh3hSwyzZ+IlX+PYlUSYcwCQrZuXrvqWQ/MLSTk6jQA/Jn95XbDDGIZlHy
         110GUh6cimA/SzNgYPAeqNuZ1AWcafXrGzFfSlivdxZX0jOjqcnrp2Tz6MPdkcjeTuR7
         oiyWJps9RXjsQrTHbuqW6wXuz09eJiAz18qlG7om+6r+qBMVEdODqY9RaaCtJGiKDMjh
         I8f7R98Cwj8QXSmZiBmw7BatqHN8shLOHdGJJbu6EDg73doAoPwjr0Av0Wqbu6xxSB8I
         1vSMAn6eb3Nr9B2IcGBVGBAytozPaFpyTDsE/k/FlwvXw1mFBzYl32Thxrr9UXHDaHy4
         WdtA==
X-Forwarded-Encrypted: i=1; AL+hErFu55++ovv6NMftoumHItT3AiB6VBV+KbrMca80FHvIodiZ13BcerCaK7vQotTD4+qKxuItCRa3PEebxgk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8fn4LO2f/kZZEI91DldSnTW3sxnKS2XY7gCF98FJS5h9vnyB6
	6Pi63YkxigJv7d8TN1RNbmeZ7JVohsZqcipX7iFZKPydGWFWliaCgRlhW2VV53nLOw==
X-Gm-Gg: AZFdTZdvFIsoWIUTo9Lo/AS9UTGaZX0xJ6gd97C128tBn+tHVYpsHDkJOg3murBSmaL
	2emBf/OImiSQA9pU6KLtnyOMg5auerPbcwhCht+7GZICfH34yuYCc2Mydix5ql65RjgsVUEGcYd
	gU3mMF4MdSrevI2AZGcMaeEJSOTSxdNqzWKBjuBU95JKbWIkGd9ClgeYvxvJ4n/Eo3WW25GHOKF
	Bm3iDUmNP1S9Tabw2f6svfuHwMLy0DFI5AxkpZfsP6oYuXSKyqGdSwMcKyQx1nbDiHOmPqEDqlZ
	d2hHaeXGyQy2DsP6Azp1NjVZalnMqP7ry9GutrNzHGooEL07z6M9nj9DJtwULxJ6bQeVZ3IOjkS
	XDHCcyaKHM8zgwhXY6Ett/jAYB+2vijz/HnPTYoSLVviU0YMTMmUQRPufrL3b2/56TY2PBgQoRh
	vhHLjP4ZOsQ0eg2QA3reojYhfijcDZsUfy2k9htNU3YwW9cD6pBfcd1qOgn9Ep0A/Yj0EmMkVgP
	E9jchmtDS6vfBgSzgDlfxVQwFVE8/HMn2uqaNPGC6pEHzhmSLNc1wY0UYsGD0s17o+JIE7Kjeft
	a0Pq5Jpv1V2O+bPuXSG1SpPDg34DWStB4HXiJFirgc1FZI7M1q7fct1g1JItorXBspkAMfYVIO7
	BJsR2hXwNmY1MpbDFJJyUXeH0xW0bulwtDvwmfsK4triFEfJRR5shN2ykoeQRFc39U2Lg/NhdYx
	0zvmwyF9AXCf0XgOD8tqUwyicVkHopw/Qdb2Ij8n6MZ9Ehfkv1WR3S+hizmr8Lk2Fzsm5kSayYB
	q8IryN3LjE5uEBI8UthGg7xxE+z7HpcyOZKCFlZANw4fxRN60wrQb9zqVPqpMDokOIXfA9LQ/vv
	WYq4VEDE4tH5HU5EbG6tCZNfbHobKK7o2sTUMEU4fhY=
X-Received: by 2002:a05:6402:4517:b0:6b1:da03:d01d with SMTP id 4fb4d7f45d1cf-6bcc1d20301mr4894233a12.34.1796575459393;
        Sun, 06 Dec 2026 08:44:19 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:18 -0800 (PST)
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
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Wen Gong <quic_wgong@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>
Subject: [PATCH ath-next v4 03/14] wifi: ath11k: drop decapped frames with a source other than the station
Date: Sun,  6 Dec 2026 17:44:01 +0100
Message-ID: <20261206164412.2654357-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206164412.2654357-1-julius@bairaktaris.de>
References: <20261206164412.2654357-1-julius@bairaktaris.de>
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

With Ethernet decap (frame_mode=2), ath11k hands mac80211 the Ethernet
source address of a decapped MSDU without comparing it with the address
of the station that sent it. ieee80211_rx_8023() delivers the frame
under that source, and for EAPOL and decrypted group frames
ath11k_dp_rx_h_undecap_eth() writes it into the 802.11 header it
rebuilds. mac80211 compares the source with the station only for the
A-MSDU subframes it deaggregates itself (check_sa in
__ieee80211_rx_h_amsdu()).

On IPQ8074 hw2.0 with firmware WLAN.HK.2.12-01460, the firmware passes
the fourth address of a 4-address data frame through as the Ethernet
source, also from a station the AP has not set up for 4-address use. A
station associated to the AP can therefore turn on 4-address mode on
its own side and send frames under any source address, and a bridge on
the AP learns that address on the Wi-Fi port. An ath10k station sent
200 broadcasts with a forged source this way, and all 200 reached the
AP's bridge.

On an AP vdev, drop an Ethernet II frame from a peer that does not use
four addresses when its source is not the peer's address. Frames of a
4-address station keep their path, as do frames on a station vdev,
whose sources are the hosts behind the access point.
ath11k_dp_rx_h_mpdu() looks the peer up under base_lock already; it now
returns an error for such a frame and both callers free it. ath12k
already hands such 4-address frames to mac80211 as 802.11 frames
(ath12k_dp_rx_h_undecap()), and mac80211 drops them on an AP interface.

Found by an LLM review (Claude) of the code; the trigger above was
then reproduced on hardware.

Fixes: 2167fa606c0f ("ath11k: Add support for RX decapsulation offload")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 58 ++++++++++++++++++++++---
 1 file changed, 51 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index a2c359cc8e927..516856c531a98 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2291,13 +2291,47 @@ ath11k_dp_rx_h_find_peer(struct ath11k_base *ab, struct sk_buff *msdu)
 	return peer;
 }
 
-static void ath11k_dp_rx_h_mpdu(struct ath11k *ar,
-				struct sk_buff *msdu,
-				struct hal_rx_desc *rx_desc,
-				struct ieee80211_rx_status *rx_status)
+/*
+ * With Ethernet decap the hardware takes the source address from the frame,
+ * for a four-address frame from address 4, which a station can send although
+ * the access point did not set it up for four addresses, and mac80211's 802.3
+ * path and ath11k_dp_rx_h_undecap_eth() take it as the address of the station.
+ * An access point takes no other source from a station that does not use four
+ * addresses.
+ */
+static bool ath11k_dp_rx_h_eth_sa_valid(struct ath11k_base *ab,
+					struct ath11k_peer *peer,
+					struct hal_rx_desc *rx_desc,
+					struct sk_buff *msdu)
+{
+	struct ath11k_sta *arsta;
+	struct ethhdr *eth;
+
+	lockdep_assert_held(&ab->base_lock);
+
+	if (ath11k_dp_rx_h_msdu_start_decap_type(ab, rx_desc) !=
+	    DP_RX_DECAP_TYPE_ETHERNET2_DIX || !peer->sta)
+		return true;
+
+	arsta = ath11k_sta_to_arsta(peer->sta);
+	if (arsta->arvif->vdev_type != WMI_VDEV_TYPE_AP || arsta->use_4addr_set)
+		return true;
+
+	if (msdu->len < ETH_HLEN)
+		return false;
+
+	eth = (struct ethhdr *)msdu->data;
+	return ether_addr_equal(eth->h_source, peer->addr);
+}
+
+static int ath11k_dp_rx_h_mpdu(struct ath11k *ar,
+			       struct sk_buff *msdu,
+			       struct hal_rx_desc *rx_desc,
+			       struct ieee80211_rx_status *rx_status)
 {
 	bool  fill_crypto_hdr;
 	enum hal_encrypt_type enctype;
+	bool sa_valid = true;
 	bool is_decrypted = false;
 	struct ath11k_skb_rxcb *rxcb;
 	struct ieee80211_hdr *hdr;
@@ -2322,11 +2356,16 @@ static void ath11k_dp_rx_h_mpdu(struct ath11k *ar,
 			enctype = peer->sec_type_grp;
 		else
 			enctype = peer->sec_type;
+		sa_valid = ath11k_dp_rx_h_eth_sa_valid(ar->ab, peer, rx_desc,
+						       msdu);
 	} else {
 		enctype = ath11k_dp_rx_h_mpdu_start_enctype(ar->ab, rx_desc);
 	}
 	spin_unlock_bh(&ar->ab->base_lock);
 
+	if (!sa_valid)
+		return -EINVAL;
+
 	rx_attention = ath11k_dp_rx_get_attention(ar->ab, rx_desc);
 	err_bitmap = ath11k_dp_rx_h_attn_mpdu_err(rx_attention);
 	if (enctype != HAL_ENCRYPT_TYPE_OPEN && !err_bitmap)
@@ -2360,13 +2399,15 @@ static void ath11k_dp_rx_h_mpdu(struct ath11k *ar,
 			       enctype, rx_status, is_decrypted);
 
 	if (!is_decrypted || fill_crypto_hdr)
-		return;
+		return 0;
 
 	if (ath11k_dp_rx_h_msdu_start_decap_type(ar->ab, rx_desc) !=
 	    DP_RX_DECAP_TYPE_ETHERNET2_DIX) {
 		hdr = (void *)msdu->data;
 		hdr->frame_control &= ~__cpu_to_le16(IEEE80211_FCTL_PROTECTED);
 	}
+
+	return 0;
 }
 
 static void ath11k_dp_rx_h_rate(struct ath11k *ar, struct hal_rx_desc *rx_desc,
@@ -2664,7 +2705,9 @@ static int ath11k_dp_rx_process_msdu(struct ath11k *ar,
 	}
 
 	ath11k_dp_rx_h_ppdu(ar, rx_desc, rx_status);
-	ath11k_dp_rx_h_mpdu(ar, msdu, rx_desc, rx_status);
+	ret = ath11k_dp_rx_h_mpdu(ar, msdu, rx_desc, rx_status);
+	if (ret)
+		goto free_out;
 
 	rx_status->flag |= RX_FLAG_SKIP_MONITOR | RX_FLAG_DUP_VALIDATED;
 
@@ -4056,7 +4099,8 @@ static int ath11k_dp_rx_h_null_q_desc(struct ath11k *ar, struct sk_buff *msdu,
 
 	ath11k_dp_rx_h_ppdu(ar, desc, status);
 
-	ath11k_dp_rx_h_mpdu(ar, msdu, desc, status);
+	if (ath11k_dp_rx_h_mpdu(ar, msdu, desc, status))
+		return -EINVAL;
 
 	rxcb->tid = ath11k_dp_rx_h_mpdu_start_tid(ar->ab, desc);
 
-- 
2.53.0

