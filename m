Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028838;
	b=u57TxMZArXss0IVT/Rvxzt9Rt1EwxzmVXxQpb/jUFAlrHwauFsYRXYnyU/3+vpWnP4+N
	 9X0MjarMSVtYZyq/UNmLfxt1NDwCH0WYjl/espf/rnBRebdWdKJB19lgA4DGDh4JwHv7i
	 4Lc6q0xVH4yE97ufaBxUj5tY5n3zwnfEF0v41AGvaDCrH10tnKwu2fHLoeAjr8lyiZAHn
	 YMYxC+Q3B6vhkp81Sc0DNzznMLSZdUEIBszW/5zCP3S9E5g2JJGayi8z2wqV2qlw380hi
	 6v39BN3ukTGi9v0GUjYsTekXou7A9Ce/qhRALT610Yo6N3MQSSN5QIuhB03HBCvDb2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uBd5V4oQVyhjX25gUc4Be5+1WbG+nVhqG/+uZ9hC6V4=;
	b=WcKNhWzg0qGcZSFKwKUKGaU4yaMZGH/h04tSXCr+TESQQoHyBNmkvQQ47AL0ggJJiWpY
	 FgkLd6m5g5ZNZ7wVJP7DU21G2SSICootzd2jgZJRgIrSAyBUhKUbgoFZpZfHHPV7kOuUM
	 3GYW2HKpsJhdFbhPo2q6coHidNa8teXfil7wcpPdQKpE6uwtAkkI89facKf3JqIYGBVdJ
	 y1Dryhu4GbjCj5jn6sft3uF1qfpoy+zhqf8RQ02lDy+lZJtLYQ05/6hnMRdWRo7qQ36Ry
	 52HK5+ivki5a4zDx9XEJVevy++YRao6w1eNh/uGItla7xMed4Z0Ty/YYYPQcfJA8tzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=nYrzkjTq;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA0160A3804
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:27:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABA0160A3804
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=nYrzkjTq
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c56b64846dbso338419066b.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:27:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028836; x=1798633636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uBd5V4oQVyhjX25gUc4Be5+1WbG+nVhqG/+uZ9hC6V4=;
        b=nYrzkjTqN8dTxu4ky8re/FULLS7Uw2u+B5TLHDe7NCrOnGQG+J4xrEcCdN5954ITyv
         ej+1d7Y72wzYbgAAfPUj/Ucrf3H/injX9Luwb052bOI+OwMjWef0BywGhVvHGR2LW/J+
         xW/vdpQkgzvCzp/wmy0h+yHHnfvjkK3jGIbCergpIfeZmivFs7eNJXY4FN6T22DhEjvy
         JBiHKFnoxA/mcijX+BSIt+oUR2O+g9/4FgS9mAAJub1I7uvL73XT4ZG/S+Ick/IBU/si
         kfV8Sem4N1d2sZsW9kDmydWjthq1Z9exv161TdYun3T0cseD0v34eI5kCk11dwL2tFPF
         Ld2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028836; x=1798633636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uBd5V4oQVyhjX25gUc4Be5+1WbG+nVhqG/+uZ9hC6V4=;
        b=ZFFNFixckpz7JcjaH8rYylAsseZaJvKsoOJ825q+JDPgkFuQDbR1UihpRpA8h2pa10
         DbGvdclwPRqW6Wvczzvoz1YPk6+DsSE1ziqx33SvTbWGpmhGG7hpaw3a6PJ4Q4+e6Tqk
         LVhIdAJi9aKlje51rD2NkdzNQuK7PaoC5QHACv2OB+CNwyvHNdfICKVTBk6cuvVqdjM5
         vCu7F2AlTHceciTjBwQtvC7aZtN6Db5bWiLK0TqxRDyIn2Q3C/IvycHF26HnK0qpU9T3
         LOFVkXSNWktaWMuMcqxq51dG6D8lrdPAl5pRFZdETfiWA44gbJTZTgC1TFx5A5KvbCbq
         NEjA==
X-Forwarded-Encrypted: i=1; AL+hErEF49lwzSQfBfD8C5uG4VFl/ZY1BdfhdR2MBPQLWQL9hJs0WeoSOCftrQcK47newqYCvQogogFa2PTLhdI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIJs9Vroa14VUj0ZpQqEaMX46lWvCIQiNHM6yWYe/NxKflnZN8
	bIWDYvowNKLjkUG1gkjGJ7hs72PF70/jEk5rbkQrT2cFSpSqRANTpCAfsk2YfzOwlg==
X-Gm-Gg: AZFdTZey+p1TJN5P2NzMdB1Vj61x3mefvqVMWarveZGvPtP2N5wObn6CbQiERc/Sf+c
	+gF8FQ7LIsanq+Rnatjp+4Wp9DimlYODLZ1Tz6VDpUN9GM1I5+zsSdkQ/nwEZW3oqTN7Fdhawxa
	l45pAnI98JEsx74MbxMyuOudQslTrg6VajIk9PzklCZ7aIvt4kMS37xnEk81PQVziCpKTv6x7gi
	DB3KUjG70JE4cZAxUrT/698Rg6GqMAZ9LrkmoRglDjhkLjUgjLlhRqz0MLtFd8v4Xz6YSfXQQCN
	reCsT1Tku8PCSvsi/xcYsdKWZJ5+tH5Hj/IIYZOZvf4Dc/47PR7JIQI506PEaEJoPCmJacdlg+Y
	XKqpn5AE3na98KDTFDK8jXAKAMTu0N2Md332RPeD5TueTh52n2+Hi1rbH1/A0o/Ewi2Bezf/H4N
	aY/r88s00OBh3eoK0ck2abqX9dQv40Pjv4Dp1W5NIHtGlNB1ON+SqHqmOaGGu9Hr2PtvAgmC7Jo
	t3+G097oqEXoHXfektyNB2PBLkPj2MWRQML7+TMlH7fhSHcdsfrMvrf/j32AmiWGrbckWGH+8Qp
	O1CikbTkZrvx1M5lzO8dY5VviA45Ur52CnQtw39UQFFR6RBGeVth3XuoA+OmkygaKWJ8uHwDSa8
	rVXI9mpp+Rm4mtB9q/5IHWBDa3at+xjVezebxSLDw9Uu5n2su26lugCqfBTyjZWZDRiNSHv4m9k
	D3NiH7Fp9P05YXyJnhuO0011otYNFUrPPiJwdzQQliVqFtha+AqjbANHBEsATHxnOrRqZk60xGm
	1etLMpTyd3v5e6B0tDcZVrZ05S+y5aS6XyatXik3DJSLheixUSUxwZhO/xfeuUxEleKMoFIKGBN
	/dq0rx4MVCCpBEdxfOF6uwvH2jUemVHmxQ==
X-Received: by 2002:a17:907:d0b:b0:c56:387:ad01 with SMTP id a640c23a62f3a-c59e12bf5e1mr426539766b.12.1798028836174;
        Wed, 23 Dec 2026 04:27:16 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:15 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 10/12] wifi: ath11k: trace the whole PPDU statistics message
Date: Wed, 23 Dec 2026 13:27:00 +0100
Message-ID: <310ca37cfd89bd5757f8c8637ed59b5267eac0bd.1798028779.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798028779.git.julius@bairaktaris.de>
References: <cover.1798028779.git.julius@bairaktaris.de>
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

