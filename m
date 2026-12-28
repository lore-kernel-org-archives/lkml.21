Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463737;
	b=z742dxrMYNv/WTzqpBZumDd8CbeMvfiMiLHzPhI80TuSx5yOm13cYmHqtOeRBYZmMl1b
	 P/+uAQ8E9k2pb5jE7MTpSy7Mjw9LiaE1ZpmMB596GfAcpm0eRK92WdGdcVwTG0uYYoOOt
	 D8XqzeTUANBcUsKs1vGdnnuw6AAmUmwa7pzKmAa5dqIi3oLpsY4d1Qk5/eVYk2OghpuVs
	 HNE5ImjyqURQdRzYPvSTVmp2bLpSArA218Y1BeFoib1rAB4wftTsTvo5Ax3YFTdyZpYWT
	 CCFVyEM2M7/ckKsZla/ADHurulNwEogv1ftakYqu5saPpVhd6EGKZCns9af/tsx2R5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gl5tDoZ3GOWfhO9+1Jf2a+zn4egYTZBQRm3yuTk2mAg=;
	b=AVVflHFWzFmO51YYvb2ZhWyHbzQypO/VtmY0QnNV81w6OVngEm/kcZj7TpVBvYeJqdoS
	 C06TE8DFCSE/gTMi2Nv5cFAAWNgi5z4V1TCwkNKjhlaPivt6vZvErrm/vjiSkrg0mouuE
	 pVrfNKkUzg1naBGS/bCYk7SVqHjvyEmnr+Ra0NGBgWxUh3meJK1dJZWazOGkHMsepjw9n
	 SjRUFws0+d//y8JPBt4JulnaqSMa16V3APhc40ItfDvCfjRo/FhgxljqVL57b2OiljJJ3
	 whKHmkoh4F70vZlVRNWwHcP/AaPXMf9sbR0WFb92bj82HFqLUWkSvNaOnhECeTOWQqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=GgQ7TkxC;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93C7C606A686
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93C7C606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=GgQ7TkxC
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5552e47aa3so700517366b.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:15:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463736; x=1799068536; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gl5tDoZ3GOWfhO9+1Jf2a+zn4egYTZBQRm3yuTk2mAg=;
        b=GgQ7TkxCP1PuyFSRre4V/np+5fVQPzbhdzLOA3vWM6GyzV2wt0Yc14gxE9byZ4xU8P
         9vjr01AMVR8vepA2nddeaHPiQuNmtgF/6U06iL4qq+0hiJe2c7WWjUSIAUlEwrHmSlym
         n7TX2t5iVFYTK3zrCvRA+AUYzCuCPve7iT5sDCVokEtuePYgn+Mva9JCYA9bsuqfqgE0
         VS/YmOIvYLDgVSqxSV6fFvfJzOsRt2tmJcoHu3nmGPB2dfvhZ2khz20L0QhhOojHCD2p
         FV9zOwVHeu3yoa+vTMbnmvCIA8NEHAtf2JHFvROZiMjnQWHkcXkhXR33cv4A2uP0T2nH
         Oaaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463736; x=1799068536;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gl5tDoZ3GOWfhO9+1Jf2a+zn4egYTZBQRm3yuTk2mAg=;
        b=qTEfbvmhPxFJSi4uCG52M+dBNXxkVWGgF04RLOXg1M5f6uwwP0qcKm9ofuBdtICp8y
         P7Wu1C3ssnlacI0nwfFPP3AZ5CuM+PcrlyjrTk6WTKCNUKvtKWygwb7GtN5ZOUPbjFWN
         RH/QEZzfKHHt/dJLNuZgPvsFU2cn8wydpbFHVBE8zE+WuS3795dlSf52q89RMP4SWv2g
         /9uiYxIw9VCpTnfq/loOhmCmEASzkbzVEZFrw9eCHZ20cw48EOqTnZ7YApB36xzA0y6D
         i/DXLwl6ltL08dXeyhqJRH8PB4lo+WW05+6JLb1dvHT1bWGQ//Bj8XUR80CHA54drB2a
         mbDg==
X-Forwarded-Encrypted: i=1; AL+hErEg9xWlT1yQwOJ670DC4KYXFg/o2Mte/BBTGSs6BdxFLvyEWKQxsHJvkqec+US5p1b1QWCvkVZsIrFHaas=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVahv+0dn65EVaMLEaCZBXk75MUfkN8YrIU9cT1FFfvfpOOZXa
	VAqkU2YPvrHDpinxsFDNtizrE1OHRu55pWQRdAxAC/KrkmFoNilFetBD83Ae97Wheg==
