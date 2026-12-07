Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635454;
	b=y3i04RA7+pBNyaU1lJG1mrYt1YLtZdTm4qWhgqqWY82d00vPAzDyb+CxtsNpsU+HviEF
	 m9JPobZUorfztYmWebbx8wm6n09RyPSZQRq83A/Jc3Fy44Os6HxZHEeq4S8uYGnrjJwKU
	 tgjZiXbaQbAuCpe+7ErpYu21LEVb4Z9CirBmt9Vp1tFoZdendzPzV/7JGKqPdyv9uhnEh
	 GttUvLfpgCpGgwRUTvwxXbP7JMI5IORyCD12j2c9TAT4HYBiN0vlze8h05zmEnskiYKBK
	 hnR6jgniwKLlqv1mc82tbuj/A9aknXvEIfSpYDL4xW6xB60hcMybG/xZpKq4GWg4pIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y6e8zARVIq3EVFjiOlieRgYrKv0uw0MRD+feGf9Rk+Y=;
	b=llpQaGCq1kxQCsDJb3325IvUwhrGeJwHTL1MAmrXTBxgPjNcN/8Edehs9Pa8Bq0iQJbi
	 cKoLykK9BTX8mvJO5H36LIPQGSRRHA8rrn9+F5ktZ0RTtrN5W2O3wMejanw88c9kprnC6
	 W0/osBV26LngVGF/jqABW6JittnciJM1bJMio/h3tHtcZaMkfEI9c3ngW1dw6/nLdDn25
	 Nfqwq5SY7CgLav0nGnkl7xowFD8Yui1jtfb2DMkshYangMQP10NbWoECFH4F2BtFmjTap
	 whggwcSBwMYV1hg+ZQBXv3xg16QSIHStHt0HblFaguZJO704kUa6SnstjWLEZjFhNrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=UDEEReCj;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D49606A335
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:24:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8D49606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=UDEEReCj
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso4382449a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 01:24:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796635452; x=1797240252; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y6e8zARVIq3EVFjiOlieRgYrKv0uw0MRD+feGf9Rk+Y=;
        b=UDEEReCjzBU/quqcdxb60bEQLoSPapyPq98M3F05GbRO5u+M0hb6vo/zs/AGvuFyUy
         FXBO78TWhAQ+ruv+zSRJXgWleqRU7NloNNo5kEBcrXpnDAxcfse5Qmdhahsta0Ew5KhM
         um1h0ABal8EKhPFtcYYD1Q4hHVl/JiGBs80/rGd9Zu/ZpGoRzwMelyEitw/5L8vmWZZq
         tM0UAS5d8YcPbNnoUYZO7eTPqOyXbqq5Bd6lR/R651TVKR6qKBPNyKqS7NorJg6DKPPp
         qH2B0lmaFmT5m4p18n18WnNIDwoUJ2VUuFgi7YtYgyDlFQlBcFqBUTeYSQkzLGHloZiO
         4l0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635452; x=1797240252;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y6e8zARVIq3EVFjiOlieRgYrKv0uw0MRD+feGf9Rk+Y=;
        b=SUDXrSsr5ECv5Wk7M7ur5Fb6CSgRSgprXmoq6ZOZoX8bcEClMmVMEO/0kEv+jkuaPs
         1gq+bKmCGAVN1O2BYxZmIU9oDG4ONoqDPj2vVgUAOpZP4vUhxFyiB4SjLOFM/g8dyIXP
         ZDBaMbGPhssN5bzi30v4CTwJrH4bKgm9Qg5dOP8Ij0frK0wxUx0iIDOGxdaycfQh4IwK
         P3eu6IKZ0DnZou7QT6e4LDcvuB+jn6UJKnAQYRHdFnDr6CIr1r8VQEiMT0X6yzIqBGnJ
         yEg+zW+B3pkXl/yTyh4kyEZo9Asl8ROHwumL3ujhyunVJNa6UYJ0svd6AUmy7R4pyYun
         x1hQ==
