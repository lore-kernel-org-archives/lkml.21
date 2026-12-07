Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635450;
	b=KVhgQKfN3GwqAORh4/X8Za+GuA2qB4ePe989NjRr0Zq0F9HX6PrwPlGdmfq6MkTD+HUX
	 /MZKH91OjuDjW3WV4iQBsXRJ9WxhF2WU1z8Yo0GSfHF5urL7FMJdtYgbITeTQRy02yySt
	 c/BFoHd/wgXK6xHM+vC/bmdXrTSK2ca/Gv/ncfhICyqgF1T805VpTeKSusTRr8jgRJQFy
	 5rYC9nXvEVuYtSrl7B1t2j57ty3gSkeXKOMqyWqKCF5cxVwHjPGGiUvnEjuxFr+Pn19ks
	 gy6g8jYOcXoPPlQ6MXly55ZMX2fjOTlWxAEdHCSTIRKN4TFoYt7f/Wm9NG8xfvc/5XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LxhVZmQ5SqtSJJmE9xmQ4IntCyjuAQnEldtYG8xXbsU=;
	b=mWAJu9l7yFR5pIYxllWIknuZqMNWYpLPTdPExr4nLgIB60iPtbYhsriBSpb5Am0x9jl8
	 yO9jR0LMY1C4YWY7PkpkLpCl7chCBcCMbhLCBgZ7Ok3I3wUBdQZKMpD/iShTMAPjJLUx9
	 Vd1LkPa0uXOr1KYMMzuBEBjBwjF8sxR3ODQBMkv/rliJekxGWyxZJNifWcT2w2lFNkRuw
	 OjmKS54INQmhWJFTWxvQevpAIpXZZPIOc8PF7AnKpfhdDc13+p3ne2QglOo3j8g0S/L5R
	 utu75a8xvfOO8twrVI7FUJpObfP5p2or8zfjHOxkOyT7ApX8DagGQYOJT9np6MHT10w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="EC/Oq+3c";
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCEF6606A338
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCEF6606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=EC/Oq+3c
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so3330971a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 01:24:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796635448; x=1797240248; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LxhVZmQ5SqtSJJmE9xmQ4IntCyjuAQnEldtYG8xXbsU=;
        b=EC/Oq+3cicaZCo/+ZiydP6Dp8BUPVG5Ah2Ih9Tugb39ZYVyrmHsg5vfnmTXIv/Azsg
         p2DuB8B/GtnKNZKJDSxQGdz/px6w1Az7WRtM+TVz+obLawtFywqHB9C7ZXTcxG1yi/EM
         8OKOe94mFFRc/0pft/St1qqfr8XaPuTrQis1TxYEgYqz8kWsEzqNQy+jWLDaginIzRa+
         L+frXO2WaP0v2EUfGXs/KkjHJDfHUdlxj7EsDge3hLyjilJC33/+NsihIVrxVPLJwLhX
         X0VuVx4wwTCkwu6D3oYLrYU2sVGawxt3x2yrBhZKoHpLMh9QLxKk8QW/eEVVjDAXnswK
         dAuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635448; x=1797240248;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LxhVZmQ5SqtSJJmE9xmQ4IntCyjuAQnEldtYG8xXbsU=;
        b=JSeBJn/4UWddcu9fgAIbdgNxGBhj49LfGhU2jsvNntMPRKm42VMyvgA4iWAr2F7Q0E
         kkOE+FN1WsLfJCho52+PPpxEov/vRB+67yOZTXP4Hvv2QYin1sFSEDb/bqyovjFoafZa
         kHDD9QEzZPyAY2srfWhYtY7IWO4HTlbBI5d0PI2LpXOHShvZNW1k4BbaZRZvYkUlnUSS
         uErSjgXbKNCYzInxh3lii+2aZbRaqImGajCqk9+ziT8BAIA+YmOYdGmeX5xM/MINO8gj
         dpe5hRSO71ptN996r5qSxtjvKeoU1MefmziSaAfs3H5ZGQEjCGRRi1CdLUwI8kBrdE4g
         dTzA==
X-Forwarded-Encrypted: i=1; AL+hErHxHFXHPn5IJd54sYgDDwnsyaIk8hlKGG6QT98wd5EyHUsGtsjpn0/ByWeNopejc2CW2M+lRaPfjn+qJww=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+inW0Gdek0hNZl6XrsC/RzzKQJdYQof2HhHT6Rc8CH0iNgU6W
	jFmG/2esZQavvVqfnTbUoZiAv+6lH1yN7mVumOkF43A6A/9M20JYd2au0EnGM5wvGA==
