Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994887;
	b=hvanEp7K9sDRU7Dgmszl67+UAdSU4il6CCFWuYL1FlvUncu7VHqL4PkM+psNVUaVL05H
	 DuHU33bQuUsdNyo0BW1BQaz5WYf0ujKdxeK9Z9ReKZXywKr+dZ0Pv2BMwbq4gMXP1E0Xd
	 Zfb/YfmzDDKrJSYQStF1vg+s+Nk9axPxF7EoWFs+h6El662uMT3zIfSkZ+1Q1ITRUYWaB
	 GEmM7VdF+rIbmYN9/LSv7R8R8pHAA850YTNhtPmGcMqW4B0ksHukIBYNDSKici3MyqrYq
	 ovbtVuZ1R+9AgmSsj1UIy8FMONpv+OnBG6oWAYDZ56ORPn7BZ8SbI2/IKO0lfMcsfVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5MUE5VsKDv0D64ZEknmmDZqJ/KzGAcCMz+HKiC550K8=;
	b=g3wUUTEGBJmvy285mVV6AsZ7GRcJzWkhbD8wEti48Oo6TcHFoz81dhh01WjU/wOpDF0f
	 Hvcz2HjdSy41Dzerd5qaKG+eIdSAletsvkhLLcrU7wwGNrmh55AuhPuTTJHp+b0v5m+X+
	 u/S6aNcRcJfjInz6eKE2Uhennu3zz/fslKIpGVQGC36y/wZSw6HM43qZprGsKAA9pDIIe
	 LXMqeAeDixf5AkXhQLOYZ9bsssvZnLrsEa98FpAt2NzULTt204uRaTNk3hZcFBk6XNlAW
	 8eDYFyGFz/ulP1CxNGeuqEhB3VDrnCBrnA/R9Jzwa47MFoZBwCHDfhRoGvAt4fKZcyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yvlM2Rn2;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D151B60A2613
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:01:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D151B60A2613
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yvlM2Rn2
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c59f8a10782so77616166b.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:01:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994885; x=1798599685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5MUE5VsKDv0D64ZEknmmDZqJ/KzGAcCMz+HKiC550K8=;
        b=yvlM2Rn21fWTTvXNN8OiMllDlJADHlfehGi+F591+IdCYOQhoNOtfKRgRAts4PofPU
         U8vpeUhmb+tdcSiDkfyEQcgIIoXGtDBFYcass7qzobBbNsOF13HOSAct0rD1UgQNmiXw
         D5ikV4vFo7gH9JmtSRw/qBt7EOxfkA2PZmOgUEp62NALQyfiWFV5j4pSK4+FQmPk7vRr
         Qc3gnfkTdKpRZIpZWf2uwuILuE/e/Y0aHWyr8E7aR2RnEA9ZwmgkFswo+wd28YY6DTDD
         CrGUXfcUWYQSlQ8IGUHc50XGZBlKmKODOqKmSTfFoezulgwHKhgvNTpAZUQv0Wx0nER+
         ksFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994885; x=1798599685;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5MUE5VsKDv0D64ZEknmmDZqJ/KzGAcCMz+HKiC550K8=;
        b=kTuejQqR/ke7AfSHOr66FB9MXK2Mhzd+NKEsg1on3BjJJBqNal35AGByNQ/DUshdd1
         rqGultdjKd3G3qpgc22qR9yWUZjOeb3k/uY+I+Pp11PvCjMTUKm1HhXn9HpFe5Fb5O3+
         JBU+tSOZkmffP1zuP3/7yvdxa9ojjaNC5/8b3pfElPPv3fYd8MOKqpNlyukTQjoTm5mm
         TNVK0rqzgr3l5UWGlh8Ji8arZqMMzyHiIq6wpwvFeg7oD2vsd4rOMgDe5VXrBakxPvbh
         n8wiQspyq4O8Fu/d03s9W5qDhIuReIEqi2qVUK2HdsLaZgyK96Lb0DYAekAvaXHXi5vb
         yZgw==
X-Forwarded-Encrypted: i=1; AL+hErEpb5HD5wsGiHZBWCiayJZnybwjuxTalOhWvVHzLFnUvFxVPCLeBtOJBR0bLCyiNVuS9vUg5Sxohywx/U4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjAYWgotmSLEmBEvU0Vb6B9UbY4MVHSerULnMxeDLl8/i8k22Y
	rHr8FyUrFvymKKz7m3Fqka42UjjrjUj8+vu7uFn1Kie9NW9EmR+5qHpnMqdNb7Qacg==