X-Forwarded-Encrypted: i=1; AL+hErHNfoG5M4Ap8NxJ99kkaGE4v+XrhdiykYUqm/n5JEoFiN9FmgQPjHjzrD/tX5MyWtloSDKKzY/X1hnRwIc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3i7WytA8KitX5Ay4zCZtBsZpU0jzumOHRvfn+km+ZBxVM6KnO
	eUHyHU+7O+43ZXkCh/9Ajv3ITpP5a5B3H829Hj2co06Cn2u9ZeHYyrQPLGsGCZtQawLOIGXaYg4
	1Y3ybF1XG
X-Gm-Gg: AZFdTZedTPWuDuU7pc6NB+55of5G356++LtLedsTdb61W/qtkX3vtYByfclTTo6NYQn
	S4qGxUK0xKBSN4BZ3Au0PnQEGWGm0THJaHgkl+Y472ncM3nqdanCrfg21bGvnS5+vXhHQ/BSeQS
	q2E8zx9ZfQPcCjmpHU5zbTo4fq8O8ccXAEOLur0eVp853uG40rA2a3ysy2xLNHq7/tQYAkfUQ8P
	FKdhdSgS2SHFctf9wJcmTOM+E5PQ/b2hTR4pmu+lrBg6vrSR4wo2zmcTWISkf4P58Qsp3vTOP8a
	RISJE0rxxOPQK2Sw3WzPJObW/2sgt2u5RWZUE3sNckF9QEDJ+EuMPNPSRoc/xhSrhpWBkOcz2NU
	iXVuA4hpcC5i2JvKynqeJe/glq3GZHdbg16XuFKy9SPCJJAgT+r+nLoiiQw4DeM1t0A+BIJyfMy
	c5oLtlEI7X8ZRvGYSVP5xkgKXgoL2wvZT35cpkLo+KiAIkCHqMRoP1nLDODOT9D9zwYJ7EGJRnk
	7uVeZso27/rSLBP3l5VNzCY9FX/5iHHsb9/xbwFHRWIK27boUhjSlbuTRSNtqchJUmEetLbmV2f
	lm9MyVoqe3DlUw03fGP12gxuWSrKph10E+YMcV7OnvfrO2V1CjYcdGHrNHyodHbTVBj/4Btul2f
	Me+rAxIYkviRBeKsB7QtBpU8ddebWRZYN4sE0TVZA8Jt1Gw1E3RR604l/iOYuj5mQ0lpFU6BWfy
	Pg0Y29APYPqat5zRC5c3U1kcu9r4k6UL+gMC9kUIjWuqu2GgkpIwOUYwai3yCaahLb7YZrlv2xT
	bh+3hw4jWEPj9Sd1D7/NZuPtP+rIvhsyaJHFg/c9nojdPtE+/XU82yp79hRCV0+E5x068FjIRo6
	Kva70J5yISI=
X-Received: by 2002:a05:6402:2b92:b0:6bb:b89:8ee1 with SMTP id 4fb4d7f45d1cf-6bcc192d7bfmr5623316a12.41.1796635452225;
        Mon, 07 Dec 2026 01:24:12 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.220.22])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfba586sm2949125a12.15.2026.12.07.01.24.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:24:11 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Felix Fietkau <nbd@nbd.name>,
	Lachlan Hodges <lachlan.hodges@morsemicro.com>,
	Lee Jones <lee@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next v2 3/3] wifi: ath11k: merge the TCP segments of a station in a REO reap
Date: Mon,  7 Dec 2026 10:24:04 +0100
Message-ID: <20261207092404.3302929-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207092404.3302929-1-julius@bairaktaris.de>
References: <20261207092404.3302929-1-julius@bairaktaris.de>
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

Every MSDU the REO ring hands over goes to mac80211 on its own:
ieee80211_rx_napi() runs the 802.3 receive path for it (the station and
its fast_rx, the station and netdev counters, the control port check,
the internal forward lookup) and passes it to napi_gro_receive(), where
the TCP GRO of the netdev parses it again and merges it into the
aggregate it was building. For a TCP upload of one station at
850 Mbit/s that is about 70,000 frames a second through all of it. In a
profile of such an upload routed by an IPQ8074 (one run), the GRO
functions (dev_gro_receive(), tcp_gro_receive(), inet_gro_receive(),
tcp4_gro_receive() and their helpers) take 7.9 % of all samples and the
mac80211 802.3 receive path 5.2 %.

