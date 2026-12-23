Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028519;
	b=hdk5ZL/3XefbQ8Qi0VnpPkMtbu8N6SspHKbxNtVu2HtUmClHfpioaYDSk63G2gHCbrmV
	 YYaUAlBcp2UxsFCncFdI0q4411j2zfEeQElVGfu0PcRh4jhOaPbXKH4LVYMRHtM0TpJSS
	 aiuL8n8iYx7AjLvNN0zhJHjc1OuEM4ViAPvA7aj1uTM19Q6F5kStoMnMDKIr5dizaNHxe
	 hQcVjng30EOfzmpP0iX6Pi5/gfmrsQ2dJ4AdKk8tjSxt78H1EZ8DzRfoewqDAyokYoDH8
	 ByOz5zR0rgA5RkDk54U3YbWptGWMGPBKCl/EXVXa5ce96rvyz16sNgReBb6apf9XDBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qr0GajkUO5q/G6zMmjmXXMpNaUcaDfsLv+OgbrQReWk=;
	b=XmjrZjS55Ta+3p2VofT7bntAZqfV5DyqzdLxuWE76YxQK5gK0ZtHcU4v8LkQkjoGs8kI
	 OIINrBZjgO7vqeJzMaUvMneVGxlRx0NKbfbOVigF1s74KDsQDCJDerFwzEdT2avqz9VB/
	 ld+eufLVU/GwksuEsMhvNNDmgc5CTFk8zBpC2zCmNjspBuiuCuo0/yM3pNZa9U/SxnKvn
	 mtlUXg/MN2Mk8ROXaCQjbWEZzTB7JBj1gJWfY0fEJSSJQb/0035d15GdNgePKBBAD3Sp+
	 Q6a+caGna7ruXvKU12oD42CodZ0MYoRUWsXEdsgT3LVcslUIynEg7tH2lei9tMdovaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WvYldoXR;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1EC5606A682
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:21:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1EC5606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WvYldoXR
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5990c7b0cdso266995766b.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:21:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028517; x=1798633317; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qr0GajkUO5q/G6zMmjmXXMpNaUcaDfsLv+OgbrQReWk=;
        b=WvYldoXRc4jml9bJmZqHo7cGCCm5S8EcymSMwUEeBVPZXs6pY+EJPol5UwvLJuB9wC
         nqFaFMnp2rKE4TG+tdrnBVQEQUREQPqbUSHUxHW/+0WCVjgjbGrsoNLMOtHBA21JHSn/
         BYR8978jHwHMGsV6aCN/FdMrse1Az0JiL0BYf9K2Ze8jZkVs3JgKdf2aEFtwy8AhbyOW
         hnYjHJ2hqfISYxm3R3KfmdMxuPCIBbHxP60/27YWdbwoURNCFGjwZaIlSfW3CYSH9D79
         GKHMshns0++T0K/FJTt4gn2Skoj7sH6oQPWz8YtWEctKpqMzpHzDpN9NnUG9OY+80Svj
         q9ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028517; x=1798633317;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qr0GajkUO5q/G6zMmjmXXMpNaUcaDfsLv+OgbrQReWk=;
        b=dPm7wbbGne2oflil2f4KCLJzCKBVDs4WqmtQHDzY9QVTCNRVIx51mXyplUn3CXoZRo
         aDld/u00H8c/NfZXTI5icKhC0qgQCKEkZRMZpiZbWz9z+9bwQWJPcG0dMklPRc51AB6g
         d90u3PxozAgJDe1YQBPeR6UzAwE4eqF2tasIRle6HbLcsKRDuX2GfIBs9jxTId1vPXzR
         jO4komtvx6iaD+Uk9FSfUp8+n3VbdEeH3s49Kz37PBFzG18uwUWDW329SKrchToGKuoL
         gUlpVhs5jOQGgnbc2yKZ0nI6p8yeZ3ZFwasS0Te7QL2INIqzwlIMMcIKNH0Biyfh+GoU
         Lr3g==
X-Forwarded-Encrypted: i=1; AL+hErEKXS7/viFg00+qCqxXtpNjT7n9RKf9e33lq3tvzdmBVm30lB7hVxeZswBM7ZRPZ7QB47+RFwzRNCa8oiE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFER0fX3SS/P+OpZQNGFlpo1a0k8eSil382yAcryxXOy1GhvwgS
	VNcjmAWhNoIsZhKqz/QFvXDdvClnZ3MATrigVG/vmquutzX+a4S5xjGbsrKQ9yPQXQ==
