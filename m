Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634841;
	b=yn4mg0WcEGTUvjEQjDOA5K89K9hOGXhfbbQz5lRPTZsCYB96l0T1+OFJ9kjfCYcZUE/s
	 yOODZ+jmbA5lmDHt+E8DFwP25nTYigmS4KNnVJDZgzybfrZfex0TuJJp/AkFdz4PX0Krf
	 +BHv8Yl+586gE7A8LClbIRKP9XNWjmyJSaUXCIB2VCv2FyPphSYHHoegV5DUXQi/gbeLt
	 uMTios5OEOMVK1KEFglNYiR1hLHVhs3kiS+wCHr+7q5luH7DXgD6my+vUPBsz3+TMIErP
	 jXKN3lWTV5h0qPxUZyoiKsaIcnvNuF5lRtbiOhlrakdmsMW0lzyHMyJ/S1A0UPin1Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=GeTBFmrN/w221+nMifJmUy9Mu1VS3j9EAAufC92LQpw=;
	b=1pLCuwwTlSau4aVMJSARkIfWdFc5fCTOuwoCWVjmkD1nwlDQPLLMTnuSSbpuxt2FY8HP
	 XD5PgHDgfupwgxmtEerzAwoP5u7BFMWMp9BU3241vPNGS23RcHcWgix0k36/BWwZDwICZ
	 MJnAzMUwO4FgdfCLU99qMRTBcWfABEpyXxiIpP3LAV5fvybn4nNXtAoWRddneXMb5v9a9
	 qR51Rg+mgX0zM3kbFGy/leE1GuJUwOCHg6DQj0jP6/GomQdCU4pMgTLr2QuOphwDHFVUP
	 +CsQNTiFhGKeT/oxAy2S30oDQBbT4fig21eMzqKHZghez4hZ/YMyZND0wQTzvmbyW6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=GEvooRLB;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B89F5606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 12:47:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B89F5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=GEvooRLB
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f15bc78cabso2711546f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 04:47:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1798634839; x=1799239639; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GeTBFmrN/w221+nMifJmUy9Mu1VS3j9EAAufC92LQpw=;
        b=GEvooRLB1u5siD3+JtoIEhCELUdrk2o3wzSs6GlEhWJgP2RtHSFwS6CpngxElIQMkg
         3AU5hAAHTrxuXd0DG3Mm9GPBdPM2pAtwgfW7nQIDrV2wu6iB16eIqOyrrLWUuwHwPzcS
         +iNG1QYMij4BREGF5WU7V4MidFusWoK6z5bLa0N6ycsWwvmV90HxlNVztvnDCvrv61ak
         dEzSND7pXG8gAea+XWfR+0W8orYYY+sbaPUL875d3vAIkRi0JScAUJxdsPWHleNndgZn
         gk7XUoNMBEYmvR5UwVFLiLTgAULMtKql68O0ZNSVIfXGGA30tMH5V54dA1hOM84gRocJ
         wOtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798634839; x=1799239639;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GeTBFmrN/w221+nMifJmUy9Mu1VS3j9EAAufC92LQpw=;
        b=U7kMzklY5+PwHVvMpT72YcND3ZWOMpp1W31bjEM8nXBy7i0t+nE0SpENq+mHvsm0f5
         bLGif5Ee+mC9VqJo0o6AcBxmB+aGprVrjGE3Gaab6JjaBB9VwqiK1BCeRYTUi7Ah0wwV
         5vQdhxf75h6H4Dr59unB8LBvQ/IKt/c5b3zU1RdCugxKbcol9av7fQqa0A0u59E7pzwT
         WQ6d4cesFZzI1otdF5RrlDvZ8fBTDQQZK5Oetzs3VJpw3J3kit2RDcM3wWmQ67oQlrze
         h8zIlZc/TjDL5hg5P4Mv4Xf4osFjx8zkd68MPXeQnY8TkNkji++GoRU/AUua5THzWrgY
         2lCQ==