X-Gm-Gg: AZFdTZcUZXK0E/EDR1fOJ085lQ/CZwO7Ws4J7RphWQsMrk9NZhOFLiI75UH9suoXtqY
	fAI/i+WnYcFfIV0s4pLBhPjhFIFCV9dID+NsX3eVxQ28IVrM8Kf3dwbVj0q68dSyjUWNaBPO/nf
	O4M2Av+LQy+I0ACah3RwJ4GL20iGQug2RyEtQ+uhW6pvmVExHKyVLRYfOQo0YIwQkYL3+DtgBZ3
	Ij7ylOWivzK0naMpU7ST0DJolYowYKJvcpE8LXdtnlq4I9w5U35CgBmZBsdvSl4WGeGZoxuJqLB
	gqnTht3bH+PeXByj8w690p0Upsgo56vjjppjKnxPJ2gIweTYjsaCmu+d3IwO7mGiipXt+grpQuc
	8jiEjJNsnaXPrhAlOsoD2FCg3vmXM6h3BmS0MzFIJgP6P5I6IW4f82VQ22U5gBaT0BBgGqLnZBg
	OYvan+TJQz9tPmL5Me3Zr2cloBGEOoNmV1wYoU9nyPFhwkLD0Oa9jgmKUgnhIl5/ISEPaUqlWuZ
	L08u0skqzrXS1to6uVFVjxkMMYP+/BuT4SuSo18l6KkdM996CTSbcjJwnnArKaj/Mga9+Pq1lgW
	OUaEobEgUlAaCjcdbeFnbo0BPFuAwdMf4vZiTvTSbTd4CwTQwxDUY4LL906GWaln6w+Dd1XTl/r
	QocTsit+IRoD7VLPpzXjWCMjpH4ZJ2QAdl0gy1WZk7L65OGWeCUL0hJSupE7fTembCjZoNLQ8VJ
	1bDIkIj2fuD/wRb1moV/VobQmJ/A0Z7T8/Rz7Yd6FWth6yyNswir8JLbERZ+DYv35Gdq1VRTeE9
	VtuJR4kaSj8+pzwK2xikvdS9Kr3hbVpBdCnoyu4E5Wttk1IbHFHga4258wF9fT3uATdcWnmWNov
	kMrrH0VLyLU=
X-Received: by 2002:a05:6402:370e:b0:6b6:eefc:ae7a with SMTP id 4fb4d7f45d1cf-6bcc04e6078mr4674721a12.4.1796635448149;
        Mon, 07 Dec 2026 01:24:08 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.220.22])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfba586sm2949125a12.15.2026.12.07.01.24.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:24:07 -0800 (PST)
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
Subject: [PATCH ath-next v2 1/3] wifi: mac80211: count the segments of a received GSO frame
Date: Mon,  7 Dec 2026 10:24:02 +0100
Message-ID: <20261207092404.3302929-2-julius@bairaktaris.de>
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

A driver with rx decap offload may merge consecutive in-order TCP frames
of one station into a GSO frame before it hands it over, as GRO would
on the netdev. ieee80211_rx_8023() counts every frame it takes as one:
one packet, fragment and MSDU of the station, one packet of the netdev,
and the bytes of the merged frame, which carries the headers of its
first segment only. The counters then report fewer frames and bytes
than the station sent.

Count a TCP GSO frame as its gso_segs frames, and its bytes as those of
the frames it was merged from: its length plus the headers, up to the
end of the TCP header, of every segment after the first. Any other
frame counts as before.

A merged frame to another station of the same interface takes the
internal forward of ieee80211_rx_8023(), which sets ETH_P_802_3 as the
protocol and the network header on the MAC header. The segmentation of
the frame on the way out then fails: skb_mac_gso_segment() finds no
handler for the protocol, and a driver that segments in hardware reads
the IP header at offset 0. Give a GSO frame the protocol of its
Ethernet header and its network header behind it; any other frame is
forwarded as before.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: no change since the RFC.

 net/mac80211/rx.c | 61 +++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 54 insertions(+), 7 deletions(-)

diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index a2356cd176914..69e7114517825 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -19,6 +19,7 @@
 #include <linux/export.h>
 #include <linux/kcov.h>
 #include <linux/bitops.h>
+#include <linux/tcp.h>
 #include <kunit/visibility.h>
 #include <net/mac80211.h>
 #include <net/ieee80211_radiotap.h>
@@ -4946,6 +4947,33 @@ void ieee80211_check_fast_rx_iface(struct ieee80211_sub_if_data *sdata)
 	__ieee80211_check_fast_rx_iface(sdata);
 }
 
