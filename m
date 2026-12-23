Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028528;
	b=b/tOBi+xwF7fx4rPj4L26hE3b654opu+fRgVk2pIrJ1SpyIoZAAkc6FAdG/dfRa4Uv3A
	 URs1D0mX1sPUI1oKWGsMwrHWZwKB8XUjHyOyD6+3dCAs3rwYhXnNEn0rJlP0VxEQ4a5FK
	 2aplzZiXtbLtxM/zTPYMkBuCAMwse+nh0lsXhOkuQDYz6SPme8vbNd3urxhBm5bfFIVVR
	 9BfnR9k2By1Gg9GVcLLvRjkANtIxCgJPNNCe+HPYFEcInV7ANqGmT9eN0TEpuPS8+zqiX
	 OHIThZNrWW5v6pc4lGvk8dSbg0GicctS8gYvXKJWHal2irmiz4mbkTAysuubEckWUZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uBd5V4oQVyhjX25gUc4Be5+1WbG+nVhqG/+uZ9hC6V4=;
	b=45gTDdi4FpVIndEtdXinnoD/QvzNKcJICjlL9tAuc9SnjbEdc2fvMMdZ5DCSu/ZHscek
	 be7SH8SReomwjTcKcXMX0YQy2232pRnFvH3dAqC+TEl1xZVCmqJGlu/BaumH2UnZP3zBR
	 +UPdwFkCYh6gl43RaL9lMD0VyPyRQmOChMut6gEZU5mNCQB+iX9rds8twF4UABrMsHjt4
	 tAM1w22GrOm1lJ72RJ/2T6yY6SvK8Winv9T4/XfIEzgfLG1a9lS+q52OF398+eab79mvg
	 8OrGRq/i7+OVmxVl2CsLW6tqfOmaJ1yPz9CXJnIpuUPJxGVpo79XE1ArccYaRc5oALw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Oj5EpV1z;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 924BD606CC35
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:22:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 924BD606CC35
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Oj5EpV1z
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c599d98db65so239328966b.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:22:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028527; x=1798633327; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uBd5V4oQVyhjX25gUc4Be5+1WbG+nVhqG/+uZ9hC6V4=;
        b=Oj5EpV1zrcAv+8Z0nCEyMPnRcwzm8E6s7aYAtFycqTOzef6cOoyiFBS65YoYHVJd3N
         sK5WNOxNyTzpOqigYxmBIsZfBO8wz/aY9fu/JdqGv2DBxtz9V/LUSNx263yv+hG/OhA4
         wfWrEbtfCNyK4YMVKbSRXYCSNqZOuIZepO0tIK79BdWbBC1mNOnjImrB+IT+IX+hnp2u
         3FB87ArMZ/liI8VMne6PUi3mlVZ9Dl6SgiKf2rIgnCKwvPhG5fNuMz+hAMVsZ6b1a8NS
         VMfv8oPDZp7EEKex/ma46aeq8TV/81kMpHoTfMmVrXolKYNxzKD7uNjG0BjzUSo1DSFx
         7ptg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028527; x=1798633327;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uBd5V4oQVyhjX25gUc4Be5+1WbG+nVhqG/+uZ9hC6V4=;
        b=Dq5/5OfxbU9r76jInb4Gq1dgzg7Y+SiH9Vapf4KkIgFPjSQXNzdV2GQolVlwBqSb7M
         anoby4ndZZUvjl6Ldsf1MV46kX56RQp4BkyMdXMJUerhOB7kqHyC2hV67AP2wGrgFMcr
         6z8KzKlPgW0BMft0WkfTrGufoOuWqXDHyBXxdkVxJ4+WUNs2Vw7C/CWsm0IPmROH8a69
         uATR/8SJKCj6ByxFSniq4dTd1anEYEHVippGqmDUksV5EQ0VvS3nkeLuWGbazxt2CGI/
         4mtBdYBVYPkf1KyOZMvVrizaNZMiQrl++a+u/fU8KO8oDfiwpzJ3EI4jxv4IMPh0wlDP
         Kyrg==
