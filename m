Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628484;
	b=ClZQI5e9H5pMwWeehJIQTsRnWhn+MMnB121AkomiizMKROFyGUDrf6qYfrZ8eBioI/Mx
	 PE2Lwc/KJ3/nNSzFhu75RD/jP0lid+3M7O4OhRgwtjZd6YuKwG9Auonhs3LIlRTrfTlND
	 UMbJXg3Ss9vvHNqENcAcvNy3egFQ8psc9cN/jMnP9lUl4trMWa+PiB+YU+ASvbIR1lSsv
	 /9b45jz/fiFjc3xcH9RPLiG2/4VyeD7rQDo//7ApG9/YlhJuhmphf52wH64SJKlTjtA2W
	 35ptHf8IcTUD7/CoMnXcWzN/8l+OVlXKHOJBpoK4puS6AH39aVKnTPXFc+J2COSYBuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uuAiZTY2D5rnBUiXUb5GCFUKvJ51ocC9+4OUY5fQUD4=;
	b=wgqWufdsowwAefy9efFBKuHYUAw6jyuw8SsHvKe16ct0UGD3VI1a/RVYhQBBPDdHm+c2
	 PlSw8RVm6cS3UtcXJiF6NA6TKa6mF7r4uptX15bZ4VFi5oLQ1uHydfiA+qBhQY1gyzYRW
	 vE+VjkqdRBhjHymY6qzu5XGEPrDWrc/B+Razcnl/sMfFrwRNmTkuDzp+gxydcv1c4z0et
	 NF24f4iPP7qdLkYZlLWSFzR0yCMeQlquR/nh4ysjvgK3kaUFIDd9mlGqoz5lVKbLJr6FM
	 IcMp1wBbQgEoWpzU0YTvukG5+RTI1emaAODd9E9x0tl+w6W6Ay9XQ5HwxoMxPF02IFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=W0ZocyoO;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6442A606A6A1
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 07:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6442A606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=W0ZocyoO
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c52640e8b95so377979466b.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 23:28:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796628481; x=1797233281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uuAiZTY2D5rnBUiXUb5GCFUKvJ51ocC9+4OUY5fQUD4=;
        b=W0ZocyoOXcTgXw7b6xmjuvRQb2rxWvzKuDSUuUF4BiZ86sD42k7jD8wAlLchvHgwEy
         44rmzAmEGJYg2EUQ1OK125z1KfHYLa64eXv8SUVjfSsSsbzfEuzqolndVHegUY9suEO2
         aUpwG0vQa7qyDwV/y5+VHXNaq3ryOUYFyx4+qxPutjaQ1HSrks5fbym7TZ7NDoSH8azt
         fvdAEcvbPxkqIjnDBzNR4oIaPx25J3DbrycKwxcalT4csk+uAos8QFAQmwQG4S65bz7L
         NHtZ5xoDTh+ZW4jxZTvvkX2YnB/lw7LlUmcR/X0WgTVDgnqd7/N2GxpsOmMX7wksnet9
         bt/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628481; x=1797233281;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uuAiZTY2D5rnBUiXUb5GCFUKvJ51ocC9+4OUY5fQUD4=;
        b=o9PuL/cSeRbaaPw2sCw/ALsomSUS44aHuxHAFCCsfWFDSflXhtphMrnu/gvKszE7Nd
         tgMKVKMxGgNeB5zZ61yVhKK/Os3VpKdjItVRA4RcJK409irz2Go6Y66y6rdNezdaxXQ8
         tQABxVNf2Q6rK8c8KpWKdhB1GaqwSigbY67tVsEFeiOFtrnhXQeMMgXd4M2Jq8aNTMYz
         QLkAkSHgKzEOFFbHSOMt6Rpcaj7g5nBb9j6ZGPivF2nW6agyulgUTXEkjx2YwKmKM8dT
         cKJgAgedYtxLVli7D5rSPOkiNgCixWk/QTJMEhWVfHZnJWRGblXSWD4zsJvJuZ20JXxj
         I3qA==