Merge the consecutive segments of one TCP stream of one station and TID
of a reap in the driver, as GRO on the netdev would merge them, and
hand the run to mac80211 as one GSO frame. A run is opened by a plain
ACK segment, and joined by the next segment of the same stream with the
same receive status, Ethernet header, IP and TCP headers but for the
ID, sequence and checksum; any other frame ends the run before it is
handled itself, so the frames of a stream keep their order and no frame
waits behind another stream's. The run ends at a segment that pushes, a
short one, the GRO size of the netdev and its segment bound, and at the
end of the reap; nothing is held across reaps.

The checks that decide how mac80211 takes a frame stay per MSDU, since
the run is built from MSDUs after ath11k_dp_rx_process_msdu() and
ath11k_dp_rx_h_mpdu(): only a frame that goes the 802.3 path to a
station on its own merges (Ethernet decap, unicast, a peer with a
station, not EAPOL, not of a 4-address station, one buffer, a checksum
the hardware verified, no FCS or MIC error), and the PN and decryption
status every segment had is the one of the run, which is the same for
all of them. Every segment has the Ethernet header of the run, so the
source address mac80211 sees is the one each segment carried. A mesh
interface has no decap offload in ath11k and is not merged. mac80211
counts a GSO frame as its segments.

The form is the one GRO on the netdev the station's frames reach would
build, so nothing after it changes: none with GRO off or an XDP program
there; a frame list when the netdev has rx-gro-list and no socket of
the host takes the stream, as tcp4_check_fraglist_gro() and
tcp6_check_fraglist_gro() decide; else a frame with fragments, whose
segments give their buffer to the head through skb_try_coalesce() and
free their skb. GRO takes a frame list it is handed whole and a TCP GSO
frame as its segment count.

The station of a run is used within the NAPI poll that looked it up,
as ath11k_dp_rx_deliver_msdu() uses the station of its frame. Frames
take the 802.3 path only with Ethernet decap, the frame_mode=2 module
parameter; with the native Wi-Fi default nothing is merged.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: rebased on the RX cost v2 and the RX fixes v4, whose 1/14 is the RX
checksum fix this patch relies on; no code change.

 drivers/net/wireless/ath/ath11k/core.h    |   3 +
 drivers/net/wireless/ath/ath11k/debugfs.c |   4 +
 drivers/net/wireless/ath/ath11k/dp_rx.c   | 444 +++++++++++++++++++++-
 3 files changed, 450 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index 6b05b2e4d9268..d1fdc0593d381 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -903,6 +903,9 @@ struct ath11k_soc_dp_stats {
 	u32 rxdma_error[HAL_REO_ENTR_RING_RXDMA_ECODE_MAX];
 	u32 reo_error[HAL_REO_DEST_RING_ERROR_CODE_MAX];
 	u32 hal_reo_error[DP_REO_DST_RING_MAX];
+	/* runs of received TCP segments merged into one frame, their segments */
+	u32 rx_merge_aggs;
+	u32 rx_merge_segs;
 	struct ath11k_soc_dp_tx_err_stats tx_err;
 	struct ath11k_dp_ring_bp_stats bp_stats;
 };
diff --git a/drivers/net/wireless/ath/ath11k/debugfs.c b/drivers/net/wireless/ath/ath11k/debugfs.c
index b936101d6fa51..870e00ec75695 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs.c
+++ b/drivers/net/wireless/ath/ath11k/debugfs.c
@@ -705,6 +705,10 @@ static ssize_t ath11k_debugfs_dump_soc_dp_stats(struct file *file,
 			 soc_stats->hal_reo_error[2],
 			 soc_stats->hal_reo_error[3]);
 