X-Forwarded-Encrypted: i=1; AL+hErGU8HCviC1AGNXI/LLfw1Z717cMiRKlIld9+A7VTJ5Q9rpKnepYaHunCD8dx+s7Drsw0LbOjkARqb1N8PA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXUY4EytOh5aYGCmgDJOiqAFbSZdhohkWaFzUAAudE7dicvla2
	dhu8ckAoYqc3jSsbfwn3CJIXNND5UKXN0bvHLk7dowmRtSn9zCbMaqwCWXasQrJ7Dg==
X-Gm-Gg: AZFdTZfVDwKyiKq7CatgjJqPcqxix6S1Q2f68xTqbez1xtkuN5WWQ5F+LyA8Y7dsZj7
	Ue1ghg8/2MFeDW/BH56Uy2nrQ5tRjCGHAdDEOw+pSC2hKsEsmiFp4r/e/fhTc0a5UV1uenAETP/
	Y7xk6jqy8GZHGp7bDapR3yZIMpd89HdYv+YImc2p2/DK6geNtLNKj4g2fdeBxQROubr+YaE/Mj9
	M45mBWEErX3NxJunySPnqnVgLy4kvE+rzeqDVN4Amp+3+BiKIKFmfRe/BRw55qjXF2weZyBzwFz
	eV/312ScNX98iOpHxgD3MUsu4CI1EE3yC6MygsvOFC8iQTsNYbao0D5df4DBSMJtA1flHT4MrUF
	BbEKjlA+G7gWXDdBVawIiYyb6ctwTxXIoDhymEVNrQv64tLiZRG46LZ7nU0J8R71yG8JKGB5gzP
	kL743zfC1Mm2RZcFPCx+hsCyeRFIZaBZriRFGK+kxbDsWo1+2S79Mz7INZ+VkOZRnGeN8o9osjS
	qyIWMK/F93VO1l9+6DY8hvuwA+V7c7zozk5IbVnnaxOX27rIlAszQHLMzoYyg0ZatCx0JZgR1sZ
	amHgNuaRPxNTJk5EE+1zS4q9eqSpWRTZFFm2/wPHN1nuzXXWKtumJYPgWYFH0YwFL8E6Wp1CZV0
	+aqE+hI6ZMEmIcmQQ/FyzwO6ns67e4D7SHn9P9s5VKYnRtF7ds3t5NU+RBE2fPCQ5/s3LvY9WdD
	aBxBx2pAUYKxuBdds1WKaZrXfsZL5eTSSwyEZBWs5H5STwusguIzV/TZoLCyyejnOaodCyivuR+
	PBo9M4vFdafK5XmFm4Eh27saef7myKQmN7n8qHBS80CMVrxDeohlQuNJ2NmNLrkeO/w3gHwmlTg
	UYxK7jJWy35ZUVSr6AYK0i/Ryhw71Q3hHA==
X-Received: by 2002:a17:907:3ea0:b0:c50:e9b4:3c9f with SMTP id a640c23a62f3a-c59ea80138bmr357611166b.14.1798028527080;
        Wed, 23 Dec 2026 04:22:07 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.22.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:22:06 -0800 (PST)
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
Subject: [PATCH ath-next 10/12] wifi: ath11k: trace the whole PPDU statistics message
Date: Wed, 23 Dec 2026 13:21:50 +0100
Message-ID: <310ca37cfd89bd5757f8c8637ed59b5267eac0bd.1798009677.git.julius@bairaktaris.de>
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

The ath11k_htt_ppdu_stats event gets the message from its start, but the
length of what follows the 16-byte header. The end of the last TLV is
missing in every trace.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index d3d812408b9cf..e842229cd3e35 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1586,7 +1586,7 @@ static int ath11k_htt_pull_ppdu_stats(struct ath11k_base *ab,
 	}
 
 	if (ath11k_debugfs_is_pktlog_lite_mode_enabled(ar))
-		trace_ath11k_htt_ppdu_stats(ar, skb->data, len);
+		trace_ath11k_htt_ppdu_stats(ar, skb->data, skb->len);
 
 	spin_lock_bh(&ar->data_lock);
 	ppdu_info = ath11k_dp_htt_get_ppdu_desc(ar, ppdu_id);
-- 
2.53.0