X-Forwarded-Encrypted: i=1; AL+hErE5sjAHDX2Ggbyz05VmikcVcaIZuxa3lNHrZyXDNPUZWcsclB5DnY1HD4Elf1PvRkbmXmmLSqlp2e2Vobs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKdylKMqjbJFJoOSJrN74xYe3DDm0zCjucHWvmiC1lvaJkVYf5
	avAa7XkdPL1CCzv5pfUiNs+wZaHDV6XT0oxJuTw87W1P/MpRUHmpagAqayg/1EO1nw==
X-Gm-Gg: AZFdTZc7ChwhruPjp99Fe6IF6r6nsDmyjwl2SmNCPssXaS7qz6RzMmPOrreMP26Om6+
	elZVRf8bWZuWk+FFb5WFYwaPQNlPksH4OY3tAB25CE2F6YQOu8+J2uES2EJWsXRzSDZrx/m7Qgx
	Ov8bYp8WiYuECgDx5Gu7SOKbBBlTNhTksj0dbK3jxmxwVZK97mSsNo6S2UUupG7Ra/xGTjjtwjl
	xO6MxQrV+RsCLkxQ2v5j7/Lwa6mQzsEh8giz8Nd/3r8+aQ/T3caJ/Ro+ZAaVxAszX9B89l2rTe7
	s36H3gn1zvX8HUWz1BKwnIoMdJ13cjczc1TDnwQZnwTBx3Qp87ay41t+7G459scFcmPus7iWDsL
	j+LhXgGE0vw7yuwcrypbZ7T6IctK0OXVuxUfqT2P/pXd8SymoFbQCL2bS6Y/BygWNfAzpGgehse
	afbpjNYgJQgyfhOZBGrOR/dZovJrMUuSvkPuh1RhIbTqbzP1z9kHCU9dhqQlDqtlIVlCqbWYN7a
	7g7GrUJslk/ef6ByEALAbS0Q/mD5zcBSo96dElz/2w7ksd5GEsE82eyIorTzCg/2IjVsyIeSyJh
	ItADcfWjkihP2B1htMvOplcG2f9t6O+/guVeSV6Vt9gnXANhl1Ii+U7f/CpvxWhgQdsPlkSBpV7
	XrKp+9l1ybPXGFITxnejGQJlEzaScrWroAzTzC26HhAh9ImGSPXweNYpN9mQvakTKx5s+In6aG6
	VNEw5SfqzyNcE96DkbGcJp/WfQyn9l1hiMFh33wr43CwZ/09rAqRPYpvbEnxD5XQOFFcxzUfQjy
	88pA8wHT1xyvhBatQ7193FiGwS2z79/oeaGI1wGYslmpXRghbqn/DSWWkikA7OM1mVo6wzv8vCh
	ieXp/T9wK219M53DaIENLfKwAiLLlNKA2Wp+CwIzSek=
X-Received: by 2002:a17:907:9483:b0:c51:5589:355f with SMTP id a640c23a62f3a-c52619f67fbmr619756566b.5.1796628480845;
        Sun, 06 Dec 2026 23:28:00 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff0c6.dip0.t-ipconnect.de. [84.175.240.198])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b92b1sm400830366b.6.2026.12.06.23.27.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:28:00 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Praneesh P <praneesh.p@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Mark Ruvald Pedersen <wabsie@gmail.com>,
	Rosen Penev <rosenp@gmail.com>
Subject: [PATCH ath-next v2 04/10] wifi: ath11k: set the skb hash of a received frame from the hardware
Date: Mon,  7 Dec 2026 08:27:45 +0100
Message-ID: <20261207072751.1536114-5-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207072751.1536114-1-julius@bairaktaris.de>
References: <20261207072751.1536114-1-julius@bairaktaris.de>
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