X-Gm-Gg: AZFdTZeLwqhFnah6pciYLuv3ic6GOM/9Ouo58pW5HrMyWf7dXKS8ZfngNEE1UB/YdST
	Mw3jMm39qdyQ14blg7o08lYMMMMHFZIq4Lkk856+dqgS3bHiGpG5aL6ZlmXakEjpvJqw+qI1U2A
	3AEAzGMvnctYEsz/mJ2jvRmktfIic58iyLVAl11cVDf7i1bCM0mOBFS8JNCl+jwi4VpoQwWEVge
	6PWwJG+Pwhoy4r+/rtDuHQlqoxRdZDEHNA0YuWWOh/JumebU4xKq844/rqQFijPBeez2X3KO5Vt
	8JXvgX4nPJnR9IAKzsSntRDvRt1dXg+aGXFfQHeFQk1gFKvwas9UtTos4PvQrdoG27QIx3/KA9w
	2sRxC98lvgC/SvW/eg4cPbFplwufOfdDefFiPXR+ichqRnTUpf+rV/QFTSTHpmfvcvA1vwsLkYY
	S3wL19JtyI0l4srxZvzhHLyZQvqBECbBapzRzq13QFcwZZzB1wKSgdkzaoZRC1KL4w9Xuc9AvJz
	jRuFeNIg9Bik1ScOHzl1En4dlgIBb8+IMfOlJnlcGv4aaHEZ7W6eMOqklQSCO2GtzscT+8AnIHF
	p2l/3n6dZf1g7ipeKOnhLpbmYJ3d1+GrO0ZENWjkLfL73YBV+/D3GW3jYxE9OWSIMOE1zgGBabI
	tq0X3lLlZ4QAY1c+3wLD/USk7a7G1j3+Ic3cPI5SG2Yb1lZVXCmeatQ6PwvQEC01OF16K/WWdJx
	J++rxsP9vbwM0UhZj/VlD4lg2nyZKbTz1pTUgZwxLGmUK0HSxnlQ1W6KSnksVikBywveOMe5lwV
	tiDHXCt0Yzlj/ZmXUnzrp8webesxwrviD/sUqcL1EquII0yFXvw84MNQuXcHEAOJcz2k3CpXUJK
	GpNGZJcjvojhVAjtMKGAzIyNPqmalKEZAQ==
X-Received: by 2002:a17:907:3f04:b0:c59:dbf5:ea21 with SMTP id a640c23a62f3a-c59ea80f02amr254660766b.36.1797994885354;
        Tue, 22 Dec 2026 19:01:25 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:24 -0800 (PST)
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
Subject: [PATCH ath-next v5 15/15] wifi: ath11k: drop a raw MPDU that comes in several MSDUs
Date: Wed, 23 Dec 2026 04:00:49 +0100
Message-ID: <40712f3d78c1469a90e6b5795491df8336d3ae74.1797994596.git.julius@bairaktaris.de>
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

With raw decap, ath11k_dp_rx_h_undecap_raw() expects the whole MPDU in one
MSDU. For any other it warns once and returns, but its callers go on and
hand the MSDU to mac80211 with its FCS and crypto trailer, or without an
802.11 header.

Report the failure and drop the frame.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 58 +++++++++++++++----------
 1 file changed, 34 insertions(+), 24 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index c0f83ca786492..9bb86a1a368b4 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2093,26 +2093,26 @@ static void ath11k_dp_rx_h_undecap_nwifi(struct ath11k *ar,
 	ether_addr_copy(ieee80211_get_SA(hdr), sa);
 }
 
-static void ath11k_dp_rx_h_undecap_raw(struct ath11k *ar, struct sk_buff *msdu,
-				       enum hal_encrypt_type enctype,
-				       struct ieee80211_rx_status *status,
-				       bool decrypted)
+static int ath11k_dp_rx_h_undecap_raw(struct ath11k *ar, struct sk_buff *msdu,
+				      enum hal_encrypt_type enctype,
+				      struct ieee80211_rx_status *status,
+				      bool decrypted)
 {
 	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(msdu);
 	struct ieee80211_hdr *hdr;
 	size_t hdr_len;
 	size_t crypto_len;
 
-	if (!rxcb->is_first_msdu ||
-	    !(rxcb->is_first_msdu && rxcb->is_last_msdu)) {
-		WARN_ON_ONCE(1);
-		return;
-	}
+	/* A raw MPDU is expected in one MSDU; there is no 802.11 header or
+	 * FCS to strip in a part of one.
+	 */
+	if (WARN_ON_ONCE(!(rxcb->is_first_msdu && rxcb->is_last_msdu)))
+		return -EINVAL;
 
 	skb_trim(msdu, msdu->len - FCS_LEN);
 
 	if (!decrypted)
-		return;
+		return 0;
 
 	hdr = (void *)msdu->data;
 
@@ -2150,6 +2150,8 @@ static void ath11k_dp_rx_h_undecap_raw(struct ath11k *ar, struct sk_buff *msdu,
 			(void *)msdu->data, hdr_len);
 		skb_pull(msdu, crypto_len);
 	}