X-Gm-Gg: AZFdTZfQVDpn5Jrg9jAS8tTGk1dgODWikJvawR3uWqXH11bKlKPW3d34UiHwC/NC9Lq
	syekpYyQIqSiyGHnzKlJZ/Gcy3CRBGFlLHsk1w2D66gaQC+17SerCu3M3Jycsa6SkNY9suLtLVQ
	13kwncbFlAFwfCwQkfjNyeu+6t8MhQ++gsPvQnwbvx1eeyXTs3xo2jUBxS+kvWM7BaHXRytvpAO
	LkvFftNvZGy5HeKXD5KCWJBUNoNkjIbjZx/f9F3JHduHNWdE1tdi4MtOcvzV0rXahgZXPu7xWps
	FPMnH+l2MyKnJu9H+2vqBMm1dWdbZOhAnDl06+TtAu+Hmtqyh2tI8mpJ2UQI+McYuxCQ6l8/Ev/
	TKGb0cj8qWCy/BOu3wYwmNdzl0XiLQkcs9ygozCTFNNCPwanj7lfHFw8TVXa2axbOCXJ3RlOxa9
	oZUt4VuaniXsPFg5IQUTI6M4wOXbD+Ox3pJT+dV3ebDYIUnur+nszWFj6qSHa2j8PkJ0OpWgW14
	FI+CtcmQyweEKa2ZBsITA27Zej/3yIZguG//s5dhGm65nofvN9Gr3MxTQb2gXE7We5oUlJ4P8qD
	DYR8yr4tKxpE9+85Vlz3lwce6lkaJDXNjbIVxwlvIp9gBka5W9znvI3B5Lmz30DqkliZ2HSBNhW
	PlyprL9dDQVwtAL3qYzoBdrBnhIAvj0kw3qZAOtRnl8Jx09t4yTukslxFTu1noNbGvAOHVWcI47
	/ErCCjnwTRC+C7gd0gOCEjsX1NeInjk/lUdLxJtsrsi1mTn4HYa0SAjWxgr34BVpNdQkqJgc507
	eayv2q7Z/N7MsQRC6mgWkf+YtSiTq73rx8heK2VLnDOXtxhfkTSYbwgQjhpF+b4dVrTUbCbAgF+
	HxrRqIJFdmH0Br0peuE1csLg8KBLU1z2WzdBdn6OhwaJiFQJNad3P8RFXVMSw5g=
X-Received: by 2002:a17:907:9413:b0:c59:90ca:8a65 with SMTP id a640c23a62f3a-c59ea801c58mr1005529266b.12.1798463735919;
        Mon, 28 Dec 2026 05:15:35 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:35 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Sven Eckelmann <sven@narfation.org>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	John Crispin <john@phrozen.org>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Wei Zhang <wei.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next 02/12] wifi: ath12k: keep the TX power over a restart
Date: Mon, 28 Dec 2026 14:15:22 +0100
Message-ID: <d2bdf363eb451508f58a431a698801bea49d4cd9.1798033252.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798033252.git.julius@bairaktaris.de>
References: <cover.1798033252.git.julius@bairaktaris.de>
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

The driver sends the TX power of the radio only when it differs from
the value it sent last. After a firmware restart the firmware is back
at its maximum, but the driver still has the old value and skips the
command when mac80211 adds the interfaces again. The radio then
transmits at the maximum the channel allows, whatever user space has
set.

Forget the value whenever the radio starts.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d8..1186379ee09a8 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -1041,8 +1041,6 @@ static void ath12k_pdev_caps_update(struct ath12k *ar)
 	 */
 	ar->min_tx_power = 0;
 
-	ar->txpower_limit_2g = ar->max_tx_power;
-	ar->txpower_limit_5g = ar->max_tx_power;
 	ar->txpower_scale = WMI_HOST_TP_SCALE_MAX;
 }
 
@@ -10026,6 +10024,8 @@ static int ath12k_mac_start(struct ath12k *ar)
 		goto err;
 	}
 
+	ar->txpower_limit_2g = 0;
+	ar->txpower_limit_5g = 0;
 	ar->num_started_vdevs = 0;
 	ar->num_created_vdevs = 0;
 	ar->num_peers = 0;
-- 
2.53.0