mac80211 picks the TXQ flow of a frame by skb_get_hash() in
fq_flow_idx(), and RPS and the queueing disciplines on the output device
do the same. ath11k never sets the hash, so every received frame that is
forwarded or steered is dissected again, though the receive engine has
already hashed its 5-tuple (flow_id_toeplitz in the MSDU start TLV, with
the seed ath11k_wmi_pdev_lro_cfg() sets at random).

Use that hash as an L4 hash for a frame whose descriptor says it is TCP
or UDP, not an IP fragment, and with the fixed IP header and the TCP/UDP
header parsed. A zero hash is not used. A boot random value is mixed into
it, so that it is not a function of the packet alone and a station
cannot choose the flow queue that a flow of another station shares.

A raw A-MSDU gets no hash: mac80211 splits it into subframes that keep
the hash of the skb, and the descriptor describes only the first of
them.

The field is at the same place in the MSDU start TLV of every chip
family; read it through a new hw_op, and the flags through the MSDU start
accessor the RX checksum fix added.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: a raw A-MSDU gets no hash, since its subframes would all carry the
hash of the first; the MSDU start flags come from the accessor of the RX
fixes v4 1/14, and the message says one new hw_op, not two.

 drivers/net/wireless/ath/ath11k/dp_rx.c | 43 +++++++++++++++++++++++++
 drivers/net/wireless/ath/ath11k/hw.c    | 22 +++++++++++++
 drivers/net/wireless/ath/ath11k/hw.h    |  1 +
 3 files changed, 66 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index cf564502f7d32..c15f1580bd8ea 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -6,7 +6,9 @@
 
 #include <linux/fips.h>
 #include <linux/ieee80211.h>
+#include <linux/jhash.h>
 #include <linux/kernel.h>
+#include <linux/net.h>
 #include <linux/skbuff.h>
 #include <net/page_pool/helpers.h>
 #include "core.h"
@@ -2117,6 +2119,46 @@ static void ath11k_dp_rx_h_csum_offload(struct ath11k *ar, struct sk_buff *msdu)
 	msdu->ip_summed = CHECKSUM_UNNECESSARY;
 }
 
+static u32 ath11k_rx_hash_seed __read_mostly;
+
+/*
+ * The receive engine hashes the 5-tuple of a TCP or UDP frame whose IP and L4
+ * headers it parsed. mac80211's queue selection and the queueing disciplines
+ * would otherwise dissect the frame again for the same hash.
+ */
+static void ath11k_dp_rx_h_hash(struct ath11k *ar, struct sk_buff *msdu)
+{
+	const struct ath11k_hw_ops *ops = ar->ab->hw_params.hw_ops;
+	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(msdu);
+	u32 info2, hash;
+
+	/*
+	 * mac80211 splits a raw A-MSDU into subframes that keep the hash of
+	 * the skb, and the descriptor describes only the first of them.
+	 */
+	if (ath11k_dp_rx_h_is_raw_amsdu(ar->ab, msdu))
+		return;
+
+	info2 = ops->rx_desc_get_msdu_start_info2(rxcb->rx_desc);
+	if (!(info2 & (RX_MSDU_START_INFO2_TCP | RX_MSDU_START_INFO2_UDP)) ||
+	    (info2 & RX_MSDU_START_INFO2_IP_FRAG) ||
+	    !(info2 & RX_MSDU_START_INFO2_IP_FIXED_HDR_VALID) ||
+	    !(info2 & RX_MSDU_START_INFO2_IP_TCP_UDP_HDR_VALID))
+		return;
+
+	hash = ops->rx_desc_get_flow_id_toeplitz(rxcb->rx_desc);
+	if (!hash)
+		return;
+
+	/*
+	 * Make the hash differ per boot, so that a station cannot aim
+	 * collisions at the queues of the others.
+	 */
+	net_get_random_once(&ath11k_rx_hash_seed, sizeof(ath11k_rx_hash_seed));
+	skb_set_hash(msdu, jhash_1word(hash, ath11k_rx_hash_seed),
+		     PKT_HASH_TYPE_L4);
+}
+
 int ath11k_dp_rx_crypto_mic_len(struct ath11k *ar, enum hal_encrypt_type enctype)
 {
 	switch (enctype) {
@@ -2588,6 +2630,7 @@ static int ath11k_dp_rx_h_mpdu(struct ath11k *ar,
 	}
 
 	ath11k_dp_rx_h_csum_offload(ar, msdu);
+	ath11k_dp_rx_h_hash(ar, msdu);
 	ret = ath11k_dp_rx_h_undecap(ar, msdu, rx_desc,
 				     enctype, rx_status, is_decrypted);
 	if (ret)
diff --git a/drivers/net/wireless/ath/ath11k/hw.c b/drivers/net/wireless/ath/ath11k/hw.c
index 096366b85849e..40a9fae52e841 100644
--- a/drivers/net/wireless/ath/ath11k/hw.c
+++ b/drivers/net/wireless/ath/ath11k/hw.c
@@ -283,6 +283,11 @@ static u8 ath11k_hw_ipq8074_rx_desc_get_mesh_ctl(struct hal_rx_desc *desc)
 			 __le32_to_cpu(desc->u.ipq8074.msdu_start.info2));
 }
 