+
+	return 0;
 }
 
 static void *ath11k_dp_rx_h_find_rfc1042(struct ath11k *ar,
@@ -2227,11 +2229,11 @@ static void ath11k_dp_rx_h_undecap_eth(struct ath11k *ar,
 	ether_addr_copy(ieee80211_get_SA(hdr), sa);
 }
 
-static void ath11k_dp_rx_h_undecap(struct ath11k *ar, struct sk_buff *msdu,
-				   struct hal_rx_desc *rx_desc,
-				   enum hal_encrypt_type enctype,
-				   struct ieee80211_rx_status *status,
-				   bool decrypted)
+static int ath11k_dp_rx_h_undecap(struct ath11k *ar, struct sk_buff *msdu,
+				  struct hal_rx_desc *rx_desc,
+				  enum hal_encrypt_type enctype,
+				  struct ieee80211_rx_status *status,
+				  bool decrypted)
 {
 	u8 *first_hdr;
 	u8 decap;
@@ -2246,9 +2248,8 @@ static void ath11k_dp_rx_h_undecap(struct ath11k *ar, struct sk_buff *msdu,
 					     enctype, status);
 		break;
 	case DP_RX_DECAP_TYPE_RAW:
-		ath11k_dp_rx_h_undecap_raw(ar, msdu, enctype, status,
-					   decrypted);
-		break;
+		return ath11k_dp_rx_h_undecap_raw(ar, msdu, enctype, status,
+						  decrypted);
 	case DP_RX_DECAP_TYPE_ETHERNET2_DIX:
 		ehdr = (struct ethhdr *)msdu->data;
 
@@ -2272,6 +2273,8 @@ static void ath11k_dp_rx_h_undecap(struct ath11k *ar, struct sk_buff *msdu,
 		/* TODO: Handle undecap for these formats */
 		break;
 	}
+
+	return 0;
 }
 
 static struct ath11k_peer *
@@ -2357,6 +2360,7 @@ static int ath11k_dp_rx_h_mpdu(struct ath11k *ar,
 	u8 peer_addr[ETH_ALEN] __aligned(2);
 	u32 err_bitmap;
 	u8 decap;
+	int ret;
 
 	/* PN for multicast packets will be checked in mac80211 */
 	rxcb = ATH11K_SKB_RXCB(msdu);
@@ -2426,8 +2430,10 @@ static int ath11k_dp_rx_h_mpdu(struct ath11k *ar,
 	}
 
 	ath11k_dp_rx_h_csum_offload(ar, msdu);
-	ath11k_dp_rx_h_undecap(ar, msdu, rx_desc,
-			       enctype, rx_status, is_decrypted);
+	ret = ath11k_dp_rx_h_undecap(ar, msdu, rx_desc,
+				     enctype, rx_status, is_decrypted);
+	if (ret)
+		return ret;
 
 	if (!is_decrypted || fill_crypto_hdr)
 		return 0;
@@ -3442,8 +3448,11 @@ static int ath11k_dp_rx_h_verify_tkip_mic(struct ath11k *ar, struct ath11k_peer
 	}
 
 	ath11k_dp_rx_h_ppdu(ar, rx_desc, rxs);
-	ath11k_dp_rx_h_undecap(ar, msdu, rx_desc,
-			       HAL_ENCRYPT_TYPE_TKIP_MIC, rxs, true);
+	if (ath11k_dp_rx_h_undecap(ar, msdu, rx_desc,
+				   HAL_ENCRYPT_TYPE_TKIP_MIC, rxs, true)) {
+		dev_kfree_skb_any(msdu);
+		return -EINVAL;
+	}
 	ieee80211_rx(ar->hw, msdu);
 	return -EINVAL;
 }
@@ -4223,8 +4232,9 @@ static bool ath11k_dp_rx_h_tkip_mic_err(struct ath11k *ar, struct sk_buff *msdu,
 	status->flag |= (RX_FLAG_MMIC_STRIPPED | RX_FLAG_MMIC_ERROR |
 			 RX_FLAG_DECRYPTED);
 
-	ath11k_dp_rx_h_undecap(ar, msdu, desc,
-			       HAL_ENCRYPT_TYPE_TKIP_MIC, status, false);
+	if (ath11k_dp_rx_h_undecap(ar, msdu, desc,
+				   HAL_ENCRYPT_TYPE_TKIP_MIC, status, false))
+		return true;
 
 	return false;
 }
-- 
2.53.0