+/*
+ * The frames a received 802.3 frame stands for: one, or the segments of a TCP
+ * GSO frame that the driver merged from consecutive frames of a stream, each
+ * of which carried the headers the merged one has. @extra is set to the bytes
+ * of those headers the merged frame no longer carries.
+ */
+static unsigned int ieee80211_rx_8023_segs(struct sk_buff *skb,
+					   unsigned int *extra)
+{
+	unsigned int segs, hdrlen;
+
+	*extra = 0;
+	if (!skb_is_gso(skb) || !skb_is_gso_tcp(skb) ||
+	    !skb_transport_header_was_set(skb))
+		return 1;
+
+	hdrlen = skb_transport_offset(skb) + sizeof(struct tcphdr);
+	if (skb_headlen(skb) < hdrlen)
+		return 1;
+
+	segs = max_t(unsigned int, skb_shinfo(skb)->gso_segs, 1);
+	hdrlen += tcp_hdrlen(skb) - sizeof(struct tcphdr);
+	*extra = (segs - 1) * hdrlen;
+
+	return segs;
+}
+
 static void ieee80211_rx_8023(struct ieee80211_rx_data *rx,
 			      struct ieee80211_fast_rx *fast_rx,
 			      int orig_len)
@@ -4956,6 +4984,8 @@ static void ieee80211_rx_8023(struct ieee80211_rx_data *rx,
 	struct sk_buff *skb = rx->skb;
 	void *sa = skb->data + ETH_ALEN;
 	void *da = skb->data;
+	struct pcpu_sw_netstats *tstats;
+	unsigned int segs, extra;
 
 	if (WARN_ON_ONCE(!link_sta)) {
 		dev_kfree_skb(rx->skb);
@@ -4995,12 +5025,17 @@ static void ieee80211_rx_8023(struct ieee80211_rx_data *rx,
 	stats->last_rx = jiffies;
 	stats->last_rate = sta_stats_encode_rate(status);
 
-	stats->fragments++;
-	stats->packets++;
+	segs = ieee80211_rx_8023_segs(skb, &extra);
+	stats->fragments += segs;
+	stats->packets += segs;
 
 	skb->dev = fast_rx->dev;
 
-	dev_sw_netstats_rx_add(fast_rx->dev, skb->len);
+	tstats = this_cpu_ptr(fast_rx->dev->tstats);
+	u64_stats_update_begin(&tstats->syncp);
+	u64_stats_add(&tstats->rx_packets, segs);
+	u64_stats_add(&tstats->rx_bytes, skb->len + extra);
+	u64_stats_update_end(&tstats->syncp);
 
 	/* The seqno index has the same property as needed
 	 * for the rx_msdu field, i.e. it is IEEE80211_NUM_TIDS
@@ -5008,8 +5043,8 @@ static void ieee80211_rx_8023(struct ieee80211_rx_data *rx,
 	 * frame, so count MSDUs.
 	 */
 	u64_stats_update_begin(&stats->syncp);
-	u64_stats_inc(&stats->msdu[rx->seqno_idx]);
-	u64_stats_add(&stats->bytes, orig_len);
+	u64_stats_add(&stats->msdu[rx->seqno_idx], segs);
+	u64_stats_add(&stats->bytes, orig_len + extra);
 	u64_stats_update_end(&stats->syncp);
 
 	if (fast_rx->internal_forward) {
@@ -5029,9 +5064,21 @@ static void ieee80211_rx_8023(struct ieee80211_rx_data *rx,
 			 * reclassifying the frame (see cfg80211_classify8021d).
 			 */
 			xmit_skb->priority += 256;
-			xmit_skb->protocol = htons(ETH_P_802_3);
-			skb_reset_network_header(xmit_skb);
 			skb_reset_mac_header(xmit_skb);
+			/*
+			 * A GSO frame is cut into its segments on the way
+			 * out, which needs the protocol and network header
+			 * it was merged with: with ETH_P_802_3 and the
+			 * network header on the MAC header, the segmentation
+			 * finds no IP header.
+			 */
+			if (skb_is_gso(xmit_skb)) {
+				xmit_skb->protocol = eth_hdr(xmit_skb)->h_proto;
+				skb_set_network_header(xmit_skb, ETH_HLEN);
+			} else {
+				xmit_skb->protocol = htons(ETH_P_802_3);
+				skb_reset_network_header(xmit_skb);
+			}
 			dev_queue_xmit(xmit_skb);
 		}
 
-- 
2.53.0

