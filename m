Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795912248;
	b=vM5YX8lfnJ7bjBXzc/cOGLWg3u25I1JFP2pue56tbo7Zdz1mlLsJ4LVGd/IkK49klUQ1
	 80pL+WVRTacC8x8hlIKLVlawWFY6kLSC7ELmCa6oxSSr4FLICUD2ViwVaY8pZGhO2JhjZ
	 7SOSnEvneGXINLohHBRTG3Hx9/leRPZf0nlTWJyGfDHy/7YTHtZpiBM+V2GKSs+6sdwdy
	 AtUzwdiNVbIco5QlsKENlKVa925SwDmbWFXE+Vghz5zwO2Rg7VReRQvA4eqNGWjgRr0DP
	 of4v2S4zeLYtQ7BjVPFlW39ugUE4Kr0vEp/iq7DpMrXTA+bsiQQ3wSGA5qXlUy77l/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795912248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TQkbM1KeVKhni4/PdT9tFsqFf4P5uyelvkKwTq3pz9g=;
	b=R13bY6Nc+wnfVrckl1uqCkY78NjB3NI+kqNCoy3rQmhtCazKjhIA25b5hyqjYCokDqQ1
	 QwK1TR8eWJG1Abst7wLjpGKeOqUiMSk8BS90UJksEejOsSrKtprr5OpGKAsmEh2dNmbKo
	 MGWflzH8IX5Fl+56DowQB6ARn+UiTzEX2YlrILWbKVS0yORHUUwqot7HxsRjtCAS/bEDd
	 Ihsp8l9KpCQRWGzNtUJ1Y6YjduPjNc7BfIwBlIgrHZqVa1TAjCdhLlRcH4j2GtphWxDzo
	 jdFjPMvqUWA07S6OcJOw6gOcQkeivG4lEi9IBu3quijjOj+0BAI6Hie/egrxVnQhHKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=v1g6h6Ep;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3061606A331
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:30:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3061606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=v1g6h6Ep
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso12285487a12.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 16:30:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795912246; x=1796517046; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TQkbM1KeVKhni4/PdT9tFsqFf4P5uyelvkKwTq3pz9g=;
        b=v1g6h6EpEKk3fNzsnudELw2rYV5sXA+U6xrqhvUpxLLzXFHZN3jaK71FTBmQd7oOc2
         kGppK8Pemba/PesVONaedgWQmQAND4DitFWgJHxYoHHJukD1RnZEe733fW1UG4fGcW64
         1QXEcs1B8jLo7pLQ+54kinufkwhq0M/qeEWihWGWYXmK2e+T0V67krLOkUDaceYwgBFs
         eywKk3Dyd50CrtnlPxuK3oBJhMew4Iwcz9ryDKq81QXcXGm0kjOwY5JLnRi/0TNVy1uU
         M5GQS4icHkKLOM2dwAVXL3dkgbvcdhn45S9BjwBMgqCcgZW8BUgvOWPQSDvZYBUuaKHx
         S2jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795912246; x=1796517046;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TQkbM1KeVKhni4/PdT9tFsqFf4P5uyelvkKwTq3pz9g=;
        b=SGHK8tDuGq92VmLmw3Nv7/gPZWdCqsiO/i7FUARZ5rSLwqcex6SLLZz4oeuokV7ZCI
         fhi8MqFEw313SSbCHuZx2KFyUOItCFohS1uF0tTwD/zmQzGCDhS4bAcuZPKSN8a4LZ/Q
         1gRWs2PyPTO+H13777lS8cnS/kkvD94O9ITjp1rBh2D23+OnGJkLMvgb8TXs2JX+bxMq
         9V4yepD7YLbZXTx/Her6oG3k/bKM+H1KZm412FYkNSmOB2VWnpxD31aiFEU03BI3yAQG
         E8NFhxafkns5f8vbxs2IZbuE+rsonc/pqYXaGCpPRkSXOO6qFbGb2cDR8Rq4lvg7REsD
         SAHQ==
X-Forwarded-Encrypted: i=1; AL+hErHeyduoDTFA9izLeP7lURE+pfJD6zrz2umEX5Qc7DtibtspKo6sXLCsX+5GrEstvy0ijMzGV1ak/GSvEgQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8d8oA5X9N12U/W8Ltn9Z3jMMNbgAczxzy7BqSQOsgSUCRglZAU
	2KI5zs1x8J+azMmU9LUqpFQ2QeO0wdV8xui1U2MITsQaGiWQUGp2GDTM8ax7CeTkNQ==
X-Gm-Gg: AZFdTZcznSc7fblkOx3tpyMrUsfZhzhOkY3jg+dnMO1fr3yD6h/Pl5KN4NU2UONIS8J
	jAK/0Btypx3j9VGezxbbVUqIDOrPZ17pLmz1yulxhulwZMIs9wvA2/9EtRGKSfN0UDCmnNXMR40
	eaWAeRCDXiClqDescHtTNdQR/Rq6BuF6QmlGOlRbbk+xdeE3HFCyAg4xig0kjfcrtZVlyfPzpG/
	thDi9nftpRIBZ58NWcKpC7/uNu/fMiz5hK6Se5uaxDgryjkaH8nz640hnMZ2g3brjQTcwZ8FQvM
	YJhiKKRKxz3ikVl8htJ9P/qqKOUu1kWRnsFCFNVGjXHBBb54NVJCAgT9xQnmM9mNrdM/mIdpcVq
	irVtevjyN4cuvGQXqnJm8QoFvQ5VcdmzeyD0P5HQTfUPpjB1R/0RkwWt6o0O+46j90XBmXCIemL
	HH+JcOlCZxTcv04hIsMA+g/A8coaqjyhd3/RILgGv8fBdF+24u8cxQ16Gcy5MA/xwdLrRrYsP2h
	1u3GzdMbmEtxKy90D2miJFB4b6trqzbh47w0lVR7UfC5a03hzpX9wCOuY43zl7ei57dkNQh8VS+
	AD89UxATlamdCneuFJ8PZfZejNwECqyYJWFtOXoJ7vxpJWCD7XrCUNBpSrty17Gd5ufZ2uPjMfR
	qtC3rS/CZXZFDhiLaU+vIEIQaxjsfbSz3oIQ25poa7y2JQJrHGaci/JhYTqMpC8s6fbqUp1IgpJ
	Aur28muUzeegadSks4x2gNYUMzpBeHa8l4p58lvOzCqkL8R7EpzAhnz7s6lhXlytKZiqZYpaGi7
	urCRycWc9USlzXdciaEdis1E8ZsAaOwXzhoDMnRnHKXyH/5KYJvyPeMjWtFQVdqXNAK69paDOt/
	teWSh5jRE2x6tirzoG44C+LDxP4L3qmSGg==