+	len += scnprintf(buf + len, size - len,
+			 "\nReceived TCP runs merged into one frame: %u, their segments: %u\n",
+			 soc_stats->rx_merge_aggs, soc_stats->rx_merge_segs);
+
 	len += scnprintf(buf + len, size - len, "\nSOC TX STATS:\n");
 	len += scnprintf(buf + len, size - len, "\nTCL Ring Full Failures:\n");
 
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index ffdd0bd43c403..8448bf9dd7efc 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -10,6 +10,8 @@
 #include <linux/kernel.h>
 #include <linux/net.h>
 #include <linux/skbuff.h>
+#include <net/inet6_hashtables.h>
+#include <net/inet_hashtables.h>
 #include <net/page_pool/helpers.h>
 #include "core.h"
 #include "debug.h"
@@ -2932,8 +2934,9 @@ static void ath11k_dp_rx_deliver_msdu(struct ath11k *ar, struct napi_struct *nap
 		   !!(status->flag & RX_FLAG_MMIC_ERROR),
 		   !!(status->flag & RX_FLAG_AMSDU_MORE));
 
+	/* a merged frame has only its first segment's bytes in its head */
 	ath11k_dbg_dump(ar->ab, ATH11K_DBG_DP_RX, NULL, "dp rx msdu: ",
-			msdu->data, msdu->len);
+			msdu->data, skb_headlen(msdu));
 
 	rx_status = IEEE80211_SKB_RXCB(msdu);
 	*rx_status = *status;
@@ -3065,6 +3068,439 @@ static int ath11k_dp_rx_process_msdu(struct ath11k *ar,
 	return ret;
 }
 