X-Gm-Gg: AZFdTZfXinTj+NUpKWLguAUGjKWZ7T+QbmUc20INgMAJgVzWaEiNDP2wktwiZOSIeh4
	EJAl/gx0GcNiZx+D7Ln6HFNYm5NU34/zPhw4YgSm8GONa6bb9jKs5cCmsPpgK7gyQYvupXxEODP
	USbfNWXyj+UxBwlAsDcNXGwuvoloJ+9Q8ZDi7HrPxi1cuspvpO2z7ZSzIlqsvGpMddgsd5KOM0j
	Qw0WmNwu54xRMnhjRiAeyfjzG89vLzPo7T40y5WLL+EsxO+dlfOqOz52d/lOzm9w2cn+W8wfhCs
	o3EsRkuV7Mf1bFAfu4Ihv2v7+h4rYIGfOg+6U6WSY6/iy+v54jE6A9VvbtFjy0h5E6LIk0Bu86M
	dzm8mECjb1VgvI5nyS588OlD5j+UIy0/n+Txi/1XrPd1X7snIWGh9D4UXhSlJosG7dHwh9A9LPF
	pOXczODhXRAZFLTvEJLG1rtjTUm31o7DNIDdW7gaVBE9jMNglqfMKNg1tSeoCtqaprwiEj5ZA6D
	XazWEwBcbg1SprjWNi3kuNV2UJAd4oLOkiFwuZy3YYUs4uVYlOU+uu1yfTPdjI5Lm6TKCpvmuyn
	VGfpnrLK3wMols/9LiXVBc8sVeLNJkOH3CVyP0G6MmFBIf49ffR0WBB9wyOpsoJKFK0wMcFo6fh
	uXVMqQnahVRlPAi/VXyffWwIRjR3FwaHdGvyaEUCQrplXkj/Vis1hnsdA2UyAOiizGAB2NNd5L4
	qSeiAgxPYbSCDWFbXbhuG/+Gz/IjOFlxNhdtwP7BlMQPqgO+lJH2+H54m1E2DEVh+gTfD/oXS1Q
	AzUgPrOerVoS2R5nRkrlv7A78biQJVIihoAkiIC0DZ3CjTwjxjwZ2RO6P3BrrNdAzUJ/o8VCNXk
	Gdz9UK5bqNxYQ33IYg0+z8Gb/9kahQO19A==
X-Received: by 2002:a17:907:60d2:b0:c59:a638:7767 with SMTP id a640c23a62f3a-c59ea8114femr344842166b.21.1798028516951;
        Wed, 23 Dec 2026 04:21:56 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.21.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:56 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Dinesh Karthikeyan <quic_dinek@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Roopni Devanathan <quic_rdevanat@quicinc.com>,
	Sidhanta Sahu <quic_sidhanta@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Goran Sustek <gsustek@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 01/12] wifi: ath11k: check the payload length of HTT statistics messages
Date: Wed, 23 Dec 2026 13:21:41 +0100
Message-ID: <3de3404986ca10a3634fd6363bf04fbb8f5ff92d.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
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

ath11k_htt_pull_ppdu_stats() and ath11k_debugfs_htt_ext_stats_handler()
take the length of the TLVs from the header of the message and parse as
many bytes. Nothing compares it with the size of the message, so a wrong
length from the firmware makes them read past the end of the skb.

Drop such a message. The PPDU statistics need room for four bytes more
than the message has: for a control frame, such as a block ack request,
the firmware of the IPQ8074 counts the header of the TLV twice. The frame
itself is complete.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c | 8 +++++++-
 drivers/net/wireless/ath/ath11k/dp_rx.c             | 7 +++++++
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
index 731f3ca867111..26a7fde8da8d0 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
+++ b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
@@ -4578,6 +4578,13 @@ void ath11k_debugfs_htt_ext_stats_handler(struct ath11k_base *ab,
 		return;
 	}
 
+	len = FIELD_GET(HTT_T2H_EXT_STATS_INFO1_LENGTH, msg->info1);
+	if (struct_size(msg, data, len) > skb->len) {
+		ath11k_warn(ab, "invalid length %u for HTT stats in a message of %u bytes\n",
+			    len, skb->len);
+		return;
+	}
+
 	stats_req = ar->debug.htt_stats.stats_req;
 	if (!stats_req)
 		return;
@@ -4590,7 +4597,6 @@ void ath11k_debugfs_htt_ext_stats_handler(struct ath11k_base *ab,
 
 	spin_unlock_bh(&ar->debug.htt_stats.lock);
 
-	len = FIELD_GET(HTT_T2H_EXT_STATS_INFO1_LENGTH, msg->info1);
 	ret = ath11k_dp_htt_tlv_iter(ab, msg->data, len,
 				     ath11k_dbg_htt_ext_stats_parse,
 				     stats_req);
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6d95f7b343a55..17623496d968e 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1568,6 +1568,13 @@ static int ath11k_htt_pull_ppdu_stats(struct ath11k_base *ab,
 
 	msg = (struct ath11k_htt_ppdu_stats_msg *)skb->data;
 	len = FIELD_GET(HTT_T2H_PPDU_STATS_INFO_PAYLOAD_SIZE, msg->info);
+	/* The firmware counts the header of a TLV with a control frame twice */
+	if (struct_size(msg, data, len) > skb->len + sizeof(struct htt_tlv)) {
+		ath11k_warn(ab, "invalid length %u for HTT PPDU stats in a message of %u bytes\n",
+			    len, skb->len);
+		return -EINVAL;
+	}
+
 	pdev_id = FIELD_GET(HTT_T2H_PPDU_STATS_INFO_PDEV_ID, msg->info);
 	ppdu_id = msg->ppdu_id;
 
-- 
2.53.0

