Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994879;
	b=OJopHSxfMH8AMs39vGPCMYnxn30FkZXODbgvYLxy12XvWHjov6SQtCc0Zc+0JUbcOJ+8
	 +I26nOaWiUFDvuMICDLmpD6nGt0PMizGNX7bXfNBlIHHYi9tqJOHlxXwhrWQDX5SGk8gL
	 4EOCb7ENDG29zHcJORm/7KIGZDijq57e0ODw+Fn9OM19KszpUNu8SN4Tfi1AG98sM5Xea
	 vfHJPmwp7UoPjPsNLg5xbBvscGRzdrY9UWoCFkKqrawQilTsjAQG0bUqRxFVCovaFjwFB
	 OJGmalx83bCQr6WK6+L/itTSCsIZi9AYIq0ItcRoYFvP//jWNjp623j/fl3+TotYT4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JZ0wt3xYWT/WBKP1oQxQ/VBjdbsIk2c5/wao1QaKCXw=;
	b=cb1FGv6HJ7a8yUpDaf1W8zCdwpasbLdoUc1srsQ8+4yGwqDGdCy4tCp+TC8C6UadgTjU
	 HqkH0gfPs8uNoWhempX+YOrUZGOjwZX6OUYLfWd6joyGSElTkUSa5MytXNTD/YTZR/5fr
	 eCsNaNMo9el+uAoZiAgZ3+jQVsH9z2IkHt4j65yNxVadZj0zgYCYZqHAL3eJE89fbmO3E
	 lNpudcyhB0u1qugFi6iTLxZxVfW9V6CbIjH2jIwElVBrVgiDDdSPvkcPnUsIHOWpvvGpA
	 jNNEk4RGawnzna1pk6JAayctCqzWRIxRqzXyz3002GFHQOSgDqvW0QdKhADW9GTIT2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=XNkOcWeF;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABABA60A382E
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABABA60A382E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=XNkOcWeF
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5552e47aa3so197243666b.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:01:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994877; x=1798599677; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JZ0wt3xYWT/WBKP1oQxQ/VBjdbsIk2c5/wao1QaKCXw=;
        b=XNkOcWeF2SzmpJu1/dcUjhuW2vGCW3SHPmNXMliQbY+vVgKdEib8WOvOsJQ2JLfx0w
         5zUNZWal1oj51Xe1FYhftFg40ryxxsjpn6pX1nw4hGLaYWKm4kQ9uIre7sPQzduEAbGr
         XD++WI7CtUBp9lg4sIrGC+pfJugiIAiBoQzS9+upw8fd2FDj4WIgFT2i1ZI+GHNWmm54
         6Lz6fF6hpJdLB1UWXcJNuB0g6i08o1avPBP0GCHWpp7PDXtfRZudKXZG5RpSPo2lQ6MK
         zgJMHoBVz9vDbpo/orkJG45FwJJ0oN240+MfDDrgf2lLWpWTId857Yw63vOKzNYf+J0l
         tG1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994877; x=1798599677;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JZ0wt3xYWT/WBKP1oQxQ/VBjdbsIk2c5/wao1QaKCXw=;
        b=t46+LVXy1QiZ8h4c/qV6NPpiJCJi2lKBka0rbG3kCsWuOm8zleOs0yHzcrxCFtZAvf
         G97QqSntIgJcIIj6rsgjtMHVa1Zy/TOjDrgLqNDWf7uzbCE3NezR2H+8V6937LeDcn6J
         A1llPDpXHW1HlLzz7ZBztlR8Y5mei/3KEned9k8qC4Q8olv9ksoZ307d8MrJdSC2P05m
         IgcsDaFtK+w1SHy/5ooT9AA6+Z0CmdSlmhZfkV5F4GOY5FGOK7nvHmqGkRhCG3QmJ3jp
         lW2yAuCSbe0VLZ+PQALNV87ITlIV6HWphe7VMk1AZ9WrVnthsdoKe9/HafWTXMSklzqh
         sQRw==
X-Forwarded-Encrypted: i=1; AL+hErGDK1f7pazFY4EiuTt+OUrm0LtdvYDBGDLhKO3eob3S8b96WPXAKzBDHstmYW5ysQ7xgtIjO/d1x2kPE5g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlyUDYCT0Y1xbNhlIkhvFNYiHoDrvdCHkfHTwvX0XWRQMfM6vz
	IBBwf9m6lQtR++lHgO6HMgB3HTPkyvGFBPh0QJ45BU+2xW+7kVECnd8qINqKkmnipA==
