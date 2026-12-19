Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660005;
	b=hkXXYNutE/ebAMpH/v64aK9CStDPRfUX7IGjrmznT1dxT/S4yeSUcvcEqdJ4jYr+nRRV
	 7Kimaw7LoIODTU6TwiBhHIighzBUfVO9h49Bhizg7JI5/+fjUjKYjGsunPo7H7zR7tmol
	 ZiVKDlMEXZpIntfMWPGhDtnCas9nlql0FslYyGO3fHBE+upuSS0KG5MYldcp8P3w5YP0G
	 UUJskjQIS/ro3Yg81dJWETWEc+2cvpDAD76gGtPbFKgjaPcG+jD4byXILdn0/Q3wC/07g
	 A12tLd7UABDJGLBzEQT36Bv5l2tyQqqMDAQy5GtpYGQbDrKOcgEJD3JS4dY/qins4RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kSPNO8Jfh/qYCYw4zYAsa+Q5MhEea1nps68gmaSgi7k=;
	b=C5EZjyY96/eQTYYcfle51tue+/huxLuz/15pgx30Co4g+TooLj4WraB68HAMPrLZFAkL
	 B7wPMJfvxBXJWWAF6USo8HsMNueiTpysSh9O9bRuPtT2NpOdGXIafzj++2tjWkIxcdX46
	 V9AjNoI4nradc+6nn0nACsoHbeKOmVqxHB9Sn0biBd/VUykaA1Rmeuep5MsRguNLQoCib
	 pmQp3BsQoKM13NS9A2cGRy9TZycqr+IohGlc+FbAZCd5b5eT0BWPg35T/vp07ToFNeQTq
	 w4o19uYvggsD5iG6ZJ5o7DqcPwwstsr994UJL06hEWSEiCfGDEtDY3nDPqGjqAkJIiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=htCskmzT;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B4F606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:00:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3B4F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=htCskmzT
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5990c7b0cdso99314666b.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:00:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660003; x=1798264803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kSPNO8Jfh/qYCYw4zYAsa+Q5MhEea1nps68gmaSgi7k=;
        b=htCskmzT7gzwGCzWavWF/8/vgR3Ozsw20kBoACSgH5VY3lkie5fPamPl/il/Hzsb7o
         u7t04r6+88JWzRZ8VbY6tDID1aLQu9kKxscAiEYuD9xsGk7punSmJkmV9VKDzivdsjdQ
         mSZ0TAau3sWzZ2R63l8XfLz2kChnq11VBG672FkrvrSP9AWCgRoXqBkIgOg2ByjSwz3J
         vRwZO/euohtYC5cpG3Lkg6mE3H0KJwr0vd947gAtBTUhVKfVOc0WTTrQ0oN0/vA6FEzg
         3HvFc0B64X8reCBjW5dJUqye5pj5RyIJNkL/Upn7vDcax6JTAV650IGWlVSV9jY5g7pt
         9tZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660003; x=1798264803;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kSPNO8Jfh/qYCYw4zYAsa+Q5MhEea1nps68gmaSgi7k=;
        b=GBaSa/SwAmhh+gpI7rd6tcDjj9QW4pYmgzRdSQWz9KdSd6z6vw69+o36WF5dD/a0a4
         yIgaw5z49hHcjfx5GFERN4NlqLb4aL2clBKc2+9fj6iBh3JDuCwZ5aHjKLeaOUsNYh2U
         MY/OkF9P09yLSzazsGjx1KNvf/2pYXvOQBlVgU4Pal+37VlvsL7i3N3vcVJlnGd2zXFw
         pt/hWkhadOef3NzYMdbKyZjDX36/DGBmXUS1ES8CpKgwGvvAscza7QN36zvsd2obBZ1T
         /7gs+JVBCkAt3dIagwfhUpYqGQTFAWI5/ESOX+mPDglzKfRPY7gTBHG64NeXpT1ZhHR7
         owHQ==
X-Forwarded-Encrypted: i=1; AL+hErE8l/Hx5/9aghsWrTNONFvB4HKlNICz+bZCF/00LfAlWtWkgLM6jpYkyJ2sUQt2pkfiDlxIgROH5RutWLI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHK7kRHa6ug1NNgVfmIIjHTLFUymvUlgvL/JHD59BVrC7ALHqSZ
	DfzGQXD0qPEFOCbstUcBO9yjfGPx8lN78cStuiIjS+q31N7f7s6pV3qxJJ7TUjQAvg==
