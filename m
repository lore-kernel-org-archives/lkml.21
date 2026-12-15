Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375352;
	b=GA4qbNpvCFkOWV+rMXTfusjeIkc+17e4vFpVptbatllzYrCfhcVSDUuTGXo8Lm1I5kpd
	 3x7vUaCfbThYLDyIaCbn8D+q1IWBs8ib9JWIXGlMcHz8dP50SSZNmhWFDHurvaijKPCVr
	 KhTvQGJyPGB1k3sUslLnb9QLNGrOWDR/+swiJgS+1w3/aux5nxst8dZKGagNDfTmux2Pv
	 2QTbjUeldw7Z797EXsLGt1RtlvR3b5jSSaW17YF+GXO2knEeC6tBrhHYZ7IUmsiJLxscm
	 5ldYjFEwtFMXgrUXew487IRd08RDECJx7HIyurRbulktig9LN5JSAzOum3v3EaFSu0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=he/ugDU0FWSagobQ5xLsKSAwKwN1rm8DdrUwrlnzY+I=;
	b=SOy37vmeM0ftiZGeqqnFQ3y4tnYwlNtfWkCq+u/v/kCsK9RTxZnSInf9EK+Ja6uf0E7G
	 p+8N6l2MoBnnrknyv5sRqR5eGoZETdrtf49/JRPc5CQ2YDkS9vttl8AyMCOXJXUY+gEAp
	 1X46oGConxrv9hV7T4CL0YLAzKAAwdu32ztWvBR5ihAydJrouznVCL4O8dWcvkOLt17t9
	 yaK9iG7sD5nS2UOTReztDw1FgD2wkfOHeHloAqOseCWxF0SjZUD9b9C+EkN2T1ysu8ipB
	 BgDx2p2ZiyN/eWYJsj9bK37RzYbBPE2KNMW33JAdMf0vfjLiwWkw7e7RFliyOCY2+bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C2qkeksL;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0701A606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:55:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0701A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C2qkeksL
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-51f2e9e6987so1126641b6e.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:55:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797375351; x=1797980151; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=he/ugDU0FWSagobQ5xLsKSAwKwN1rm8DdrUwrlnzY+I=;
        b=C2qkeksLd7dU53p5wpbRlVOpe4m2xWfDV1UiE+Tela+sm3+OZXLacDVgX3w5GZYPE8
         8X0NJSeRFwk81q0MYoVjJgqd2B5kybD/uYbJFR/9mlSipLGloVRgESsebZH3T6qer3bX
         m2I1BaKtQPvav6HFZoYD14Ad0aqsmCHg07Paq+TZs9ZkSmZnKaTG3aFaD5sE49ua1X0B
         Sq3yy7KsiaWXPZkGP8Ytyfb9j0DYZA9aLq1NHNVUafgTK3jTtm4Mubf5MCkOAxPBqZqM
         vlA4wxg1vkCSx3GiIxvZphObdrz8ZE6kwGmXEKzAvV9bhZu3T9SQlmfiY0SZG1BYc6ph
         JtRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375351; x=1797980151;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=he/ugDU0FWSagobQ5xLsKSAwKwN1rm8DdrUwrlnzY+I=;
        b=w3+SR3ynJhqcFaN3/+6OrZJU1w4RiTOFm5FBBs3nXnPXunqs1YRFj2g1jWu3pHdKdN
         qm0hVxQNsR+ohvEeJZNRQR/s/tqWA6TVvyKXK5BI6v8LOPYn4I9LEIOwWh0aenpp+3DV
         qsuQoPnbXqdgAwAZI+ZiyTjKp8lZpchHNDC+q2Efc0dsd71GkX4S55utwRDJSKv0FBPf
         z3Xg5bTjuJ0rawyjmFZapBLNbblPewnPZOdvjPbbAeyM50c1ZRIAUz4cfgpfelJiXnUj
         /oHXHXd2fqApNwJ+S9zCkAGN3/Emy5GCGFbsgbD5MzvZuIDJGg4za0J37Sd1yGhkOt++
         SbUA==
X-Forwarded-Encrypted: i=1; AL+hErE5rs0JnSG7ryfKdbNxOvDQZT1vn49EeLuNqIfiL9rxB1xJDeqcuKHsN2l5nqh9viKnzBa36l23LTc3QDI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9rZqMST63nZl/zgCkTJgFK2TlHUak1l5oz8YIGRer1BYOIWrL
	01CH81XJg4qyNcueoLtnqTVUau9ByCkABq3CYMwGLvkiRZfyyHhaGBj+