+static u32 ath11k_hw_ipq8074_rx_desc_get_flow_id_toeplitz(struct hal_rx_desc *desc)
+{
+	return __le32_to_cpu(desc->u.ipq8074.msdu_start.flow_id_toeplitz);
+}
+
 static bool ath11k_hw_ipq8074_rx_desc_get_ldpc_support(struct hal_rx_desc *desc)
 {
 	return FIELD_GET(RX_MSDU_START_INFO2_LDPC,
@@ -465,6 +470,11 @@ static u8 ath11k_hw_qcn9074_rx_desc_get_mesh_ctl(struct hal_rx_desc *desc)
 			 __le32_to_cpu(desc->u.qcn9074.msdu_start.info2));
 }
 
+static u32 ath11k_hw_qcn9074_rx_desc_get_flow_id_toeplitz(struct hal_rx_desc *desc)
+{
+	return __le32_to_cpu(desc->u.qcn9074.msdu_start.flow_id_toeplitz);
+}
+
 static bool ath11k_hw_qcn9074_rx_desc_get_ldpc_support(struct hal_rx_desc *desc)
 {
 	return FIELD_GET(RX_MSDU_START_INFO2_LDPC,
@@ -647,6 +657,11 @@ static u8 ath11k_hw_wcn6855_rx_desc_get_mesh_ctl(struct hal_rx_desc *desc)
 			 __le32_to_cpu(desc->u.wcn6855.msdu_start.info2));
 }
 