X-Gm-Gg: AZFdTZcnad1D/gw60KXCYy3cYYaHMuAIa0OZ4qKBh4vCvPNdoXLRd6BJxWon99rPZHM
	wVHmHeEd/yppOclpIvIqKeq44CUKymDNlZpmI2QsQefdQHzsAi/oA2hYkhyhPSGKxr0PAXeMMxr
	3IT6Hmwk+MB0L3980hxPTw+m1zrhqR7SANhE+ek4vSk3yZAwZopQgn9sftcpebtpjQq1+wb5IZd
	q5tV/W40v7ERqXG2x8u3lwgRoq2SrFKLfA0OdKGlB3/GKn8+Sb/74Qgovnw6+VRQK1JVr/BkLdS
	eAq8XzooPohke2I6MCVCj3l6HwhiacxL2/oEwU/jQ7mmwOyvcHD15fqpYGFe44X73vWuTqTbwkf
	NLnmcLQ4o1y9fpff0gtZNwDgsLrXa/sC4s7U6PKb/8IbVvgRnHZyXAhNTusC+aBluMjUsCp2l5R
	q/rloiAeIr3cRKzVqcdXzp0pLT5ja7xQn7LwPxpgFLCisiH204ARlYxsIyKcSSuYTJhFprGL156
	l5uieaSt5WMVXta8HwGuwaA0QKHbDZvVUUyT3ASpr20JmqPAm7kXRy7t1ZZCnAnNpwXCtOJzumX
	X8X9zAQ0SF3BCTb8gHcp5Cgc3hND93ZCsj0RBcuIDtW05yMtw4VVObQAd0svxmWfSnGzrtcL9TK
	uT6JpW9lDQ+zJrMIrYtc5G462YIJmbejz8MGXxnGvmCsvxbjiTGwPGQYI+ajSWXhTlpr7YZWV2C
	o9U1RZWLZX2vnOVordOr7SJrzMMDv9K/k/YQdW4xG1zQWwYpKXG8vANUS6S2hLXEMs9vVDAQc+O
	K9ug2K3WKAYf4EfixzOMV/CviL4HzyFMnEi7nnlidyszr6GuknejYpt5ZT9Ow76sfN5t8A2Hll0
	AWT0xgU+UeODWgwKTb32bU8HOnIhfoRGXw==
X-Received: by 2002:a17:907:2d22:b0:c54:9fc0:dfdc with SMTP id a640c23a62f3a-c599c6595b6mr31628366b.16.1797660003160;
        Fri, 18 Dec 2026 22:00:03 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.22.00.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:02 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	lkp@intel.com,
	Harshitha Prem <harshitha.prem@oss.qualcomm.com>,
	Harsh Kumar Bijlani <harsh.bijlani@oss.qualcomm.com>,
	Ripan Deuri <quic_rdeuri@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>
Subject: [PATCH ath-next v2 03/15] wifi: ath11k: stop the RX replenish retry timer in the CE cleanup
Date: Sat, 19 Dec 2026 06:59:44 +0100
Message-ID: <20261219055956.3803827-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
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

ath11k_ce_rx_post_buf() and ath11k_ce_recv_process_cb() arm
rx_replenish_retry when a receive buffer cannot be allocated or DMA
mapped for a CE pipe, and the timer posts again from
ath11k_ce_rx_post_buf(). ath11k_ahb_stop() deletes the timer before
ath11k_ce_cleanup_pipes(), but ath11k_pcic_stop(), the hif stop of PCI
devices and of WCN6750, and ath11k_core_reconfigure_on_crash() do not.
A timer armed before either then maps and posts new receive buffers to
the rings that ath11k_ce_rx_pipe_cleanup() empties without the ce_lock
the timer posts under, and on PCI removal it can fire after
ath11k_core_free() has freed the ath11k_base that holds it.

Delete the timer in ath11k_ce_cleanup_pipes(), for all three callers,
instead of in ath11k_ahb_stop() alone.

Fixes: 7f4beda2ba03 ("ath11k: pci: add HAL, CE and core initialisation")
Fixes: d455e805de70 ("wifi: ath11k: rearrange IRQ enable/disable in reset path")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: Fixes now 7f4beda2ba03 and d455e805de70, as ath11k_ahb_stop()
    deleted the timer from the start (Sashiko). No code change.

 drivers/net/wireless/ath/ath11k/ahb.c | 1 -
 drivers/net/wireless/ath/ath11k/ce.c  | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/ahb.c b/drivers/net/wireless/ath/ath11k/ahb.c
index 39505072072c4..ee4a30a66e3df 100644
--- a/drivers/net/wireless/ath/ath11k/ahb.c
+++ b/drivers/net/wireless/ath/ath11k/ahb.c
@@ -402,7 +402,6 @@ static void ath11k_ahb_ce_irq_disable_sync(struct ath11k_base *ab)
 static void ath11k_ahb_stop(struct ath11k_base *ab)
 {
 	ath11k_ahb_ce_irq_disable_sync(ab);
-	timer_delete_sync(&ab->rx_replenish_retry);
 	ath11k_ce_cleanup_pipes(ab);
 }
 
diff --git a/drivers/net/wireless/ath/ath11k/ce.c b/drivers/net/wireless/ath/ath11k/ce.c
index 1e08b0970b148..c0655a55a8261 100644
--- a/drivers/net/wireless/ath/ath11k/ce.c
+++ b/drivers/net/wireless/ath/ath11k/ce.c
@@ -866,6 +866,7 @@ void ath11k_ce_cleanup_pipes(struct ath11k_base *ab)
 	struct ath11k_ce_pipe *pipe;
 	int pipe_num;
 
+	timer_delete_sync(&ab->rx_replenish_retry);
 	ath11k_ce_stop_shadow_timers(ab);
 
 	for (pipe_num = 0; pipe_num < ab->hw_params.ce_count; pipe_num++) {
-- 
2.53.0

