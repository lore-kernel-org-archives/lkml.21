Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994869;
	b=mH2SVKU3/DKP5DSC6xdyNBUE+ltyzCUmFKr0I9IAUoQxmCWYx8cwSemFwg9zOLvmes4Y
	 Kl/gM9VHMKHrUwZYqZ1t/5UfDwz/GxRYiFWFkdc7olTIh64u6c236nztKJDVi2P1XFxgs
	 pXgiZiBjWZLe5bFDEBjbgN1fYwWyDGBdfpKXelU9qbdjKlQMSd/iCpPlbSxrF7gX5/PrG
	 x0jRmSrtmV1yrzVHX5IzMIrZJtzwt9LXMVsGj/u21mVYJC4lamz9/cQroM5qnYewbXDJS
	 1eavwCAhseBGH6xalnGi/Ogj9s3Ci5+Ng9m+0YP8CSgwkYYPnObLM4yWQNeoUAYTZDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CNyBMHJKullzpW4MqTwI76o13ynx3s0jwAf7EU0zDl8=;
	b=1J4UKButL8Dlb4AIu+ecwSMl673hCfRgRpNLiMHvAI0ix3SMhWWc/4OOYyAaiiQTvueE
	 2XfVc51vOp4OaVDDTvnrnoiqdrgtx1t/9uGSFa1o+hvAwLRuECFslbNdkt5+hBFQHMHgN
	 7tCYMd0mD/QlGKNHia9cZ64gz8ON9XmUs4i4Mam8V6OETRZQjOZ3pFsmZ7Z06qFpc3qG6
	 1ACKiIB1vwqAYUo0cmqBuhwpPZn+QaBl0J714kVZKOfip2+Ja++MOHSKPcbCPJSpMZTii
	 sJJolvTnt+maZSXGVcLNLvuju+S8y9DflqeohIrw/yOh/qmZAC5WFTUZG7mDHKPeGMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=H1CPWsve;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CF2D60A2620
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:01:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CF2D60A2620
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=H1CPWsve
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c530a7692bcso173650666b.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:01:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994868; x=1798599668; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CNyBMHJKullzpW4MqTwI76o13ynx3s0jwAf7EU0zDl8=;
        b=H1CPWsveuywZgHrhK+IH94lcwOQDGK+V9yJV1Wbweo8aK6+LBjDz1YG+s+6tfDoihZ
         MKDGVmup2rpYnpD+IvtjU0HPMUjZXLNo1FE47alyDUzV20bNPIDpqotOMJqhDz5te6H4
         MEYlHVvH6AA5tWF7rT6PfADr70yf7ubaNtgbWTD7yuJMpSW6/yZT2xnRdh0tYQxeuTTl
         XvwF4EBoMFfvL558VEWiAfzRiDj3ubFc/XXVgFLSxWBfUPXjBe9Zv+6IPRZyT5AbYv+9
         lf94io6IoDofBgSueB9gGTI1drA4Om7E0MKsF6FZ4jwrKYbUVgON98bKFMLWyAdVhtMl
         I+Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994868; x=1798599668;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CNyBMHJKullzpW4MqTwI76o13ynx3s0jwAf7EU0zDl8=;
        b=hApul9NKF59fM0+U96DO8y7ABZMcUZ86LlpB7hvtWq7SI4eFjDssi6tdl8ihX7JuO2
         1Hjbg7UKxLmf5XlpheKd/MkuWGawsWcWta2IMsC4APbB0uIny0RLfUfFc2vqlrFwK1a+
         T7S/4+3vJbRgCUPfacXv6gSrINKNge5G2y5qpFVRV3PTGwVd7RQOT1o2CbbAJwk8bFgf
         i0JTbMhDYx1kY/iWjt1sd4Eq8j9/wz2S+raaKVWP51H9gFJqyVK5B/eEfFI33YZKOwrP
         0GjIKkzjnXLc0IDKHg1VQ6Xr/7vO1ES+iiJF3OnajY3Xay4b0YjGInjDuulAPfmF7Yjp
         Q00Q==
