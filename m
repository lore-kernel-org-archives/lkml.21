Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114394;
	b=sGaWuWwRxGpwOonzVcWlARl/mSEr5IE7SfE6I0Zz4WXNLkhXgsAoNyGv8Zf9HKt1avuE
	 4aT5+OCKEA8X0nlhOHcdz4vLoTTJrgSKSw0EeT9fMpAHcl9kjycgkWJSCGLAuaz7xyGsr
	 3ujTM7LVX40zBZqqJ+VK39jxtcbJN8zODrLscTNYMmIsqvsYTHp7f467Ny2rtBHukRJjK
	 b+y9+Dcd/bblecazsGCWSMwwVUQvGduW2wPB/Vn8WfXtOra8iWvgYEQoeYrHOvhNXLq4T
	 bPRXdfkSltW7s/NxpUH80vWLZ5ujVx9CswioO8tkfLdJu/LoKYwFyoRG24mt3NflR3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yzahmLYKgkwq+duYqfMrghrI4A/qw4RHAelUpEtnr9A=;
	b=iVH/jtsa6pjvJ+cnICrbff4qP5hdgiXMZ94AAp1Hfyz25A9Gp+YxRHBcB47zuCRT3574
	 B6J249rjfyJbMAcQ7n8Ayhwi23QS3mxcTgz5aKXY7x8uOM/t3w+h6BYafN/iJMkXnZVxF
	 AmC7mUJsx87o2lx6bquOdWhQj0JkDJKFRxznpL0oCHywTwdQk4L321XunZhBPSACx50vB
	 dfGjI/ikrnzXOymbly2ajgsFVy/rJyhtMeCUv2asZ55TCeBFqMktRDEn4lKx2ACJe5hjV
	 Bfw7b2MmFaIIwq5+043NKG5vmTyKJGiRkfiEQWqD5S0v4SXQMbc4hjKeggnf1gHz5Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iQvplWGt;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5437C60A2605
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5437C60A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iQvplWGt
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4aa5833c263so11038891f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114393; x=1796719193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yzahmLYKgkwq+duYqfMrghrI4A/qw4RHAelUpEtnr9A=;
        b=iQvplWGt4OPSOZyXpjY6hEg//Z9kBdMKNc0/UPKvUxTQ4eqZRSsDRLWDau4fUX69+n
         uwghIDIwPECwFyEFBm4vTy6CSUrI4fRmsWV9+dkqcyIX9XowVWaXKScOv8hryCqgHtgr
         MvAryx4oDlRqgG3619KKXphObC775rLWhagQk9Y5LY2yOmoiPIqu0nk1jxV68F2a/jFG
         /PMj170ugBSv/qkSd0lL3dXRCFJEx/gJ78PasNl6XnZRW0Y7MhrEyopfMi/FXQbAIxg2
         i3mgclV7vtfERhjOsPV0JRbChVfgZm/Q1kkf0kj1tiM5UWA/UHrs7Q7GGxgoi9B5I+BG
         /uzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114393; x=1796719193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yzahmLYKgkwq+duYqfMrghrI4A/qw4RHAelUpEtnr9A=;
        b=EsLFnNTqbEk+3muYeOtF1EQpTvcAzlJvwLOa8PWWT1sLjD22DPgsu6iyjNJ6IXSaaL
         IKJ5eXmL2XwTaecV4L/4Pzz2mRXOrVQyRUrWxTkvs1tkpQAOIBJy9t6vG6P9PKhhhNAD
         +42KsR3+XUGv0D6htaJoaBuxnqH7gU79i2k85usy89560oNYlviiLqTtf/CRLVneXiLs
         EX3+D4NsSci3XDosSFN2laLqkKAyYtY1M5gG0TytimHnXBrAsYO6A1ZHGZmom0Pm3IEF
         YqC4LPOtMx6rOvue1bS6Mx0NF+ZGj3q317ev+Cpvil9nf8deP5pw1ws2gshayOSJbL4H
         dV+A==
X-Forwarded-Encrypted: i=1; AL+hErFdfH/oD8XIyRpEOntU2+Bztv3OvbWo5WyWwOS8FgN7SwQ3EU/FT55fd1GEnQ7Qaftn154yv5VzTXOGrpE=@vger.kernel.org
X-Gm-Message-State: APuU4Z891e4lkYb7OlrZr73AVgPYWgxjnZ3AKnPy/GrINfteETknwfn8
	3e75WCRqMxGA7qpCeNN1RavNcbYaGt1E0xw95LNjGkQXBVD3+jxruK87PaoEdlDQEDamCmY5uZT
	5ZjW1VyI=