+/* The headers of a TCP segment in an Ethernet frame. */
+struct ath11k_dp_rx_tcp {
+	struct ethhdr *eth;
+	union {
+		struct iphdr *ip4;
+		struct ipv6hdr *ip6;
+	};
+	struct tcphdr *th;
+	u16 hdr_len;
+	u16 payload;
+	bool v6;
+};
+
+/*
+ * A run of consecutive segments of one TCP stream of one station, merged
+ * into the first one's skb as its fragments, or chained on its frag_list
+ * with their headers when @flist, and what the next segment has to be to
+ * join it: @status is the receive status every segment of it had, and a
+ * segment that does not join ends the run before it is handled itself.
+ */
+struct ath11k_dp_rx_merge {
+	struct sk_buff *head;
+	struct sk_buff *last;
+	struct ieee80211_rx_status status;
+	struct ath11k_dp_rx_tcp t;
+	u32 next_seq;
+	u32 max_size;
+	u16 last_id;
+	u16 mss;
+	u16 segs;
+	u16 max_segs;
+	bool fixedid;
+	bool flist;
+};
+
+/*
+ * Whether @msdu takes the 802.3 path of ath11k_dp_rx_deliver_msdu() to a
+ * station of its own, on its own: a unicast frame of the Ethernet decap type,
+ * of a peer whose station ath11k_dp_rx_h_mpdu() found, not EAPOL, not of a
+ * 4-address station, in one buffer.
+ */
+static bool ath11k_dp_rx_merge_ok(struct ath11k *ar, struct sk_buff *msdu)
+{
+	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(msdu);
+
+	if (!rxcb->sta_valid || !rxcb->sta || rxcb->is_mcbc ||
+	    rxcb->is_eapol || rxcb->is_frag || rxcb->is_continuation)
+		return false;
+
+	if (ath11k_dp_rx_h_msdu_start_decap_type(ar->ab, rxcb->rx_desc) !=
+	    DP_RX_DECAP_TYPE_ETHERNET2_DIX)
+		return false;
+
+	return !READ_ONCE(ath11k_sta_to_arsta(rxcb->sta)->use_4addr_set);
+}
+
+/*
+ * The headers of @msdu when it is a TCP data segment of an IPv4 or IPv6
+ * frame that carries nothing a merge would lose: one buffer, a checksum the
+ * hardware verified, no VLAN tag, IP options, extension headers or fragment,
+ * a length that is the frame's, a unicast destination, and the flags of a
+ * plain acknowledgment that may push.
+ */
+static bool ath11k_dp_rx_merge_parse(struct sk_buff *msdu,
+				     struct ath11k_dp_rx_tcp *t)
+{
+	unsigned int len = msdu->len, thoff, thlen;
+	u8 *d = msdu->data;
+	struct tcphdr *th;
+
+	if (skb_is_nonlinear(msdu) || msdu->ip_summed != CHECKSUM_UNNECESSARY ||
+	    len < ETH_HLEN + sizeof(struct iphdr) + sizeof(*th))
+		return false;
+
+	t->eth = (struct ethhdr *)d;
+	if (is_multicast_ether_addr(t->eth->h_dest))
+		return false;
+
+	if (t->eth->h_proto == htons(ETH_P_IP)) {
+		struct iphdr *iph = (struct iphdr *)(d + ETH_HLEN);
+
+		if (*(u8 *)iph != 0x45 || iph->protocol != IPPROTO_TCP ||
+		    (iph->frag_off & htons(IP_MF | IP_OFFSET)) ||
+		    ETH_HLEN + ntohs(iph->tot_len) != len)
+			return false;
+		t->ip4 = iph;
+		t->v6 = false;
+		thoff = ETH_HLEN + sizeof(*iph);
+	} else if (t->eth->h_proto == htons(ETH_P_IPV6)) {
+		struct ipv6hdr *ip6h = (struct ipv6hdr *)(d + ETH_HLEN);
+
+		if (len < ETH_HLEN + sizeof(*ip6h) + sizeof(*th) ||
+		    ip6h->version != 6 || ip6h->nexthdr != IPPROTO_TCP ||
+		    ETH_HLEN + sizeof(*ip6h) + ntohs(ip6h->payload_len) != len)
+			return false;
+		t->ip6 = ip6h;
+		t->v6 = true;
+		thoff = ETH_HLEN + sizeof(*ip6h);
+	} else {
+		return false;
+	}
+
+	th = (struct tcphdr *)(d + thoff);
+	thlen = th->doff * 4;
+	if (thlen < sizeof(*th) || thoff + thlen >= len)
+		return false;
+
+	if (!th->ack || th->fin || th->syn || th->rst || th->urg ||
+	    th->ece || th->cwr || th->urg_ptr)
+		return false;
+
+	t->th = th;
+	t->hdr_len = thoff + thlen;
+	t->payload = len - t->hdr_len;
+
+	return true;
+}
+
+/*
+ * Whether segment @t of @msdu, received with @status, follows the run's last
+ * one as GRO on the netdev would take it: the same station, TID and receive
+ * status, the same Ethernet header, IP header but for the ID, ports,
+ * acknowledgment, window and options, the next sequence number, an IP ID
+ * that goes up by one or stays with DF set, and room under the size GRO
+ * stops at. A frame list takes no segment that pushes, as GRO's does not.
+ */
+static bool ath11k_dp_rx_merge_fits(const struct ath11k_dp_rx_merge *g,
+				    struct sk_buff *msdu,
+				    const struct ieee80211_rx_status *status,
+				    const struct ath11k_dp_rx_tcp *t,
+				    bool *fixed)
+{
+	const struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(msdu);
+	const struct ath11k_skb_rxcb *hcb = ATH11K_SKB_RXCB(g->head);
+	const struct ath11k_dp_rx_tcp *h = &g->t;
+	unsigned int optlen;
+
+	if (g->flist && t->th->psh)
+		return false;
+
+	if (rxcb->sta != hcb->sta || rxcb->tid != hcb->tid ||
+	    memcmp(status, &g->status, sizeof(*status)))
+		return false;
+
+	if (t->v6 != h->v6 || t->hdr_len != h->hdr_len ||
+	    t->payload > g->mss || ntohl(t->th->seq) != g->next_seq ||
+	    g->head->len + t->payload >= g->max_size ||
+	    memcmp(t->eth, h->eth, ETH_HLEN) ||
+	    memcmp(&t->th->source, &h->th->source, sizeof(__be32)) ||
+	    t->th->ack_seq != h->th->ack_seq || t->th->window != h->th->window)
+		return false;
+
+	optlen = t->hdr_len - ((u8 *)t->th - (u8 *)t->eth) - sizeof(*t->th);
+	if (memcmp(t->th + 1, h->th + 1, optlen))
+		return false;
+
+	if (t->v6)
+		return *(__be32 *)t->ip6 == *(__be32 *)h->ip6 &&
+		       t->ip6->hop_limit == h->ip6->hop_limit &&
+		       !memcmp(&t->ip6->saddr, &h->ip6->saddr,
+			       2 * sizeof(t->ip6->saddr));
+
+	if (t->ip4->tos != h->ip4->tos || t->ip4->ttl != h->ip4->ttl ||
+	    t->ip4->frag_off != h->ip4->frag_off ||
+	    memcmp(&t->ip4->saddr, &h->ip4->saddr, 2 * sizeof(__be32)))
+		return false;
+
+	if (g->segs > 1)
+		*fixed = g->fixedid;
+	else
+		*fixed = ntohs(t->ip4->id) == g->last_id;
+	if (*fixed)
+		return !!(t->ip4->frag_off & htons(IP_DF));
+
+	return ntohs(t->ip4->id) == (u16)(g->last_id + 1);
+}
+
+/*
+ * Gives the run what the TCP GRO of the stack gives its own aggregate: the
+ * length of the IP packet, and the size and number of its segments; for
+ * one with fragments the pseudo-header sum its checksum is finished from by
+ * whoever segments it, while a frame list keeps the checksum of each segment,
+ * which the hardware verified.
+ */
+static void ath11k_dp_rx_merge_complete(struct ath11k_dp_rx_merge *g)
+{
+	struct sk_buff *skb = g->head;
+	struct ath11k_dp_rx_tcp *t = &g->t;
+	struct skb_shared_info *shinfo = skb_shinfo(skb);
+	unsigned int thoff = (u8 *)t->th - skb->data;
+	unsigned int l4len = skb->len - thoff;
+
+	if (t->v6) {
+		t->ip6->payload_len = htons(skb->len - ETH_HLEN -
+					    sizeof(*t->ip6));
+		shinfo->gso_type = SKB_GSO_TCPV6;
+	} else {
+		__be16 len = htons(skb->len - ETH_HLEN);
+
+		csum_replace2(&t->ip4->check, t->ip4->tot_len, len);
+		t->ip4->tot_len = len;
+		shinfo->gso_type = SKB_GSO_TCPV4;
+	}
+
+	skb_set_network_header(skb, ETH_HLEN);
+	skb_set_transport_header(skb, thoff);
+	shinfo->gso_size = g->mss;
+	shinfo->gso_segs = g->segs;
+
+	if (g->flist) {
+		shinfo->gso_type |= SKB_GSO_FRAGLIST;
+		skb->ip_summed = CHECKSUM_UNNECESSARY;
+		skb->csum_level = 0;
+		return;
+	}
+
+	if (t->v6) {
+		t->th->check = ~csum_ipv6_magic(&t->ip6->saddr, &t->ip6->daddr,
+						l4len, IPPROTO_TCP, 0);
+	} else {
+		t->th->check = ~csum_tcpudp_magic(t->ip4->saddr, t->ip4->daddr,
+						  l4len, IPPROTO_TCP, 0);
+		if (g->fixedid)
+			shinfo->gso_type |= SKB_GSO_TCP_FIXEDID;
+	}
+	skb->csum_start = (u8 *)t->th - skb->head;
+	skb->csum_offset = offsetof(struct tcphdr, check);
+	skb->ip_summed = CHECKSUM_PARTIAL;
+}
+
+/*
+ * Hands the run to mac80211 as one frame with the receive status of its
+ * segments; one of several segments as a GSO frame, which mac80211 counts
+ * as those segments.
+ */
+static void ath11k_dp_rx_merge_flush(struct ath11k *ar,
+				     struct napi_struct *napi,
+				     struct ath11k_dp_rx_merge *g)
+{
+	struct sk_buff *skb = g->head;
+
+	if (!skb)
+		return;
+
+	/* complete before the run is let go: it reads g->head */
+	if (g->segs > 1) {
+		ath11k_dp_rx_merge_complete(g);
+		ar->ab->soc_stats.rx_merge_aggs++;
+		ar->ab->soc_stats.rx_merge_segs += g->segs;
+	}
+	g->head = NULL;
+
+	ath11k_dp_rx_deliver_msdu(ar, napi, skb, &g->status);
+}
+
+/*
+ * Appends segment @t of @msdu to the run: its payload as a fragment of the
+ * head, which takes the buffer it was received in and frees the segment's
+ * skb, or the segment whole to the frame list. A segment that cannot be taken
+ * is left as it was.
+ */
+static bool ath11k_dp_rx_merge_join(struct ath11k *ar,
+				    struct napi_struct *napi,
+				    struct ath11k_dp_rx_merge *g,
+				    struct sk_buff *msdu,
+				    const struct ath11k_dp_rx_tcp *t, bool fixed)
+{
+	u16 payload = t->payload, id = t->v6 ? 0 : ntohs(t->ip4->id);
+	u16 hdr_len = t->hdr_len;
+	bool push = t->th->psh, fragstolen;
+	int delta;
+
+	if (g->flist) {
+		/*
+		 * Chained as skb_gro_receive_list() chains a segment: its
+		 * headers stay in front of its payload, where the network
+		 * header names them for whoever cuts the list.
+		 */
+		skb_set_network_header(msdu, ETH_HLEN);
+		skb_set_transport_header(msdu, (u8 *)t->th - msdu->data);
+		__skb_pull(msdu, hdr_len);
+		if (g->last == g->head)
+			skb_shinfo(g->head)->frag_list = msdu;
+		else
+			g->last->next = msdu;
+		msdu->next = NULL;
+		g->last = msdu;
+		g->head->data_len += msdu->len;
+		g->head->len += msdu->len;
+		g->head->truesize += msdu->truesize;
+	} else {
+		__skb_pull(msdu, hdr_len);
+		if (!skb_try_coalesce(g->head, msdu, &fragstolen, &delta)) {
+			__skb_push(msdu, hdr_len);
+			return false;
+		}
+		kfree_skb_partial(msdu, fragstolen);
+	}
+
+	if (g->segs == 1)
+		g->fixedid = fixed;
+	g->segs++;
+	g->next_seq += payload;
+	g->last_id = id;
+	if (push)
+		g->t.th->psh = 1;
+
+	/*
+	 * A segment that ends a write ends the run, as does a short one, and
+	 * the bound on its size.
+	 */
+	if (push || payload < g->mss || g->segs >= g->max_segs)
+		ath11k_dp_rx_merge_flush(ar, napi, g);
+
+	return true;
+}
+
+/*
+ * Starts a run with @msdu, unless GRO on the netdev its frames reach is off
+ * or has an XDP program there, which see every frame alone. The run takes the
+ * form GRO on the netdev would give it: with frame lists on a frame list,
+ * unless a socket of the host takes the stream, as tcp4_check_fraglist_gro()
+ * and tcp6_check_fraglist_gro() decide, else a frame with fragments; either up
+ * to the netdev's GRO size.
+ */
+static bool ath11k_dp_rx_merge_open(struct ath11k_dp_rx_merge *g,
+				    struct sk_buff *msdu,
+				    const struct ieee80211_rx_status *status,
+				    const struct ath11k_dp_rx_tcp *t)
+{
+	struct ieee80211_sta *sta = ATH11K_SKB_RXCB(msdu)->sta;
+	struct net_device *dev;
+	struct sock *sk = NULL;
+	int iif, sdif = 0;
+	bool flist;
+
+	rcu_read_lock();
+	dev = ieee80211_sta_rx_netdev(sta);
+	if (!dev || netif_elide_gro(dev)) {
+		rcu_read_unlock();
+		return false;
+	}
+
+	g->max_size = min_t(u32, t->v6 ? READ_ONCE(dev->gro_max_size) :
+				  READ_ONCE(dev->gro_ipv4_max_size),
+			    GRO_LEGACY_MAX_SIZE);
+	flist = dev->features & NETIF_F_GRO_FRAGLIST;
+	if (flist) {
+		iif = dev->ifindex;
+#if IS_ENABLED(CONFIG_NET_L3_MASTER_DEV)
+		if (netif_is_l3_slave(dev)) {
+			struct net_device *master;
+
+			master = netdev_master_upper_dev_get_rcu(dev);
+			sdif = iif;
+			iif = master ? master->ifindex : 0;
+		}
+#endif
+		if (!t->v6)
+			sk = __inet_lookup_established(dev_net_rcu(dev),
+						       t->ip4->saddr,
+						       t->th->source,
+						       t->ip4->daddr,
+						       ntohs(t->th->dest),
+						       iif, sdif);
+#if IS_ENABLED(CONFIG_IPV6)
+		else
+			sk = __inet6_lookup_established(dev_net_rcu(dev),
+							&t->ip6->saddr,
+							t->th->source,
+							&t->ip6->daddr,
+							ntohs(t->th->dest),
+							iif, sdif);
+#endif
+	}
+	rcu_read_unlock();
+
+	if (sk) {
+		sock_gen_put(sk);
+		flist = false;
+	}
+
+	g->head = msdu;
+	g->last = msdu;
+	g->flist = flist;
+	memcpy(&g->status, status, sizeof(*status));
+	g->t = *t;
+	g->mss = t->payload;
+	g->next_seq = ntohl(t->th->seq) + t->payload;
+	g->last_id = t->v6 ? 0 : ntohs(t->ip4->id);
+	g->segs = 1;
+	g->fixedid = false;
+	/*
+	 * GRO ends a frame list at 64 segments, and a frame with fragments
+	 * takes one per segment but the first.
+	 */
+	g->max_segs = flist ? 64 : MAX_SKB_FRAGS + 1;
+
+	return true;
+}
+
+/*
+ * A frame ath11k_dp_rx_process_msdu() has made ready for mac80211, with its
+ * receive status @status: merged into the run when it is the next segment of
+ * it, else the run is sent and the frame starts one, or is left to be sent
+ * alone. The frames of a stream leave in the order they came in, and a frame
+ * never waits behind another one's: a frame that does not join ends the run
+ * before it is handled.
+ *
+ * Return: true when the frame is the run's.
+ */
+static bool ath11k_dp_rx_merge_rx(struct ath11k *ar, struct napi_struct *napi,
+				  struct ath11k_dp_rx_merge *g,
+				  struct sk_buff *msdu,
+				  const struct ieee80211_rx_status *status)
+{
+	struct ath11k_dp_rx_tcp t;
+	bool fixed = false, ok;
+
+	ok = !(status->flag & (RX_FLAG_FAILED_FCS_CRC | RX_FLAG_MMIC_ERROR)) &&
+	     ath11k_dp_rx_merge_ok(ar, msdu) &&
+	     ath11k_dp_rx_merge_parse(msdu, &t);
+
+	if (g->head) {
+		if (ok && ath11k_dp_rx_merge_fits(g, msdu, status, &t, &fixed) &&
+		    ath11k_dp_rx_merge_join(ar, napi, g, msdu, &t, fixed))
+			return true;
+		ath11k_dp_rx_merge_flush(ar, napi, g);
+	}
+
+	return ok && !t.th->psh && ath11k_dp_rx_merge_open(g, msdu, status, &t);
+}
+
 static void ath11k_dp_rx_process_received_packets(struct ath11k_base *ab,
 						  struct napi_struct *napi,
 						  struct sk_buff_head *msdu_list,
@@ -3073,6 +3509,7 @@ static void ath11k_dp_rx_process_received_packets(struct ath11k_base *ab,
 	struct sk_buff *msdu;
 	struct ath11k *ar;
 	struct ieee80211_rx_status rx_status = {};
+	struct ath11k_dp_rx_merge merge = {};
 	int ret;
 
 	if (skb_queue_empty(msdu_list))
@@ -3098,8 +3535,13 @@ static void ath11k_dp_rx_process_received_packets(struct ath11k_base *ab,
 			continue;
 		}
 
+		if (ath11k_dp_rx_merge_rx(ar, napi, &merge, msdu, &rx_status))
+			continue;
+
 		ath11k_dp_rx_deliver_msdu(ar, napi, msdu, &rx_status);
 	}
+
+	ath11k_dp_rx_merge_flush(ar, napi, &merge);
 }
 
 /*
-- 
2.53.0