X-Gm-Gg: AZFdTZcYqC3o51MuE64KYUP6+DcNCUl5Sqcun93Wgt2zg/1Sz28iUiJ4sG2yIU5r2CZ
	seNefhj20T8QuPg4PQdMJg5dwYpikF61Wi+CML3eGAWYs+DcCU/BPW87kSN+TOV2StE+o3CXcXl
	7l804NZkzwaVS5U0zLAHqXNbdsyn5+EoCqMjuPAdDcjAIwnuI6a7let715QKLSyn3vHSMNydwMj
	rZEjUlz50vMJiPATrsu0egKN2EJj4uwvx3kN1c2ho8cfebdSIAN/kWTwu+GcUTcw/NzGFeGISUv
	z4kxaEqImp8KZU+qwW9WGKfBWbOWm+sslYb+NT4qcwV46GLiU/rvR290h7FEe0nA6mVu8QjIPQV
	CzJgt0GmZ6wQ/5Z74Fde1RLySec3IymK5EZfyEC4/Woe6h0wCNf++PrNcKYrektPesYJSH5mZeK
	6IEXTMF4WwR4Np3iAmsfDsWW4D2UpTT90NrGZ5GwmyvHjI24MqihQKyiWPK88Ssr0lzlfxwbNH1
	PpTaxor3kPEuOD6OAWbFTtDfDsKMVvnpo4gDtllmMIqzuvmZI4iuXYzbpj75twKC0FZYKZBaY/t
	NDc5JYlfJVHzKfAYKX4/WMO8plHaXDDKuAPxqV/r++1nwbepLDrClvPVz1aUVU5EsXfU5BHZMxM
	QPDs/X7cCJuhefxmezL8Qnnm/Nft21W7g2MCyp/ZIFYuo5QL3O7oYQD1lEGkhKoeN36SGbrX19R
	SbLLN9l6pl+TorQ01HWtrmbcWjl77AXIo+75PZdgQHg43s3LQ9z0/Px1r3/noDPdEq2s/W53ARl
	GOsyM8VmSLqSmDbzuQgyfsBCJQ=
X-Received: by 2002:a05:6808:c121:b0:4a4:64b0:bf5e with SMTP id 5614622812f47-5824280957fmr196492b6e.2.1797375351027;
        Tue, 15 Dec 2026 14:55:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e8e067sm2411302b6e.11.2026.12.15.14.55.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:55:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 15:55:40 -0700
Subject: [PATCH v4 1/8] dmaengine: virt-dma: share callback-safe descriptor
 retirement
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-1-e71a5e5a8994@gmail.com>
References: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
In-Reply-To: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

A cyclic callback can retain its descriptor after the tasklet drops the
virtual-channel lock. Collecting and freeing that descriptor during
atomic termination does not wait for the callback, and clearing
vc->cyclic alone only cancels a callback which has not started.

Add vchan_terminate_engine_owned_descriptors() to clear a pending
cyclic callback and collect submitted, issued and completed
descriptors. Retain the active cyclic descriptor until synchronization
drains callbacks, while returning the other collected descriptors for
immediate reclamation. The tasklet remains responsible for descriptors
it has already detached.

Leave prepared descriptors on desc_allocated: the client still owns
them and may submit them after terminating earlier work. Freeing
channel resources, unlike termination, still releases these
descriptors.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/virt-dma.h | 28 +++++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/virt-dma.h b/drivers/dma/virt-dma.h
index abf2ae737c30..6fbee63d0e16 100644
--- a/drivers/dma/virt-dma.h
+++ b/drivers/dma/virt-dma.h
@@ -163,6 +163,32 @@ static inline void vchan_terminate_vdesc(struct virt_dma_desc *vd)
 		vc->cyclic = NULL;
 }
 
+/**
+ * vchan_terminate_engine_owned_descriptors - retire work until callbacks drain
+ * @vc: virtual channel to terminate
+ * @retained: active descriptor which may still be used by a callback
+ * @head: receives descriptors which can be freed immediately
+ *
+ * The caller must hold vc.lock and prevent further callback publication.
+ * Submitted, issued and completed descriptors are moved to @head, except for
+ * @retained, which stays on desc_terminated until vchan_synchronize() drains
+ * callbacks. The caller may free @head after dropping vc.lock. Prepared
+ * descriptors remain available for submission. The completion tasklet owns
+ * descriptors it already detached.
+ */
+static inline void vchan_terminate_engine_owned_descriptors(struct virt_dma_chan *vc,
+		struct virt_dma_desc *retained, struct list_head *head)
+{
+	lockdep_assert_held(&vc->lock);
+
+	vc->cyclic = NULL;
+	list_splice_tail_init(&vc->desc_submitted, head);
+	list_splice_tail_init(&vc->desc_issued, head);
+	list_splice_tail_init(&vc->desc_completed, head);
+	if (retained)
+		list_move_tail(&retained->node, &vc->desc_terminated);
+}
+
 /**
  * vchan_next_desc - peek at the next descriptor to be processed
  * @vc: virtual channel to obtain descriptor from
@@ -232,7 +258,7 @@ static inline const char *vchan_chan_name(struct virt_dma_chan *vc)
  * Makes sure that all scheduled or active callbacks have finished running. For
  * proper operation the caller has to ensure that no new callbacks are scheduled
  * after the invocation of this function started.
- * Free up the terminated cyclic descriptor to prevent memory leakage.
+ * Free or recycle terminated descriptors after their callbacks have drained.
  */
 static inline void vchan_synchronize(struct virt_dma_chan *vc)
 {

-- 
2.53.0

