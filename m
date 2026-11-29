Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795912253;
	b=l499uCYXQYdmXOBL8Mi1hxS909SsYE/FDALXsCaMw+laybTIxGi3NaRY9lArqdHIGrGp
	 +FL0Utey7sWDur52VXo52kIquKCoAEp/Pz/J5ErciFOzAdKUvFhPASV+Jh8Q6F+7NK83x
	 4yl2PFmYPfazNkHc9laSm35GqPDGpqJu+Vtjt119n+u6WRiD9YVyWUEMnFjE3yEUHmwgm
	 LpCEo0AAyL0AtRaN7ASvyxUIDNzUKVbMfxFDkHCSALTcWBnwkfXE4KyTP2JII+yLm2F4/
	 xaac50kOGpnbUW4dL5rYO25viGqGABk9tFHFdACDtOTkGhrmUIp2f4XJzbDnkg/JQfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795912253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C/wLb1vx+EuYJBLYTvZGevE21Id0qZI6aBsl1mGGb5k=;
	b=xJmaDIeVyfq5B2Yi69SUJmrJosU8OmYNDs5MSnNnDPYMctjQnagKVXaRZ6D74K+5++DR
	 9Yc0Nafoi+GdAA0AdHPCD39tQ5L2QoPHqJlr04fdvCCiUXEkx37rD7F8VwZECTCGEm4np
	 8a1K7v7WVYJOxS/qbduMrSZ+TSTBSa3CPEV/0gFWssxYKvC10g/ck2Ok+68qUPIVZIRkZ
	 3DUyifBCziOYwSdu06Y6rSvgSVTAeWMlt8xSbJZaa1iDRn4l1F66ukb4Cf6ikKE8LyHLe
	 tRsfZo+VwVtaxrpY69sDRiiNwO2jaSyCOduvyvhmng3OKdOrc1yltk5SqnjfeYz/j8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=eH1V2m6c;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42C26606A32E
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42C26606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=eH1V2m6c
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6bab10842f8so11338602a12.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 16:30:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795912252; x=1796517052; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C/wLb1vx+EuYJBLYTvZGevE21Id0qZI6aBsl1mGGb5k=;
        b=eH1V2m6cbzJABNccfXvDBmA+JSFmbz+AXT2nyMsXFAxXR5qb/6oZa3/d3zeYc/7NJn
         0o7gxlIHk4a/XYOU8ByFf5iNqD9h6zOvw1hn5qd3t024Ez6vHin2diDcDDcOYpA2sLj4
         FW5J/YF6LVzh1flQuLFD8cyCCiZ3ZzOTn3YmbCGJBk/5pdr8nWwdT1rjNyjK1lesuzLh
         xodi4IvUIsTD5dlP+QSEzkmrTfo3PcVGlsLiR4puw18o9AoreMdmLxijjFc2l5y5Bhru
         extqFW231UBIt8snbXQl4m3oWmQDdfI6Zu0lZay7l6JohedqEPX4leCjpZHP9qbxpUJR
         iCxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795912252; x=1796517052;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C/wLb1vx+EuYJBLYTvZGevE21Id0qZI6aBsl1mGGb5k=;
        b=AtmAmibtcilZdlyNUJ8daWh8Q/NH638PUv53wV+0Tv/DHddQaQOtWiqIcp4c/+n6Pt
         +1o8/ny9bKTtxlMXPr4+R+YqArfjS0y6tkKwRxfK03jAnNh2Mx91h+2JvOr0fupKygwU
         sjx5RfwkT/O4Llg9cyJDt/sXXHJenhHTSSvXFGHaMbqAM+jk7P3V2z8eVrv5L4+EtFMC
         9SNXGHBZmkAhhN01YRaP2TTZNe6mzopoctN7ZkYYV8PnF4x4xEI0Mfqbz7ziHrXZ5ORC
         jgiKYzDVRl9SAdVQFeWsFfwTX5JjE8racEm85oclzn7TAdX38JRes9VP/jbl7QS8r4lm
         iR5g==
