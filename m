Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592886;
	b=BwPo7TlLEzz8VjJFHYNruLMACsOCEclWAE8+DPF0f2or/g9DYoAPsfBvMFW+hpprXpOS
	 SxBAG0rKayU/qIfgNPbcR0TeFjG3ByMatY5QREFi9wM9Lo6FlY74pN4q5nwzBxzZMqnxP
	 BqZ5xuvGcnIQfyF8EXsqkfLYDiFCNroelPxoMijEeHDtbOc//9+y+ICweO6RmWxRggNCf
	 b40VBqeUn4VKtdKbhQX9cyVpsLNUInQRDK2RyCsb39QLOHWJWZCgZBt9ERbaysOg0rlQF
	 DpwLgnAPgnNX4YuV5VZB65nEcvKgMLdpVeIgd5iZ7AA3gPNdFTmG37HkyuWWb+vTAzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xx7rof2KHfRtGLRrfo3hU3zVL3Ldkn6qMJv7WkYNFy4=;
	b=k6B+VJE7RYmtf3LqXr6zIsv2PzcBuzciPXuoW+HplRq2Kv3BWUL2dYMIzPRzkGdzK3uc
	 B6Dl/NelFN7V/mFBy7W6gRrjielJFibSE17KlCvKXiDt6W8WUwE0Q328R5I0lp4iE7HiQ
	 E+hEgevXgoCSs5+Yjk2q39oLtOrs3gEra1j7piMTAScpPsdko3OXdJkIGptDdTHDG9ai6
	 hb0SnOLKp/OJqVFFJznPkVLBOdClj5oujD0bBWL+3nicFOYMBpAld3Nc6lxtPDF7ivwRu
	 6Xn40E6ONuYuQ0QyI5JjD4PHYwWkBOXmrGNFroNS5dTns2aYIb7ndCdQe/sh2mufqzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=R1ulpYjH;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64CF7606A335
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 21:34:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64CF7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=R1ulpYjH
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso3133048a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 13:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796592885; x=1797197685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xx7rof2KHfRtGLRrfo3hU3zVL3Ldkn6qMJv7WkYNFy4=;
        b=R1ulpYjHyDNUXTndpBSyfQnP2VRJPxPtpA0RWgBmDe/n5T6mhY35apSFIb1WYCtAvM
         cksn3XGnYcm21CQBsaRV1QpRqpUFu5CzcwWVSn3MopyKduYg249s5QxAms0/RIabGvpt
         199FHMU3PW4c8oPnotQyyu12gTvD28eam8PksF32ISLUT38/dyK/lrc59wKCQQXNW4yU
         ohZWmWObU/TXuMI62dLPXu09wpEvQPolna20KbzQUWPFW0BT7QoQ4H5ZzCFxB5r/VmYF
         V7zlFUXrF/u494/JIs1EmySSFvMaRJKCT3pyJmIBy3ZtFRygCT/esnz5pHJp/bEfXCxe
         /Oyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592885; x=1797197685;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xx7rof2KHfRtGLRrfo3hU3zVL3Ldkn6qMJv7WkYNFy4=;
        b=NVEo12zumiVwPopimV3ueISBwANYuR5/03Qs3cbTEF0l56eL7AyycQUcb3Bysc/3qT
         2p/704+eMP+4R8ZOGJPd1gv1IlgB2r/BlwkPfN0KSYvowuK8gVs7QfvV7AMSWoZlPKhd
         NbQhPbgjoLCNKaCGo5Atoq5/hvyX5Zc6F2sTvjkCWyAOm8rpNvi/Kg9B6eI5qFIDQlRF
         AENU/4X3+7kV16PxsV7lIrLgxw/oC0IX89Jzpa4G2Xt9m6/85nm/+rPxHh9Mq00/Q22X
         oJ6Fo4achaUAqGIxZ4ZFEsQotTaDhNZaVf9DZj3PH7TbcexGvHmAF1olpQfWKvVtyijf
         b2fQ==
X-Forwarded-Encrypted: i=1; AL+hErGp3FFVb88+tTGKPkvWxOiMgioCpqwOsW96z3m2th146q0F7OPueKRfMFXwT0SreCxnDI/HzuCL/T6GC1c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEV4W82XNLV6WrxyssKTarpNViQfgYhvoBGXEvYJvLG+wsXb08S
	pM3X+qTpY4t0LBYIUL6/a6Iq9f9C4mBH1fnyAE2V8RVekpLFlTCnmmJyKrhzB4/tIg==
