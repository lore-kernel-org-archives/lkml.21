Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612553;
	b=JHzTJgFoIYtINV2CoTwPc0K591TMSlvDB/vNxzmRT2DmggSnzbhimv/JpbOfnJGuXY9d
	 qzg5kiBZ5EhcXqXxrcwIGZxwdsQp7dv94v0Wnhyz7B3mnwwtNAOYybO5AKl4jsb7CEEEo
	 mKJefAwyW/WEpPP9gCTl4Uf9cIsPARW0Q7bz4Iz7JppjpV7nKMuc7dMvx9/hFvcYHYQTN
	 XtafQ/DxxKEb1eul1jsv62Ky+oocyroY+XbnkgrgubOoYvb5aLbM1lKL3K+d8Z4eoqvIR
	 R4ncwKy9tH2lKdko7srNOJboJb4NZSlXJQrStQeqOgm4xYleglVYSuqsbyTV9wbdsuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HPeJfaOrNMp03txUMgdWGY0jG9HPRAzHMxfNHbLW/mc=;
	b=F6naRdG/LZ2WbFvhL1EfJWpEtUNiAoMq5Ns4+eNHLUDhfisu1Gyg9qGx21QJ2mfCKDPa
	 bZvsOK3tnmYmA0itSCr9eYNMiVXD+/wfnR9WaXVuxl5tqV9s1KBq2AI7sSF0HCJsGWnl4
	 uoSX7AJ4QsSiSYVqB3ltHkYXKKdPb7/wMR5VSZA+nU9b2kn4pFvMaKawVpy5fXV7pFv8x
	 tl2SsUKd2F6mjRNSFtR3xYPyKG/JhjqwPFFXiBQ1UScvuOIOFAhjnuGr5LijqljrBoUxO
	 mbv39kW+Xr6W7YdmxzY4HdahXXibtXDPFSGzww8MtQ/UH0s2Cjm+FXcB3kUfKGqW8xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ihzgRECR;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CFBC606A6A9
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:02:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CFBC606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ihzgRECR
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5272b99fabso188489266b.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 19:02:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796612552; x=1797217352; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HPeJfaOrNMp03txUMgdWGY0jG9HPRAzHMxfNHbLW/mc=;
        b=ihzgRECRXmPA5a58lv2Rmr5OOUnYiMbZVGe5sMK8U5y5DWZDk77A4o5hU5Su8YCj/d
         Of785RhccKyHdIf99KjuZE7XFruQpKEG3os9MpNLZhMnBNxB4ApNCN65Zd7Xm/OC2mIO
         1DqUBWcC+sngaP8tPGaCy50gZ8G8RGMXN/2QGKNpFGwkSxCtGoCVcs2AEEPY/dQyavuu
         J7fsmCWYB+AnmfQzRW+dkqhWdMeue3ONt11pHIfS09jssv8EooLPJ4fLNnZVRi/X5F5F
         djYMe9O/h96qp2ZojFtMRSiEOF2vPYB9Xc5lNx/F4AV4xLuV2h8ee7rb9jgvozNBrM2R
         FVtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612552; x=1797217352;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HPeJfaOrNMp03txUMgdWGY0jG9HPRAzHMxfNHbLW/mc=;
        b=Ko6YCtNrMKzL7oN6fpnZzR6hIeCRtNPZVOMdW9xOt0mbKg5idE4KAo0F6P7a9Mob8h
         bR9Xc2gtG+gjnDw69H+ESTz23lWrrRolMxBoXtf2AtIsCpHFvLFvSS+Wjv9HThZARLeq
         b9vhxC4cm47t+YiWxj0BosoHeZZv98fOW5/diZmASFTKlDZblC8T75s1Zm9n3OHzGpeE
         NDo/fByHF8Aw9XtHjNIyy5MUzjC0tvagb3R8Ok7o33U8+qCpiJJqEFxy68iBNwnawP45
         jle5igi6r6uBwNM+jt+l/gJB3BesZoNek3y0zsdPjIMjgfdPsl+0t5qAcGfL5gW9C0wR
         RkEA==
X-Forwarded-Encrypted: i=1; AL+hErH2newf+lWDzf93TUcPP5kviLxD01SmC4MIvOdl8jjT8QJJPLmP26vZ7Z+uMpDSV5owsX3BRd3eBW8qD8s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ICyBqWWiVrfBhHZVbyWPtqfM0rBM00EsUZWBY9ss5muwBtGw7
	Wr2VX+k2dwEJelhJ7GLcGiW+IU18Y+jlMx/OuoepekHejMBJTWzHyG21LpwkeMeRAg==
X-Gm-Gg: AZFdTZe4E1tLssguqTJj+CAH3ZQpMyU//O2bBFCxxA75XqI9THGQnflMUB3K2WnbVwn
	dBmRNwGLMpixTC9STr/55vgaRPudpPHW6idM1Dsy+xcVb/4kpo7afgal7U9S+UM9BUqGEdhz9HR
	4YbqXFX8oFdRZJLp/tfhu/H+upWnxPdNeywUX3S2MlRPg0fCUBlYmt0DW/oBMzxs1FvVMzLHg3n
	coKMdCuGJES8okK5AV3z4rKtB+IfvCzeCnPwKay2ulUiL68qJwzfF/uvAd19mh8YqYGmd98uTYZ
	TGCFptugzr1vwe8D/g4WBdYSF8OVA/fVuIx/Vu5PlNf1TNLFPT1is5dGICyEM5G7/XF/lodE4uy
	9R3jrimZPbaX9CeuwldTQxt7S7l2iXrT27+1rch8zNuzPXSyrOngj9ZhI+HfoNHZisBNtD0JsNi
	yeDEEfTePDJxEgMceid1XG0hlPnngLswZa822kEDAGUMegaCfmT+8j+CHPBRYC1CgCZSEhngjPJ
	49+OK5NVrLZzYLPHqcifNtaD1vyW+JcIvm3byGr5o/Zfak8JjA9a7jNcz9wZbbW7HJiaJNOzn2H
	rYjHVVCQXmR+9aL5bHYy1guyst+kChlzyuDD2WJHjoijdBMkxoK0L2OxMyClUqBGhEGZW9PTACv
	VpgA4GggPpel1Wbh1aFSfEdIHG9DIZCXZav/2UWJ+Ba0PYwwr0oCtBBXHZNm6Mr1ZRFeTMk6O2f
	mR6AWCXdLZWyLgKdPEHJbjQhZbm9bopsQ5FaHgCZ0HyWRpFgVYoJOmPojGzn4c+WqNkKCqDPydF
	lRm8RLR2Vurk1gsPih7XyhZsOCI/evWkOl9RbqJ+GRYYORqkU2FdzK9Z8puUHtY2TMgmB5LsSh0
	ulOHQeUZf5w=
X-Received: by 2002:a17:907:d16:b0:c55:4633:c219 with SMTP id a640c23a62f3a-c554633c38bmr260777566b.25.1796612552109;
        Sun, 06 Dec 2026 19:02:32 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.220.22])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64bf15sm386684666b.75.2026.12.06.19.02.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:02:31 -0800 (PST)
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
	yaojiale02@163.com
Subject: [PATCH ath-next v3 9/9] wifi: ath11k: count the segments of a TX batch without an atomic
Date: Mon,  7 Dec 2026 04:02:13 +0100
Message-ID: <20261207030213.849855-10-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207030213.849855-1-julius@bairaktaris.de>
References: <20261207030213.849855-1-julius@bairaktaris.de>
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
v3: no change.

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

