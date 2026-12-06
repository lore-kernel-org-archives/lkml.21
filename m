Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575469;
	b=qsgklFXirLab6aX28FydORRcG0kNyhyeGauzoahJLhN26nV/RNPfXJSBP+q3PZQjv8X/
	 2zy22Mt6ZOWNvoLIVSdT3og8241CLTG3X/RL5V3yrsxICl7pNFXB4RFuoPf3BEV0pEeY6
	 HZXRKhP02X6GlBi76rMZiNaSLsrs6y9e2KbkaHAX7Uo1OpIVFAVvQyQ6XnxfXPspPY498
	 vRJl0PGcTUDKDWBrymVNz9i0n49oa8UKWvpOMoxrqPcYLC6Hrg3ym0KjmQcxbaq/FT6yX
	 1pqWXo4ozRJRE8GBc8UBpTH+JCB3kyOJJdnqHFr9lx33w05CEdsQLOKviucI+H1hRfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C4/wOMFLubnnLqdSAau8iyZc1KCU1vtPD80JWdQoCsI=;
	b=1tKU+ueUfSEN9dNV9f4PYha3ad3/wjd1Rxs3Bn5rilMXCprG9RiVA4ZthTv3FBlx53KS
	 qJxT2hnsVONts5EalSbap8uN30SDUayd20K9+HqQ9IxyNx3osHWbfCV1gdVzGEIEIPhiU
	 zffSyNYecmulNn5ogq7V7ATtw+0ZsXHmflZJfUQTXvzJodGqw19HuOEUOXtaK61T10Ftf
	 3qBQHG5WCW/emtyMj4rVc7Ncp13eGPNduPgpxQP/DUlp2yHVKGPUGYIGwYq9U0RK1RRPz
	 QRXD0Q8c1KMC3KbZ5EvvCLoYqXcoIZemiWCxtw6OKU6WdVA6Izf7iRDP17gqMjT3c4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qV3awYRJ;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A27606A6AB
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7A27606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qV3awYRJ
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5255770bf8so451074066b.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575467; x=1797180267; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C4/wOMFLubnnLqdSAau8iyZc1KCU1vtPD80JWdQoCsI=;
        b=qV3awYRJziY4uw0SQq4s9Iup5mExORAHnpFjSMufgiqh1Hl5ZwKLXF1ujpcKSu0DSp
         gkMFF436UwsllE06zNT3sp0UDxdarTQLVXzfKzwvitZ3xJd6T/5lQ8AJ2VEC/ArzgzWQ
         eb3swzTL76CnjmocxkDlBGsCSoONH9oFRxifT1X7TfbVV6qQnXFHS1x1IIz6aKlvKkcs
         mi3+ArNO+P0LHa0rmvYZDYnZXInBYlVDtCR2syqv06nNa8zZo0EUQrzfDgUCm3BBDP1y
         WudNwS3MWf6rX0JP0k8JF2lrZ0ghIrsQFcNzqp9sEYGNmmxOUb/tbjuW7mAte3VJ8Uqm
         WiTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575467; x=1797180267;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C4/wOMFLubnnLqdSAau8iyZc1KCU1vtPD80JWdQoCsI=;
        b=0CEPdn+JI0izuYj9wYVz0AMFBfJvIufHZQ6KrquWX4Gl8XBeEqGtFNRfRptOdYpTiP
         s25EhOypB1AckHxN9J0yyAUztJKv/NyTZ5y/dSvaS75nXhP83B/xKxjfjGqvkcLBBbl0
         HbCUQMHnIIlF6f4Y2foQaPyvjAD3Q996Sq0fFot30cuhPYPxpjrLujN0ybgV6c9s2IXl
         TyFcaBDE3wc1FHxRhipRRoQzAUCXT9ay8pJ+dwzJ4qyQ1+aGYymXkLHxOXTunYK4gxqY
         dhYRJ/UASYy8JyhiRFJ819+vA/2lIxdukCwX+mQ2IqKYNMjYzmK8dhBpYr/Cra5DH+PT
         M7Ag==