X-Gm-Gg: AZFdTZfiAnyvtqIuVfbg+3hwrhVa8c66oClXhWHQ/RpTomBCOzPtxuerYW1eWEgMhQ7
	Vrjhaq0Lls9kQCuFFQCXFBlJ57ZmJruXTS9Bpaqa9KNlB/FYx2eGsP8Mb50rVaxVQfd5N4Kf7IJ
	KImWpNxKnHqTixqgjfIM8wnU9vXFjDi4Hd5wYGdN9i+x86asxzDNCAbL8BOnjPq68PInCQbk+XY
	XvLJZ0bhkJIJIbfEjQ3fEoWVNcbsxmOxB62h9uSDKpo9VqKsM3MvuhnVEImO7dnExA1UJhLzOMh
	15wR2klMdzq4otNqFdOrmunB6tihM2S0KmoK0jNX5bWR4CXS4GsMPSaqyaHioYbLB90RPOT2K/d
	kBEbNOoJTOj70S43N3+u5JgnrVbhhf7hpA5YI/M4heM1MQyp2C4qxsrwzrLQVLpS+lKTULEnCYI
	BMf2Ig1y1e5aWkSQ0uMRYcNp77D/85g3ETObsoQKjcxorjdg14YJ5JwcKyYbkNKaf6XK4uVBTKs
	mrMMyBaZSGLitgYFqK5vJSfemVhrahT0SkzKV0McOew3TaiX9Hv3q5oqAxtuFGPLXG4PjbmlE1i
	Al0PaXEer+EKsrAn2ZP8u1wLdUkRrEsHBuZ2AlEGUA+hGD4fo7NLaYZdbAi8w3TaykKzYRtYm3M
	3dZ9EI6Hjdtey+kdWa+Z2xesJ19/XkMVMJY8ONezL6U25au1UacTZxbd82+3viQaBHeI8klYV1q
	OMQLR3zQD0X92N1obK6sST3pgILQxVY43EYHEATvwWA1tILJ4U8m2IDZBuLSXO/oDe5pyzig9Ik
	N13aHEDJzSecnMsd5G8W/0qnhBJst89G9l/68Agu6+Lnr3XEa1RLWCqkFaXZ8cpnythsf9NSly3
	A0/VqVOUDJtG2w1pT1VfZCqASMILkHVVXxdk+1DkQGc5MdSXacpKdRwX15vH/E9G
X-Received: by 2002:a05:6402:1e8e:b0:6b7:1d67:eeec with SMTP id 4fb4d7f45d1cf-6bcc0c2d044mr4490760a12.14.1796592884903;
        Sun, 06 Dec 2026 13:34:44 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb41a9sm2862046a12.5.2026.12.06.13.34.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:34:43 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v3 7/8] wifi: ath11k: pass the TID of a received 802.3 frame to mac80211
Date: Sun,  6 Dec 2026 22:34:32 +0100
Message-ID: <20261206213433.2093409-8-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206213433.2093409-1-julius@bairaktaris.de>
References: <20261206213433.2093409-1-julius@bairaktaris.de>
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

ath11k_dp_rx_deliver_msdu() delivers frames with Ethernet decap as
RX_FLAG_8023, and mac80211 counted all of them on TID 0. Pass the TID
the driver keeps in rxcb->tid. Copying the rx status into skb->cb
overwrites rxcb, so read it before that.

On the REO path rxcb->tid is the REO queue number, which is
HAL_DESC_REO_NON_QOS_TID for a frame without QoS control. The null
queue descriptor path takes it from the 4-bit TID field of MPDU_START;
set HAL_DESC_REO_NON_QOS_TID there as well when the MPDU has no QoS
control, so mac80211 counts such a frame as non-QoS on both paths.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3:
- No change.

v2:
- Read rxcb->tid before *rx_status = *status overwrites it. Found by
  the hosted Sashiko review of v1.
- Report a frame without QoS control on the null queue descriptor path
  as HAL_DESC_REO_NON_QOS_TID. Found by an LLM review (Claude).

 drivers/net/wireless/ath/ath11k/dp_rx.c | 14 +++++++++++++-
 drivers/net/wireless/ath/ath11k/hw.c    | 25 +++++++++++++++++++++++++
 drivers/net/wireless/ath/ath11k/hw.h    |  1 +
 3 files changed, 39 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6d95f7b343a55..6d09b4c10b6d0 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -70,6 +70,12 @@ static inline bool ath11k_dp_rx_h_mpdu_start_fc_valid(struct ath11k_base *ab,
 	return ab->hw_params.hw_ops->rx_desc_get_mpdu_fc_valid(desc);
 }
 