X-Gm-Gg: AZFdTZdJoNWQtvqQuvPCHCxj33/AtFd2ytxLbOTVphDOPL6skYvwF+CnjdeBlkDsHSA
	8LpOGEvTDVmdLylPtP6IFy0g7E2dYdDA78g+ViA63FX9SVV4LNpxbVsN90wmEXyGMZ89aiLqy+h
	+HY2/6GjFoQNIrtRYeb4264uX8NLhUNsLWmXBEdcpMKFEqH77TM6tmBe3ezG0kybuVx6OcfXl3F
	Y7HN40x3u6+CVdCYTZ12CtIvi49ZLwt+Dn+bXmO+87PH+jrVFKncqeorkwy/kI125rA16kDu8cB
	ZZMMA23O624F53Ufi1a7lHdAbNTT2mvn7mq62TW/Afq7riBlOTB+htBlYKKK/t+HpaZwx8zlGr+
	AwdHKUxTebGaCU+V8HzhKRHaYQ+AU4W0N8EGs4lEoHzPPeBoFZqQ9R+WEfk96vOiSmbbNzCwyxz
	ut01u9dlba/weWVwUSHFkMglHrJCQLJEFRjZeWvGgsU0QEH3WdyrgCWfL4Jcj9+26ZsZJLV7vxP
	Ys3RomKvVP53ohdFO+gO087kH3BwYtRxCDByHoxWE7zl7Sj2KJL+UsqJEz6NkDeKs0MtvivXf2c
	96KwpJQQ2W1af9YtO1DRaxU/ltgOKgSN+w0hOJYf+b9T24K71WirGeGHqO2fnJmMaE3vJdJ609q
	wzYojL5hGYTbcgmiit5ULXxvQs5ukDd/XcddhHOifFA6goYf3kuGHGotLcdBvFp+li6OzIh194l
	jti3xA56hV/URfYJmXApTe+mii3qhhmOkeSsDtAcGt8LFGp4gVYunJQMh0WlepfMSbExBWG+Yh5
	BvHfJc2p91ldvmBt46XAATFa8GeC4/7hplpt38mw9+MTdCdaKfZ+avHOv0yYOXWOWj8l4JFKdDS
	ANXwS1JNsVUIPiMZc9RnZn9ArhSjd0NntV8=
X-Received: by 2002:a17:907:a089:b0:c52:50e2:2028 with SMTP id a640c23a62f3a-c59ea946bb6mr282704866b.44.1797994877155;
        Tue, 22 Dec 2026 19:01:17 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:16 -0800 (PST)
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
Subject: [PATCH ath-next v5 11/15] wifi: ath11k: free the rest of an MSDU whose length ends early
Date: Wed, 23 Dec 2026 04:00:45 +0100
Message-ID: <415521edae1cc18bb0a938996fab670d8a1858ba.1797994596.git.julius@bairaktaris.de>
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

ath11k_dp_rx_msdu_coalesce() takes the next buffer off the list before it
tests the remaining length. When the length is used up but the continuation
bit is still set, it takes one more buffer and leaks it, and the buffers
behind that one are handled as MSDUs of their own. The early return for an
MSDU that fits the first buffer leaves the buffers behind it on the list
too.

Test the length first. When length and continuation bit disagree, free the
buffers up to the last one of the MSDU and drop it, as the
pskb_expand_head() failure path does.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 40 ++++++++++++++++---------
 1 file changed, 26 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 7036e37c1090a..7188aad8d958b 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1755,6 +1755,19 @@ void ath11k_dp_htt_htc_t2h_msg_handler(struct ath11k_base *ab,
 	dev_kfree_skb_any(skb);
 }
 
+static void ath11k_dp_rx_free_msdu_bufs(struct sk_buff_head *msdu_list)
+{
+	struct sk_buff *skb;
+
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
@@ -1766,7 +1779,7 @@ static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
 	int buf_first_hdr_len, buf_first_len;
 	struct hal_rx_desc *ldesc;
 	int space_extra, rem_len, buf_len;
-	bool is_continuation;
+	bool is_continuation = true;
 	u32 hal_rx_desc_sz = ar->ab->hw_params.hal_desc_sz;
 
 	/* As the msdu is spread across multiple rx buffers,
@@ -1777,9 +1790,8 @@ static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
 	buf_first_len = DP_RX_BUFFER_SIZE - buf_first_hdr_len;
 
 	if (WARN_ON_ONCE(msdu_len <= buf_first_len)) {
-		skb_put(first, buf_first_hdr_len + msdu_len);
-		skb_pull(first, buf_first_hdr_len);
-		return 0;
+		ath11k_dp_rx_free_msdu_bufs(msdu_list);
+		return -EINVAL;
 	}
 
 	ldesc = (struct hal_rx_desc *)last->data;
@@ -1801,20 +1813,12 @@ static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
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
@@ -1839,6 +1843,14 @@ static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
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