X-Forwarded-Encrypted: i=1; AL+hErHkq4aDpwnDUrP6uySLAJyS4YqsTfPonox9eQPXbVICzB5OyrJZjXt/g8CttRtpcMXN6Gwr+rAvHPrPqTU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9nRolsOOUh3Jknh6+8qKnJY0kjzcxSXH15JksQUVHCkIrW0oXw
	aFUyuOLFf2b1884acHUn5iC+pWgi1ySVRLSetDbBmUJJGoENVbwhTU3xKtNbo+y5Xg==
X-Gm-Gg: AZFdTZeqHRUS7LqjO85MblfExw7t23AxO/CF1Td2/gT9cnAXjVIgXOW++vgFf9mlAtc
	Rj7EDbqYHch4a5BfyTC2fg5kElqGi2jOCufxwZr36OyTaB2Krycy5zzS1pxP3islRmDY3zr1Lf9
	TeWm7qCio6I21xtzJ0gP8swxg03z3alrxEBvd1WRkoAeKXNDWVmUjgN8gyXxDJqnI31ayRUGZ0z
	KsijMP4k63Dg+uBl2w4j7gYDZoLYb7DFqCB8edRVV+z+Jhla7L/vpQGJDpwoO6b0gPvplyqu/m4
	78jnGOla6CJRnqTbniIPxZT3Fs5Xi158Qgvm/QMtfuyH5QYOHpk56ayRvu5gD/CdV+FY0ImnwuR
	CnnD8KFF7tUb0P3tVzansTLqji/zsP2vmGtDB8pG0YmzkbzhbOmKLv/WSsr8Dd87TlKjiiQKEHN
	5odR2sXe24aTyYah+n/yDrKtYXxEBLzO6I82iTM/0y+JW5NNTqCgU6BOe9xz6/2/xSOxd8bJOjU
	oUv3TR2O6HPa98eMiL/5WHn1dc32Y4h7hd1OZJ5L626gHn+toi4dllgXgWg6kyQD7ebKkIhpYa6
	pQtncJ5fbXvpuaOkf5RHX4TKVgUfQc0YpFrkCMoQlO/IM1Wkw5fxG+6+Xskp0HSp6MzfkzOrfdH
	Y3Av5Fqi+9HeObCqWmmz+YO9HoCs5HIoJiQUjWzugt9gpN/U8juDTPqJ+ZhAG4rAx1Q57ul5b+T
	lQCHeNcWMZ14yHEGinzIbWrptNRV0UEofsrpcqtjpERL1fItBFWP8tGC767NlKgTXPn5zjyhn6S
	cSwiSxp+UOEI7p6/aGs8xvxRs0k8OIEskG9y6onck51iuJs3+3J779d1C7hqzIO0UfbWlJC1J7u
	F5w/QB55uesM
X-Received: by 2002:aa7:c513:0:b0:6b7:f00e:5e56 with SMTP id 4fb4d7f45d1cf-6ba37c788f3mr15878175a12.1.1795912251536;
        Sat, 28 Nov 2026 16:30:51 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb1ca4ff7bsm5891713a12.8.2026.11.28.16.30.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:30:50 -0800 (PST)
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
Subject: [PATCH ath-next v2 9/9] wifi: ath11k: count the segments of a TX batch without an atomic
Date: Sun, 29 Nov 2026 01:30:35 +0100
Message-ID: <20261129003035.214349-10-julius@bairaktaris.de>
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

A batch the TCL segments from extension descriptors holds one reference of
its skb per segment, taken with refcount_add() when it is sent, and each
segment's completion drops one with skb_unref() in
ath11k_dp_tx_buf_put_id(). That is an atomic on the skb's reference count
line, which nothing else of the completion reads: in a profile of routed
downlink at 900 Mbit/s (IPQ8074, one run) the instruction after it takes
0.44 % of all samples.