X-Received: by 2002:a05:6402:13c8:b0:6b5:8695:f839 with SMTP id 4fb4d7f45d1cf-6ba37ed815dmr21344896a12.45.1795912246231;
        Sat, 28 Nov 2026 16:30:46 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb1ca4ff7bsm5891713a12.8.2026.11.28.16.30.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:30:45 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Jose Ignacio Tornos Martinez <jtornosm@redhat.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Felix Fietkau <nbd@nbd.name>,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	miaoqing.pan@oss.qualcomm.com,
	mr.nuke.me@gmail.com,
	rosenp@gmail.com,
	quic_vnaralas@quicinc.com,
	yaojiale02@163.com
Subject: [PATCH ath-next v2 6/9] wifi: ath11k: offer scatter-gather and TSO with Ethernet encap
Date: Sun, 29 Nov 2026 01:30:32 +0100
Message-ID: <20261129003035.214349-7-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129003035.214349-1-julius@bairaktaris.de>
References: <20261129003035.214349-1-julius@bairaktaris.de>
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

Tell mac80211 that the frames its netdevs send with Ethernet encap may
be TCP batches with fragments (NETIF_F_SG, TSO and TSO6, up to 16
segments), on a device whose TCL takes them (IPQ8074). mac80211 segments
them in software on every other path. As ath11k enables airtime queue
limits, mac80211 also segments a batch whose airtime estimate is more
than it can charge to one frame, or whose station has no known rate
yet. A batch that is dropped returns its airtime charge to its station
through ath11k_dp_tx_drop(), as the other dropped encap frames do.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: commit message: mac80211 v2 sets the encap features on every netdev
and takes them away from frames sent without encap, so the message no
longer names netdev types; it segments a batch for AQL because airtime
queue limits v7 enables AQL in ath11k, and a dropped batch returns its
charge through ath11k_dp_tx_drop().

 drivers/net/wireless/ath/ath11k/dp_tx.c |  6 ++++++
 drivers/net/wireless/ath/ath11k/dp_tx.h |  1 +
 drivers/net/wireless/ath/ath11k/mac.c   | 12 ++++++++++++
 3 files changed, 19 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 2c73c794ae1b9..9f11c41ab3898 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -15,6 +15,12 @@
 #include "peer.h"
 #include "mac.h"
 
+/* Whether the netdevs of this device offer TSO and scatter-gather */
+bool ath11k_dp_tx_tso_wanted(struct ath11k_base *ab)
+{
+	return ab->hw_params.tx_tso;
+}
+
 static enum hal_tcl_encap_type
 ath11k_dp_tx_get_encap_type(struct ath11k_vif *arvif, struct sk_buff *skb)
 {
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.h b/drivers/net/wireless/ath/ath11k/dp_tx.h
index 53b5df344ef3e..def2fc77031ac 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.h
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.h
@@ -22,6 +22,7 @@ int ath11k_dp_tx_htt_h2t_ver_req_msg(struct ath11k_base *ab);
 int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 		 struct ath11k_sta *arsta, struct sk_buff *skb, int held_ring);
 bool ath11k_dp_tx_idr_has_room(struct dp_tx_ring *tx_ring, int n);
+bool ath11k_dp_tx_tso_wanted(struct ath11k_base *ab);
 int ath11k_dp_tx_gso(struct ath11k *ar, struct ath11k_vif *arvif,
 		     struct ieee80211_sta *sta, struct sk_buff *skb,
 		     int held_ring);
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index a2fd2d1fea6f1..b6077f0e39a62 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -10731,6 +10731,18 @@ static int __ath11k_mac_register(struct ath11k *ar)
 	if (ath11k_frame_mode == ATH11K_HW_TXRX_ETHERNET) {
 		ieee80211_hw_set(ar->hw, SUPPORTS_TX_ENCAP_OFFLOAD);
 		ieee80211_hw_set(ar->hw, SUPPORTS_RX_DECAP_OFFLOAD);
+
+		/*
+		 * The TCL takes a TCP batch whole, with its payload in
+		 * fragments, when the frame goes out with Ethernet encap.
+		 */
+		if (ath11k_dp_tx_tso_wanted(ab)) {
+			ar->hw->encap_netdev_features = NETIF_F_SG |
+							NETIF_F_TSO |
+							NETIF_F_TSO6;
+			ar->hw->encap_gso_max_segs =
+				ATH11K_DP_TX_TSO_MAX_SEGS;
+		}
 	}
 
 	if (cap->nss_ratio_enabled)
-- 
2.53.0