X-Forwarded-Encrypted: i=1; AL+hErG+1xWLmgZIFtZ63mP+53I3nS1PfVmPX2I4+FtfvmpwDDEl51jsduZKXT+aY2TBVmQex5yxSG9Fo5hXgBs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vs3fhDgR5GTBamdrHmk05PhUD4Bs5dpqozQZSioAwIoyHIYfz
	whrnXy15mx7/RxoZj8nZkiMHmwbepClQMveF5qfggnYiJb662CNqA0F5SLEjjNb05g==
X-Gm-Gg: AZFdTZfdqyIM8einXoz//p6lTVOai823dG0RWLfSkoAVBksB1tqqALukP66J6YrNf7n
	r7AN49NaH+CNLPqVOdGzG80WnKdG2wtLFfNlHMhs6mqhB8/QtMAuED50Hrst5E9W+plAP6h7/72
	8OWkdCC3ps8BaZ5FyzaT4dDsT3QKi6nAwdJVb7Kr/cYD70eA3iZckrud8p1avkZSDctz6UaGxYj
	u8zM1eykIcNuNIxRbAz7z2Kc3FEvNqsPSp3chTFg5X3plCubfMh3B3Yi+ZzOayTA330JuafTIqa
	j6HG+ESMoD/ukw6vfddFQ+ciOrpIpZ8G2IjxSIwSRV0I1Y8liIAl5cxDvh+uEjI1b6RmwpDyTSj
	haJW8bX8Ke72kX/7wL0RxgZl8knuJCNHNMtFoSb9IwbtFUrFI3Gf/Ae9wap6NFdzuX9Un/Bmvyi
	uJN2Fham0YZk6VK7J8fB4d3M5O5LmAwZfw+eeAeBywnLXfU5+c0BgWAFc3Aq6kG6bsK9ViiUIzn
	SYePvYkkpd6i8NMdKYEtctniHazLcnkKk+/m6khil4NTwubR2DQjCat+sCIU7E1IQ+7FPhQB4i3
	cQn6mBGqtWEHQWid6tcVTkWTP3QryBEFgcVpAgX48GfuaWxZ4yx1HuwzE3uglzS46oIdrp0YEjI
	PaUmtvkDAQya6MyH1Gt8gp+Rg7Uvftp/CM6g3PuRWVTeJK8pe7sMHLlt//NR6ETkvELCdpsdHCC
	JC71ZKL+O2Y4Gf3o1jt4Nd7Z2WAPPIJaC6nYJ8VCIRUgaEtI88X/cYP4vSq7nbKdD/Xq7MyoEZs
	2MYpjPz9SBaHl4Fq9ImC41arp5LyWSfmax2DuKOhJvaNLphvRx3yoZikKhqk6IHRAp7iO5hc/bu
	SGwvWBGwCmGQ4Vhx5GNdZ66FZvwkT7IglnnPSxQB0tA=
X-Received: by 2002:a17:907:d91:b0:c55:4a9e:a88f with SMTP id a640c23a62f3a-c554a9eae1amr127992266b.2.1796575467031;
        Sun, 06 Dec 2026 08:44:27 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:25 -0800 (PST)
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
Subject: [PATCH ath-next v4 09/14] wifi: ath11k: free the rest of an MSDU whose length ends early
Date: Sun,  6 Dec 2026 17:44:07 +0100
Message-ID: <20261206164412.2654357-10-julius@bairaktaris.de>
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