+static inline bool ath11k_dp_rx_h_mpdu_start_qos_ctrl_valid(struct ath11k_base *ab,
+							    struct hal_rx_desc *desc)
+{
+	return ab->hw_params.hw_ops->rx_desc_get_mpdu_qos_ctrl_valid(desc);
+}
+
 static inline bool ath11k_dp_rx_h_mpdu_start_more_frags(struct ath11k_base *ab,
 							struct sk_buff *skb)
 {
@@ -2446,6 +2452,7 @@ static void ath11k_dp_rx_deliver_msdu(struct ath11k *ar, struct napi_struct *nap
 	u8 decap = DP_RX_DECAP_TYPE_RAW;
 	bool is_mcbc = rxcb->is_mcbc;
 	bool is_eapol = rxcb->is_eapol;
+	u8 tid = rxcb->tid;
 
 	if (status->encoding == RX_ENC_HE &&
 	    !(status->flag & RX_FLAG_RADIOTAP_HE) &&
@@ -2493,6 +2500,7 @@ static void ath11k_dp_rx_deliver_msdu(struct ath11k *ar, struct napi_struct *nap
 
 	rx_status = IEEE80211_SKB_RXCB(msdu);
 	*rx_status = *status;
+	rx_status->tid = min_t(u8, tid, IEEE80211_NUM_TIDS);
 
 	/* TODO: trace rx packet */
 
@@ -4001,7 +4009,11 @@ static int ath11k_dp_rx_h_null_q_desc(struct ath11k *ar, struct sk_buff *msdu,
 
 	ath11k_dp_rx_h_mpdu(ar, msdu, desc, status);
 
-	rxcb->tid = ath11k_dp_rx_h_mpdu_start_tid(ar->ab, desc);
+	/* the REO queue number, as on the REO path */
+	if (ath11k_dp_rx_h_mpdu_start_qos_ctrl_valid(ar->ab, desc))
+		rxcb->tid = ath11k_dp_rx_h_mpdu_start_tid(ar->ab, desc);
+	else
+		rxcb->tid = HAL_DESC_REO_NON_QOS_TID;
 
 	/* Please note that caller will having the access to msdu and completing
 	 * rx with mac80211. Need not worry about cleaning up amsdu_list.
diff --git a/drivers/net/wireless/ath/ath11k/hw.c b/drivers/net/wireless/ath/ath11k/hw.c
index 93f9a03c48dc0..20d0cd9687bc4 100644
--- a/drivers/net/wireless/ath/ath11k/hw.c
+++ b/drivers/net/wireless/ath/ath11k/hw.c
@@ -296,6 +296,12 @@ static bool ath11k_hw_ipq8074_rx_desc_get_mpdu_fc_valid(struct hal_rx_desc *desc
 			   __le32_to_cpu(desc->u.ipq8074.mpdu_start.info1));
 }
 
+static bool ath11k_hw_ipq8074_rx_desc_get_mpdu_qos_ctrl_valid(struct hal_rx_desc *desc)
+{
+	return !!FIELD_GET(RX_MPDU_START_INFO1_MPDU_QOS_CTRL_VALID,
+			   __le32_to_cpu(desc->u.ipq8074.mpdu_start.info1));
+}
+
 static u16 ath11k_hw_ipq8074_rx_desc_get_mpdu_start_seq_no(struct hal_rx_desc *desc)
 {
 	return FIELD_GET(RX_MPDU_START_INFO1_MPDU_SEQ_NUM,
@@ -473,6 +479,12 @@ static bool ath11k_hw_qcn9074_rx_desc_get_mpdu_fc_valid(struct hal_rx_desc *desc
 			   __le32_to_cpu(desc->u.qcn9074.mpdu_start.info11));
 }
 
+static bool ath11k_hw_qcn9074_rx_desc_get_mpdu_qos_ctrl_valid(struct hal_rx_desc *desc)
+{
+	return !!FIELD_GET(RX_MPDU_START_INFO11_MPDU_QOS_CTRL_VALID,
+			   __le32_to_cpu(desc->u.qcn9074.mpdu_start.info11));
+}
+
 static u16 ath11k_hw_qcn9074_rx_desc_get_mpdu_start_seq_no(struct hal_rx_desc *desc)
 {
 	return FIELD_GET(RX_MPDU_START_INFO11_MPDU_SEQ_NUM,
@@ -644,6 +656,12 @@ static bool ath11k_hw_wcn6855_rx_desc_get_mpdu_fc_valid(struct hal_rx_desc *desc
 			   __le32_to_cpu(desc->u.wcn6855.mpdu_start.info1));
 }
 
+static bool ath11k_hw_wcn6855_rx_desc_get_mpdu_qos_ctrl_valid(struct hal_rx_desc *desc)
+{
+	return !!FIELD_GET(RX_MPDU_START_INFO1_MPDU_QOS_CTRL_VALID,
+			   __le32_to_cpu(desc->u.wcn6855.mpdu_start.info1));
+}
+
 static u16 ath11k_hw_wcn6855_rx_desc_get_mpdu_start_seq_no(struct hal_rx_desc *desc)
 {
 	return FIELD_GET(RX_MPDU_START_INFO1_MPDU_SEQ_NUM,
@@ -917,6 +935,7 @@ const struct ath11k_hw_ops ipq8074_ops = {
 	.rx_desc_get_ldpc_support = ath11k_hw_ipq8074_rx_desc_get_ldpc_support,
 	.rx_desc_get_mpdu_seq_ctl_vld = ath11k_hw_ipq8074_rx_desc_get_mpdu_seq_ctl_vld,
 	.rx_desc_get_mpdu_fc_valid = ath11k_hw_ipq8074_rx_desc_get_mpdu_fc_valid,
+	.rx_desc_get_mpdu_qos_ctrl_valid = ath11k_hw_ipq8074_rx_desc_get_mpdu_qos_ctrl_valid,
 	.rx_desc_get_mpdu_start_seq_no = ath11k_hw_ipq8074_rx_desc_get_mpdu_start_seq_no,
 	.rx_desc_get_msdu_len = ath11k_hw_ipq8074_rx_desc_get_msdu_len,
 	.rx_desc_get_msdu_sgi = ath11k_hw_ipq8074_rx_desc_get_msdu_sgi,
@@ -957,6 +976,7 @@ const struct ath11k_hw_ops ipq6018_ops = {
 	.rx_desc_get_ldpc_support = ath11k_hw_ipq8074_rx_desc_get_ldpc_support,
 	.rx_desc_get_mpdu_seq_ctl_vld = ath11k_hw_ipq8074_rx_desc_get_mpdu_seq_ctl_vld,
 	.rx_desc_get_mpdu_fc_valid = ath11k_hw_ipq8074_rx_desc_get_mpdu_fc_valid,
+	.rx_desc_get_mpdu_qos_ctrl_valid = ath11k_hw_ipq8074_rx_desc_get_mpdu_qos_ctrl_valid,
 	.rx_desc_get_mpdu_start_seq_no = ath11k_hw_ipq8074_rx_desc_get_mpdu_start_seq_no,
 	.rx_desc_get_msdu_len = ath11k_hw_ipq8074_rx_desc_get_msdu_len,
 	.rx_desc_get_msdu_sgi = ath11k_hw_ipq8074_rx_desc_get_msdu_sgi,
@@ -997,6 +1017,7 @@ const struct ath11k_hw_ops qca6390_ops = {
 	.rx_desc_get_ldpc_support = ath11k_hw_ipq8074_rx_desc_get_ldpc_support,
 	.rx_desc_get_mpdu_seq_ctl_vld = ath11k_hw_ipq8074_rx_desc_get_mpdu_seq_ctl_vld,
 	.rx_desc_get_mpdu_fc_valid = ath11k_hw_ipq8074_rx_desc_get_mpdu_fc_valid,
+	.rx_desc_get_mpdu_qos_ctrl_valid = ath11k_hw_ipq8074_rx_desc_get_mpdu_qos_ctrl_valid,
 	.rx_desc_get_mpdu_start_seq_no = ath11k_hw_ipq8074_rx_desc_get_mpdu_start_seq_no,
 	.rx_desc_get_msdu_len = ath11k_hw_ipq8074_rx_desc_get_msdu_len,
 	.rx_desc_get_msdu_sgi = ath11k_hw_ipq8074_rx_desc_get_msdu_sgi,
@@ -1037,6 +1058,7 @@ const struct ath11k_hw_ops qcn9074_ops = {
 	.rx_desc_get_ldpc_support = ath11k_hw_qcn9074_rx_desc_get_ldpc_support,
 	.rx_desc_get_mpdu_seq_ctl_vld = ath11k_hw_qcn9074_rx_desc_get_mpdu_seq_ctl_vld,
 	.rx_desc_get_mpdu_fc_valid = ath11k_hw_qcn9074_rx_desc_get_mpdu_fc_valid,
+	.rx_desc_get_mpdu_qos_ctrl_valid = ath11k_hw_qcn9074_rx_desc_get_mpdu_qos_ctrl_valid,
 	.rx_desc_get_mpdu_start_seq_no = ath11k_hw_qcn9074_rx_desc_get_mpdu_start_seq_no,
 	.rx_desc_get_msdu_len = ath11k_hw_qcn9074_rx_desc_get_msdu_len,
 	.rx_desc_get_msdu_sgi = ath11k_hw_qcn9074_rx_desc_get_msdu_sgi,
@@ -1077,6 +1099,7 @@ const struct ath11k_hw_ops wcn6855_ops = {
 	.rx_desc_get_ldpc_support = ath11k_hw_wcn6855_rx_desc_get_ldpc_support,
 	.rx_desc_get_mpdu_seq_ctl_vld = ath11k_hw_wcn6855_rx_desc_get_mpdu_seq_ctl_vld,
 	.rx_desc_get_mpdu_fc_valid = ath11k_hw_wcn6855_rx_desc_get_mpdu_fc_valid,
+	.rx_desc_get_mpdu_qos_ctrl_valid = ath11k_hw_wcn6855_rx_desc_get_mpdu_qos_ctrl_valid,
 	.rx_desc_get_mpdu_start_seq_no = ath11k_hw_wcn6855_rx_desc_get_mpdu_start_seq_no,
 	.rx_desc_get_msdu_len = ath11k_hw_wcn6855_rx_desc_get_msdu_len,
 	.rx_desc_get_msdu_sgi = ath11k_hw_wcn6855_rx_desc_get_msdu_sgi,
@@ -1117,6 +1140,7 @@ const struct ath11k_hw_ops wcn6750_ops = {
 	.rx_desc_get_ldpc_support = ath11k_hw_qcn9074_rx_desc_get_ldpc_support,
 	.rx_desc_get_mpdu_seq_ctl_vld = ath11k_hw_qcn9074_rx_desc_get_mpdu_seq_ctl_vld,
 	.rx_desc_get_mpdu_fc_valid = ath11k_hw_qcn9074_rx_desc_get_mpdu_fc_valid,
+	.rx_desc_get_mpdu_qos_ctrl_valid = ath11k_hw_qcn9074_rx_desc_get_mpdu_qos_ctrl_valid,
 	.rx_desc_get_mpdu_start_seq_no = ath11k_hw_qcn9074_rx_desc_get_mpdu_start_seq_no,
 	.rx_desc_get_msdu_len = ath11k_hw_qcn9074_rx_desc_get_msdu_len,
 	.rx_desc_get_msdu_sgi = ath11k_hw_qcn9074_rx_desc_get_msdu_sgi,
@@ -1158,6 +1182,7 @@ const struct ath11k_hw_ops ipq5018_ops = {
 	.rx_desc_get_ldpc_support = ath11k_hw_qcn9074_rx_desc_get_ldpc_support,
 	.rx_desc_get_mpdu_seq_ctl_vld = ath11k_hw_qcn9074_rx_desc_get_mpdu_seq_ctl_vld,
 	.rx_desc_get_mpdu_fc_valid = ath11k_hw_qcn9074_rx_desc_get_mpdu_fc_valid,
+	.rx_desc_get_mpdu_qos_ctrl_valid = ath11k_hw_qcn9074_rx_desc_get_mpdu_qos_ctrl_valid,
 	.rx_desc_get_mpdu_start_seq_no = ath11k_hw_qcn9074_rx_desc_get_mpdu_start_seq_no,
 	.rx_desc_get_msdu_len = ath11k_hw_qcn9074_rx_desc_get_msdu_len,
 	.rx_desc_get_msdu_sgi = ath11k_hw_qcn9074_rx_desc_get_msdu_sgi,
diff --git a/drivers/net/wireless/ath/ath11k/hw.h b/drivers/net/wireless/ath/ath11k/hw.h
index 4996536fbd14f..3bd99d347fba5 100644
--- a/drivers/net/wireless/ath/ath11k/hw.h
+++ b/drivers/net/wireless/ath/ath11k/hw.h
@@ -252,6 +252,7 @@ struct ath11k_hw_ops {
 	bool (*rx_desc_get_ldpc_support)(struct hal_rx_desc *desc);
 	bool (*rx_desc_get_mpdu_seq_ctl_vld)(struct hal_rx_desc *desc);
 	bool (*rx_desc_get_mpdu_fc_valid)(struct hal_rx_desc *desc);
+	bool (*rx_desc_get_mpdu_qos_ctrl_valid)(struct hal_rx_desc *desc);
 	u16 (*rx_desc_get_mpdu_start_seq_no)(struct hal_rx_desc *desc);
 	u16 (*rx_desc_get_msdu_len)(struct hal_rx_desc *desc);
 	u8 (*rx_desc_get_msdu_sgi)(struct hal_rx_desc *desc);
-- 
2.53.0