X-Gm-Gg: AZFdTZfTsQes3sAdP1g9u38fL4eBts44Ih3HJODRWRLCDdkG7P/RSSpMeRhPTfmFUUl
	bmVVuV149vmz+2e+PG2pbyIbp1V8GUDgQMe8RonErMf9iqBGUxKC81lOxjwk+eqVBcBe/p7KGhP
	nNqAe0prmKmaCzcm8gftf8tXXke9Q+pCWvm6htGJJlacYX8RRFR3DT/pbrFLMnHKJF7iKXIPwgy
	t07xfC7r4ssfHQV9fXcqcSj85pWampqXEaqVzyek1te84Q7cOCH++yqIJJdoNJQFjxJCO8UrDSx
	ufgbd1BAo1XjmpudlbbpRd8HyE5RKEL2zzAsGyZODZHl4nl0W/aATpvsokdIpe9CNABGYA6DpAK
	qnGH8/Nlf3JnKSOxG3nXY4DswDU1fnm+P1VFE1Vai9JM8GDkS0nMN995yYsk9WyxlC1+DqwqPK5
	6u2dAURZ+jh5+KdUjGs455QVLSqxuJ2PLJlW2k4YE53YsvNk1cYBZ1a6PWzkP2Py2kRSlZ6aBWk
	FDqLPZbojCZPpb8RhbPNELLv2mOp6FEQihWF+4d1K7FEv3jfzBQplKAA02hbbtXZv4/cmdw8bJv
	V3Zj2fyCaA3JV9jxmn81h5EsQjPPH88D30pCNsj+QN7872lTlTqIXbIuWAMJVXRBFmtLRAIdtX1
	5xIUng8+burbszTDaHxrJ4/NlgwOItGLU4fgxyW6UTVjju946AHsq4cR0vrXIVqUexc4b56exsO
	Pc/KM+ZERwsFeGvDbE8CZHU+B5iaP6MxAh1oT/xo4ttQRF9d6u09SpDXI308DhmsnUrg==
X-Received: by 2002:a05:6000:4303:b0:492:46e:d4ce with SMTP id ffacd0b85a97d-4abb2168e19mr67792691f8f.13.1796114392507;
        Tue, 01 Dec 2026 00:39:52 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm68859942f8f.1.2026.12.01.00.39.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:52 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v2 04/12] wifi: cw1200: unwind GPIO interrupt setup on error
Date: Tue,  1 Dec 2026 09:39:40 +0100
Message-ID: <20261201083948.2283803-5-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201083948.2283803-1-arthur@aheymans.xyz>
References: <20261201083948.2283803-1-arthur@aheymans.xyz>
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

If requesting the GPIO interrupt fails, the wake reference and the
card interrupt enables remain set. Drop the wake reference and restore
the original CCCR interrupt-enable byte on the error paths.

Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLAN chipsets")
Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/cw1200_sdio.c | 38 ++++++++++----------
 1 file changed, 18 insertions(+), 20 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
index 1894359ee9b4..dda201e69735 100644
--- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
+++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
@@ -143,37 +143,35 @@ static irqreturn_t cw1200_gpio_irq(int irq, void *dev_id)
 static int cw1200_request_irq(struct hwbus_priv *self)
 {
 	int ret;
-	u8 cccr;
+	int err;
+	u8 ien;
 
-	cccr = sdio_f0_readb(self->func, SDIO_CCCR_IENx, &ret);
-	if (WARN_ON(ret))
-		goto err;
-
-	/* Master interrupt enable ... */
-	cccr |= BIT(0);
-
-	/* ... for our function */
-	cccr |= BIT(self->func->num);
+	ien = sdio_f0_readb(self->func, SDIO_CCCR_IENx, &ret);
+	if (ret)
+		return ret;
 
-	sdio_f0_writeb(self->func, cccr, SDIO_CCCR_IENx, &ret);
-	if (WARN_ON(ret))
-		goto err;
+	sdio_f0_writeb(self->func, ien | BIT(0) | BIT(self->func->num),
+		       SDIO_CCCR_IENx, &ret);
+	if (ret)
+		return ret;
 
 	ret = enable_irq_wake(self->pdata->irq);
-	if (WARN_ON(ret))
-		goto err;
+	if (ret)
+		goto restore_ien;
 
 	/* Request the IRQ */
 	ret =  request_threaded_irq(self->pdata->irq, cw1200_gpio_hardirq,
 				    cw1200_gpio_irq,
 				    IRQF_TRIGGER_HIGH | IRQF_ONESHOT,
 				    "cw1200_wlan_irq", self);
-	if (WARN_ON(ret))
-		goto err;
-
-	return 0;
+	if (!ret)
+		return 0;
 
-err:
+	disable_irq_wake(self->pdata->irq);
+restore_ien:
+	sdio_f0_writeb(self->func, ien, SDIO_CCCR_IENx, &err);
+	if (err)
+		dev_warn(&self->func->dev, "cannot restore interrupt enables: %d\n", err);
 	return ret;
 }
 
-- 
2.56.0