X-Forwarded-Encrypted: i=1; AL+hErF8ZVlHGSi7SfpMjwvCdMl0KhJy0ylCXRS5t5ADPQ+Lpif6R8o3QlhrCBQhlQp0dS3F1Eesc3DgJQoMj2o=@vger.kernel.org
X-Gm-Message-State: AB4q+uENfB4CgTrGM5rcHQwxnlEl+yqbkQxeZ5+b3I+gO9AHzdi4vtS2
	ts5l7yihHqtIwcgAvmSLQI08Go4r9HlK9tS2RBzfRcIbW6G+JWs4RKf/4kP0MqFdiQ==
X-Gm-Gg: AZFdTZeUE95ydCP1675mXONY7AzT4Klm9B+2zKY7+nXcjuyKSieLtGX9/cFXPJaQuHk
	nCUU1EBEK5zA0fuCWbbR/HPyS+AFeLG4zCO6ejldw6uphMTUux9D2fU9uLhhcvoTm3ruGhDXI66
	tt3J5jMui3PqpOGtgvXtwOOgaUzjhb/bUqTt/Gz19ZzJlorbi7401lhe7JUWMBPe3GiSP6dpJTo
	08boqEqMi58+eKdBYPaRuGqHMDLphvukbbSOMRxXLBnIfEFwlTWh7xClYyrXBg/x/zJyT1JZhgH
	wQUiOgITNRl31fYXzwdIWXCkWRPW4RLH4imfojy6G3UYuNEqxrK1Ms1doxU2lOXDp6W5xkTT7bv
	IiI/rlB5WnT6hI1gzbu2lrWKLOcjE4QOvM2Hn2r4w6zE3oDF+D2u2j8DOtWbGI5fb4KEhPIf9nN
	Rs3tO77CLUwqME3X+wdCcSN1EzbES9GxbKEDAtY90raD/9cvxE6nTZ+Q7nHOLuuaFH1cXAX46IQ
	qToIYXmLsb2JNNcjuRUopCg30s0UCTEFo4vAuFGoLYfzLczPJoTv69XKv9ONOulUEmrIOwmbeEE
	AZKm0mwhYAzq03a/Qc3o0zOYPDYMe0pTvbIuLkxMENljDejIM02qnWh4/Kbt5mJBJ5KdFKSKTs6
	bHYakAd1nufqG/spYEJc06bYq8c6XqddGF/rK9NGXBzRr1QVHqVYzhodbfdnItnpjUSyGDSrl14
	BETDy0jXHHuL75rY1PX6/oNxuXhiMGg3IsEti/TIXgWU5MjWKYac9ZTC0AEmVxgLTevmQh3mehf
	ZmIq9hTzmWnj32R1zqkXOCh+hygI+FSffD+VNAKqBuMls6GX104bO20iV3HOFbWjdZ9moLOzN8a
	z98g5Q7C2Y0/NZgOIPjDebfK50FfcXqmNw==
X-Received: by 2002:a17:907:3f28:b0:c59:9748:a2c1 with SMTP id a640c23a62f3a-c59ea8016c7mr275220166b.10.1797994867721;
        Tue, 22 Dec 2026 19:01:07 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:07 -0800 (PST)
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
Subject: [PATCH ath-next v5 07/15] wifi: ath11k: refill the RX buffers of a reap that completed no MSDU
Date: Wed, 23 Dec 2026 04:00:41 +0100
Message-ID: <0c84e5196a0bf90ee5cf4b9c3c922f50bf6f03e7.1797994596.git.julius@bairaktaris.de>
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

ath11k_dp_process_rx() returns early when a reap completed no MSDU. The
buffers it took are then not replaced, and those of an MSDU the device has
not finished writing stay on the on-stack list and leak.

Process and refill whatever was taken.
ath11k_dp_rx_process_received_packets() returns at once for an empty list,
and frees an MSDU whose last buffer is missing.

Fixes: a1775e732eb9 ("ath11k: avoid additional access to ath11k_hal_srng_dst_num_free")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index b1d39120b428f..acda84752218f 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2878,9 +2878,6 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 
 	spin_unlock_bh(&srng->lock);
 
-	if (unlikely(!total_msdu_reaped))
-		goto exit;
-
 	for (i = 0; i < ab->num_radios; i++) {
 		if (!num_buffs_reaped[i])
 			continue;
@@ -2893,7 +2890,7 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 		ath11k_dp_rxbufs_replenish(ab, i, rx_ring, num_buffs_reaped[i],
 					   ab->hw_params.hal_params->rx_buf_rbm);
 	}
-exit:
+
 	return total_msdu_reaped;
 }
 
-- 
2.53.0