+static u32 ath11k_hw_wcn6855_rx_desc_get_flow_id_toeplitz(struct hal_rx_desc *desc)
+{
+	return __le32_to_cpu(desc->u.wcn6855.msdu_start.flow_id_toeplitz);
+}
+
 static bool ath11k_hw_wcn6855_rx_desc_get_mpdu_seq_ctl_vld(struct hal_rx_desc *desc)
 {
 	return !!FIELD_GET(RX_MPDU_START_INFO1_MPDU_SEQ_CTRL_VALID,
@@ -930,6 +945,7 @@ const struct ath11k_hw_ops ipq8074_ops = {
 	.rx_desc_get_decap_type = ath11k_hw_ipq8074_rx_desc_get_decap_type,
 	.rx_desc_get_mesh_ctl = ath11k_hw_ipq8074_rx_desc_get_mesh_ctl,
 	.rx_desc_get_msdu_start_info2 = ath11k_hw_ipq8074_rx_desc_get_msdu_start_info2,
+	.rx_desc_get_flow_id_toeplitz = ath11k_hw_ipq8074_rx_desc_get_flow_id_toeplitz,
 	.rx_desc_get_ldpc_support = ath11k_hw_ipq8074_rx_desc_get_ldpc_support,
 	.rx_desc_get_mpdu_seq_ctl_vld = ath11k_hw_ipq8074_rx_desc_get_mpdu_seq_ctl_vld,
 	.rx_desc_get_mpdu_fc_valid = ath11k_hw_ipq8074_rx_desc_get_mpdu_fc_valid,
@@ -971,6 +987,7 @@ const struct ath11k_hw_ops ipq6018_ops = {
 	.rx_desc_get_decap_type = ath11k_hw_ipq8074_rx_desc_get_decap_type,
 	.rx_desc_get_mesh_ctl = ath11k_hw_ipq8074_rx_desc_get_mesh_ctl,
 	.rx_desc_get_msdu_start_info2 = ath11k_hw_ipq8074_rx_desc_get_msdu_start_info2,
+	.rx_desc_get_flow_id_toeplitz = ath11k_hw_ipq8074_rx_desc_get_flow_id_toeplitz,
 	.rx_desc_get_ldpc_support = ath11k_hw_ipq8074_rx_desc_get_ldpc_support,
 	.rx_desc_get_mpdu_seq_ctl_vld = ath11k_hw_ipq8074_rx_desc_get_mpdu_seq_ctl_vld,
 	.rx_desc_get_mpdu_fc_valid = ath11k_hw_ipq8074_rx_desc_get_mpdu_fc_valid,
@@ -1012,6 +1029,7 @@ const struct ath11k_hw_ops qca6390_ops = {
 	.rx_desc_get_decap_type = ath11k_hw_ipq8074_rx_desc_get_decap_type,
 	.rx_desc_get_mesh_ctl = ath11k_hw_ipq8074_rx_desc_get_mesh_ctl,
 	.rx_desc_get_msdu_start_info2 = ath11k_hw_ipq8074_rx_desc_get_msdu_start_info2,
+	.rx_desc_get_flow_id_toeplitz = ath11k_hw_ipq8074_rx_desc_get_flow_id_toeplitz,
 	.rx_desc_get_ldpc_support = ath11k_hw_ipq8074_rx_desc_get_ldpc_support,
 	.rx_desc_get_mpdu_seq_ctl_vld = ath11k_hw_ipq8074_rx_desc_get_mpdu_seq_ctl_vld,
 	.rx_desc_get_mpdu_fc_valid = ath11k_hw_ipq8074_rx_desc_get_mpdu_fc_valid,
@@ -1053,6 +1071,7 @@ const struct ath11k_hw_ops qcn9074_ops = {
 	.rx_desc_get_decap_type = ath11k_hw_qcn9074_rx_desc_get_decap_type,
 	.rx_desc_get_mesh_ctl = ath11k_hw_qcn9074_rx_desc_get_mesh_ctl,
 	.rx_desc_get_msdu_start_info2 = ath11k_hw_qcn9074_rx_desc_get_msdu_start_info2,
+	.rx_desc_get_flow_id_toeplitz = ath11k_hw_qcn9074_rx_desc_get_flow_id_toeplitz,
 	.rx_desc_get_ldpc_support = ath11k_hw_qcn9074_rx_desc_get_ldpc_support,
 	.rx_desc_get_mpdu_seq_ctl_vld = ath11k_hw_qcn9074_rx_desc_get_mpdu_seq_ctl_vld,
 	.rx_desc_get_mpdu_fc_valid = ath11k_hw_qcn9074_rx_desc_get_mpdu_fc_valid,
@@ -1094,6 +1113,7 @@ const struct ath11k_hw_ops wcn6855_ops = {
 	.rx_desc_get_decap_type = ath11k_hw_wcn6855_rx_desc_get_decap_type,
 	.rx_desc_get_mesh_ctl = ath11k_hw_wcn6855_rx_desc_get_mesh_ctl,
 	.rx_desc_get_msdu_start_info2 = ath11k_hw_wcn6855_rx_desc_get_msdu_start_info2,
+	.rx_desc_get_flow_id_toeplitz = ath11k_hw_wcn6855_rx_desc_get_flow_id_toeplitz,
 	.rx_desc_get_ldpc_support = ath11k_hw_wcn6855_rx_desc_get_ldpc_support,
 	.rx_desc_get_mpdu_seq_ctl_vld = ath11k_hw_wcn6855_rx_desc_get_mpdu_seq_ctl_vld,
 	.rx_desc_get_mpdu_fc_valid = ath11k_hw_wcn6855_rx_desc_get_mpdu_fc_valid,
@@ -1135,6 +1155,7 @@ const struct ath11k_hw_ops wcn6750_ops = {
 	.rx_desc_get_decap_type = ath11k_hw_qcn9074_rx_desc_get_decap_type,
 	.rx_desc_get_mesh_ctl = ath11k_hw_qcn9074_rx_desc_get_mesh_ctl,
 	.rx_desc_get_msdu_start_info2 = ath11k_hw_qcn9074_rx_desc_get_msdu_start_info2,
+	.rx_desc_get_flow_id_toeplitz = ath11k_hw_qcn9074_rx_desc_get_flow_id_toeplitz,
 	.rx_desc_get_ldpc_support = ath11k_hw_qcn9074_rx_desc_get_ldpc_support,
 	.rx_desc_get_mpdu_seq_ctl_vld = ath11k_hw_qcn9074_rx_desc_get_mpdu_seq_ctl_vld,
 	.rx_desc_get_mpdu_fc_valid = ath11k_hw_qcn9074_rx_desc_get_mpdu_fc_valid,
@@ -1177,6 +1198,7 @@ const struct ath11k_hw_ops ipq5018_ops = {
 	.rx_desc_get_decap_type = ath11k_hw_qcn9074_rx_desc_get_decap_type,
 	.rx_desc_get_mesh_ctl = ath11k_hw_qcn9074_rx_desc_get_mesh_ctl,
 	.rx_desc_get_msdu_start_info2 = ath11k_hw_qcn9074_rx_desc_get_msdu_start_info2,
+	.rx_desc_get_flow_id_toeplitz = ath11k_hw_qcn9074_rx_desc_get_flow_id_toeplitz,
 	.rx_desc_get_ldpc_support = ath11k_hw_qcn9074_rx_desc_get_ldpc_support,
 	.rx_desc_get_mpdu_seq_ctl_vld = ath11k_hw_qcn9074_rx_desc_get_mpdu_seq_ctl_vld,
 	.rx_desc_get_mpdu_fc_valid = ath11k_hw_qcn9074_rx_desc_get_mpdu_fc_valid,
diff --git a/drivers/net/wireless/ath/ath11k/hw.h b/drivers/net/wireless/ath/ath11k/hw.h
index 8725e119707b2..925785c9f6885 100644
--- a/drivers/net/wireless/ath/ath11k/hw.h
+++ b/drivers/net/wireless/ath/ath11k/hw.h
@@ -250,6 +250,7 @@ struct ath11k_hw_ops {
 	u8 (*rx_desc_get_decap_type)(struct hal_rx_desc *desc);
 	u8 (*rx_desc_get_mesh_ctl)(struct hal_rx_desc *desc);
 	u32 (*rx_desc_get_msdu_start_info2)(struct hal_rx_desc *desc);
+	u32 (*rx_desc_get_flow_id_toeplitz)(struct hal_rx_desc *desc);
 	bool (*rx_desc_get_ldpc_support)(struct hal_rx_desc *desc);
 	bool (*rx_desc_get_mpdu_seq_ctl_vld)(struct hal_rx_desc *desc);
 	bool (*rx_desc_get_mpdu_fc_valid)(struct hal_rx_desc *desc);
-- 
2.53.0