Count the outstanding segments in the frame's control block instead, whose
line the completion of the segment reads anyway. The send sets the count
before the first descriptor is on the ring, with the frame held only by
the driver (its reference count is 1 there), and every release of an id of
the batch decrements it: the completion handler and the firmware release
paths under the id lock, and the teardown, which runs alone. The send's
failure path gives its ids back before any count exists, as it gave them
back before any reference was taken. The release that takes the count to
zero returns the frame, as skb_unref() did for the last reference, so the
frames of a batch complete and are freed in the same order as before.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: no change.

 drivers/net/wireless/ath/ath11k/core.h  |  5 +++++
 drivers/net/wireless/ath/ath11k/dp_tx.c | 17 +++++++++++------
 2 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index cd59f79f698d5..20fec1cff4436 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -130,6 +130,11 @@ struct ath11k_skb_cb {
 	 */
 	u8 tso_try;
 	u8 tso_bad;
+	/*
+	 * Of a batch whose segments are counted here instead of in the skb's
+	 * reference count: the segments whose completion is still to come
+	 */
+	u8 tso_left;
 } __packed;
 
 struct ath11k_skb_rxcb {
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 614ca9389299e..4fe01d1e6227b 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -245,7 +245,7 @@ struct sk_buff *ath11k_dp_tx_buf_put_id(struct ath11k_base *ab,
 		ath11k_dp_tx_tso_unmap(ab->dev, map);
 		tx_ring->ext_free[tx_ring->ext_num_free++] = id;
 
-		if (!skb_unref(skb)) {
+		if (--ATH11K_SKB_CB(skb)->tso_left) {
 			*more = true;
 			return NULL;
 		}
@@ -701,9 +701,9 @@ static void ath11k_dp_tx_ext_unpad(struct sk_buff *skb, unsigned int len,
  * its segments, and the payload in the fragments. A TCP batch has one
  * descriptor for each of its segments, which also gives the segment's IP
  * length, IP ID, TCP sequence number and flags for the TCL to write into the
- * headers; every segment holds a reference on the batch, and the completion
- * of the last one reports the batch to mac80211. A frame with fragments has
- * one descriptor, and is a batch of one segment.
+ * headers; every segment holds a share of the batch's segment count, and the
+ * completion of the last one reports the batch to mac80211. A frame with
+ * fragments has one descriptor, and is a batch of one segment.
  *
  * Returns -EAGAIN, with the frame untouched, for one the TCL cannot take
  * whole. The ids, extension descriptors and ring entries of all segments are
@@ -892,7 +892,12 @@ static int ath11k_dp_tx_ext(struct ath11k *ar, struct ath11k_vif *arvif,
 	skb_cb->ar = ar;
 	skb_cb->tso_try = 0;
 	skb_cb->tso_bad = 0;
-	refcount_add(n - 1, &skb->users);
+	/*
+	 * Each segment's completion gives back one share of the frame,
+	 * counted in the control block under the id lock every release of an
+	 * id holds.
+	 */
+	skb_cb->tso_left = n;
 
 	ti.encap_type = HAL_TCL_ENCAP_TYPE_ETHERNET;
 	ti.meta_data_flags = arvif->tcl_metadata;
@@ -961,7 +966,7 @@ static int ath11k_dp_tx_ext(struct ath11k *ar, struct ath11k_vif *arvif,
 		ath11k_dp_tx_ext_unpad(skb, hdr_len, pad);
 	spin_lock_bh(&tx_ring->tx_idr_lock);
 	for (j = n; j--;) {
-		/* no reference was taken yet: release the id only */
+		/* no segment was counted yet: release the id only */
 		tx_ring->bufs[ids[j]] = NULL;
 		tx_ring->ext_free[tx_ring->ext_num_free++] = ids[j];
 	}
-- 
2.53.0