ath11k_dp_rx_msdu_coalesce() copies the buffers of an MSDU that spans
several into the first one. Its loop takes the next buffer off the list
before it tests the remaining length:

	while ((skb = __skb_dequeue(msdu_list)) != NULL && rem_len > 0) {

When a buffer with the continuation bit set brings rem_len to 0, the
next pass takes one more buffer and ends the loop without copying or
freeing it. The buffers of the MSDU after that one stay on the list,
and ath11k_dp_rx_process_received_packets() takes each of them for the
start of an MSDU of its own.

Test the length before taking a buffer, and when the loop ends on a
buffer that still has the continuation bit set, free the buffers up to
the last one of the MSDU and drop the MSDU, as the pskb_expand_head()
failure path already does.

The early return for an MSDU length that fits in the first buffer
leaves the buffers after it on the list in the same way. Free them
there too and drop the MSDU.

This takes a descriptor whose continuation bit disagrees with the MSDU
length; with consistent descriptors the last buffer of an MSDU has no
continuation bit and leaves the loop by its break.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 41 ++++++++++++++++---------
 1 file changed, 27 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index b7483c5d40adb..dd1197f849f98 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1755,6 +1755,20 @@ void ath11k_dp_htt_htc_t2h_msg_handler(struct ath11k_base *ab,
 	dev_kfree_skb_any(skb);
 }
 
+static void ath11k_dp_rx_free_msdu_bufs(struct sk_buff_head *msdu_list)
+{
+	struct sk_buff *skb;
+
+	/* Free the buffers up to the last one of the MSDU */
+	while ((skb = __skb_dequeue(msdu_list)) != NULL) {
+		bool is_continuation = ATH11K_SKB_RXCB(skb)->is_continuation;
+
+		dev_kfree_skb_any(skb);
+		if (!is_continuation)
+			break;
+	}
+}
+
 static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
 				      struct sk_buff_head *msdu_list,
 				      struct sk_buff *first, struct sk_buff *last,
@@ -1766,7 +1780,7 @@ static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
 	int buf_first_hdr_len, buf_first_len;
 	struct hal_rx_desc *ldesc;
 	int space_extra, rem_len, buf_len;
-	bool is_continuation;
+	bool is_continuation = true;
 	u32 hal_rx_desc_sz = ar->ab->hw_params.hal_desc_sz;
 
 	/* As the msdu is spread across multiple rx buffers,
@@ -1777,9 +1791,8 @@ static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
 	buf_first_len = DP_RX_BUFFER_SIZE - buf_first_hdr_len;
 
 	if (WARN_ON_ONCE(msdu_len <= buf_first_len)) {
-		skb_put(first, buf_first_hdr_len + msdu_len);
-		skb_pull(first, buf_first_hdr_len);
-		return 0;
+		ath11k_dp_rx_free_msdu_bufs(msdu_list);
+		return -EINVAL;
 	}
 
 	ldesc = (struct hal_rx_desc *)last->data;
@@ -1801,20 +1814,12 @@ static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
 	space_extra = msdu_len - (buf_first_len + skb_tailroom(first));
 	if (space_extra > 0 &&
 	    (pskb_expand_head(first, 0, space_extra, GFP_ATOMIC) < 0)) {
-		/* Free up all buffers of the MSDU */
-		while ((skb = __skb_dequeue(msdu_list)) != NULL) {
-			rxcb = ATH11K_SKB_RXCB(skb);
-			if (!rxcb->is_continuation) {
-				dev_kfree_skb_any(skb);
-				break;
-			}
-			dev_kfree_skb_any(skb);
-		}
+		ath11k_dp_rx_free_msdu_bufs(msdu_list);
 		return -ENOMEM;
 	}
 
 	rem_len = msdu_len - buf_first_len;
-	while ((skb = __skb_dequeue(msdu_list)) != NULL && rem_len > 0) {
+	while (rem_len > 0 && (skb = __skb_dequeue(msdu_list)) != NULL) {
 		rxcb = ATH11K_SKB_RXCB(skb);
 		is_continuation = rxcb->is_continuation;
 		if (is_continuation)
@@ -1839,6 +1844,14 @@ static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
 			break;
 	}
 
+	/* The MSDU length ended before the buffer that ends the MSDU, or
+	 * the list before the MSDU length.
+	 */
+	if (unlikely(is_continuation)) {
+		ath11k_dp_rx_free_msdu_bufs(msdu_list);
+		return -EINVAL;
+	}
+
 	return 0;
 }
 
-- 
2.53.0