X-Forwarded-Encrypted: i=1; AL+hErF9+RrnVV0x1wq3xGPGsgRF1bhVlGvo76Jotc0lXJ+MnD/WT8ROcwtYbimmmHfFu65PmjXFZfP92FCc5Wc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWRWSs9YIszSZq+cGKsw5PIyTiuUekvyU+Qjr2PKOpiBVichb6
	bKHPqWgFJlpAWXz4sLztUVzlzWV0ByjDJ7D6EY8jZUXXm6KDSwrxWmdcm4nI6VLYP1A=
X-Gm-Gg: AZFdTZe+gGsYGZWrdleccJnB681ZZZu6jNbvfDX1uEG6k2pB41cnYL28XoPdoHFcunn
	q/kHC4ISVayCTsEhnTOfNtGYhNPf+uMwkouRlLu5YgO80g4nFwOFDeKfWTCZ2JbcRHfYWN2ixcn
	gZelF8pkYhotTu+FPfksgcMsx80nToav9ih0i3rW02FahfYEkt1NA/pymqgUs+mrY+C6Gy0HnEa
	/+eKDFy1o7kbeHvapxIrx+MJ/QIM7q6VYWKSHrweMJDpYOIpUoLJNo67VqhHfnAyMd8Ey13JfXR
	BYokAuGnP2Q/euAWFqQRZAAXJkTlxi9H4h0LjNyMGqCzL59SYb//r38m7tri+qrpUL5FsDq5yH1
	Ak7IZvLJ77CgQRTk/t43iuj5qgBJvV4U5RyVXKIl9Ng/LtNQeXlcnOj2gRfeOdCtKEkNXK8dp0s
	Py5/xX3zpcTqd0cYuRiDJ9Am5vKw1kNkLOspNKwEv+jK+klUcukaU6kzYZnGQhYP5eTbLb9ZaB9
	oAAFqQnc/lK/1Ba4h7OyPlVbkyISBohkZl2w2H0AK78KvTr2E2Qouwwcq4CGginEHhxdd/lj8Cs
	N36wKvjfFInEhNERsRwUnNEpRQgOu1VKYBJja2FmF+g5/uxh4gGDo6x5152nXA==
X-Received: by 2002:a05:6000:2507:b0:4f1:6f23:28d with SMTP id ffacd0b85a97d-4f16f2303c8mr12416639f8f.5.1798634838919;
        Wed, 30 Dec 2026 04:47:18 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm53949296f8f.13.2026.12.30.04.47.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:47:18 -0800 (PST)
Date: Wed, 30 Dec 2026 15:47:15 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Dave Stevenson <dave.stevenson@raspberrypi.com>
Cc: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Kieran Bingham <kieran.bingham@ideasonboard.com>,
	Juerg Haefliger <juerg.haefliger@canonical.com>,
	Dom Cobley <popcornmix@gmail.com>, linux-kernel@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] platform/raspberrypi: vc-sm-cma: fix error checking for
 kthread_create()
Message-ID: <azT9Uymkkv3X-TzW@stanley.mountain>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The kthread_create() function returns error pointers on failure.  It
never returns NULL.  Fix the check so that we don't pass an error
pointer to set_user_nice() and wake_up_process().

Fixes: b67867ec7ed5 ("platform/raspberrypi: Add VideoCore shared memory support")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c b/drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c
index 77a9b81de8e16..25564bdd4f1a2 100644
--- a/drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c
+++ b/drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c
@@ -349,7 +349,7 @@ struct sm_instance *vc_sm_cma_vchi_init(struct vchiq_instance *vchiq_instance,
 	/* Create the thread which takes care of all io to/from videocore. */
 	instance->io_thread = kthread_create(&vc_sm_cma_vchi_videocore_io,
 					     (void *)instance, "vc-sm-cma-io");
-	if (!instance->io_thread) {
+	if (IS_ERR(instance->io_thread)) {
 		dev_err(vchiq_instance->state->dev,
 			"%s: failed to create SMIO thread", __func__);
 
-- 
2.55.0

