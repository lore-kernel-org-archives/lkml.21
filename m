Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375354;
	b=d8RjnNWHkRInYgxocljsK6HFgU4m0Q8Olh5O6AY9NGsf9XwgcURVloOvH49WjFk7MkPD
	 V45DTN4r5eO09KAoARR8Op10fkzPcJs9oFRwgPsfO7IBtzOvXaZymE+3H+do10XfHZ/zC
	 3vrrA9Jh0JxKah0PK4CyI9WHHicn4zhleGfpj9Q8Sm89bhHK3hVnw3n6ByFMUFao14eb1
	 SMYF8zo2zVCkFKz3wnlo00c5gDEJw15SMxalRosdSpCIHbjyS//QphzoFZHoUN+TTC0xV
	 Se/a4ltxCZyRD3lOOCWBzcKbQdcox1yZPZJJqhfDvv8ab//m8vqutBnTJzyCtTJTRkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
	b=5AsvjD0KK+i20HiYNRjXhcKsY7HnIXEuceAlkxTfebb81NoQ0N/37Sc3c++qkmBF8ARY
	 mFJ64utaiIyBoyqyG4+tfgGdHBSdAUnjNzN8FHEgbCaF36prV9kvkYMF87S6ZS2jocD7Q
	 Cpu7VZjfsVpxZ+gYNxpQ8pSaA2+kA9Oe+geuicCGrE9sOQSKZJ/wjJKcN4aIiAbK+UAED
	 E7kW+56qr17mSA2K041LYOnmX18XC+hSOOP98y79If88dx+R4UhcijwWVKsffVwxfDAus
	 je21KtzLsSwZTYsv1qLs3MMJw8CZrmL4tBBIbz7p31nNjhye6znVVul/PQk02btVYzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xU1McF31;
	arc=none smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7044606A684
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:55:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7044606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xU1McF31
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-53dbe9b8d6eso1042361b6e.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:55:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797375352; x=1797980152; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
        b=xU1McF31z3DAddo7Apr75FmYbNdnJ/3vfx6v1LLDHm3RLleA/HIEOrB6ynaGEPShWq
         4DMbiIbfpVevzhiYHyTmUKavCPbyV+420ZULcmI99ELB741F9RrYL58li99QfwTprI02
         hSiJxQunOi6xBjWkEAfxatgI8uBJ6i1Qpqx67h2aJ0CHaQmElxikL27Ztb/ElbAxA8jP
         QCO5/RhR1dlzlZwf4W0xDir60G6VtyrJd+WcClC0+TN/IisAwJjM9fxP7KQJSP8gNxWK
         1wXkIiUeJuLLm2Ep4rt0lzoLzEsA1Jw5kMj+P1+jgGvSugTc7wz9q7NEZ/ggsBSeHEFK
         JTYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375352; x=1797980152;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
        b=zS3z3qIcCXKA29NQSorJUVABt5MwXs7ZY27dOsnDB8IiqKGUl98stNNTqePcJ8N+a0
         OcIW2XG1tTelHUPZf23jMRJSq+KgOqw3/Xv1udVReuJ5Wl9gLqloM+ZB+XzCheJJ3Wrv
         vHbX7Y181fkxMTq8FV9baPp1P91s8ryTZ/7Cu+flZI/zn9eu+Nsfcv5wI0vH80iwjqJ7
         N1775cmiG64xLhQT2DRLOSbLr8sjeW6HxCL2Vhk9Vk6fFaAfU2YWw/UaqnqyCgCpJC+y
         8eczCQ4QIq/xUgxn2fEuWRJ4WXmAXqxtRCAhde3jijrDrxIpRF/96oWVzT+ngX8Um9AO
         zseQ==
X-Forwarded-Encrypted: i=1; AL+hErGgChIyxCcM7h2WWqEAmawKlqJtL068oF3VhnjDKj9lSsk0Nbg3dK9fi5o2FJdhgqoqKRSiYTp4gwJoupY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEC+bbjXkIDoH2qgJ77gbmJljSbJXdiK0bXpCZ38E9bP6qfnYL7
	MgSfQAcrhFDtwImpKakyFM+cW1MlLU5M1aA3qN4kQOL/xwB0oCjB9dZY
X-Gm-Gg: AZFdTZdBL4MawOXi30SEYnxy58pW+IyAFsW2zvne2IaCc0H5FUFh3WS4MLs866mQIxR
	Q7H+f2lHhBjfDuzJpSeBD24XQf/UYwKKWJpjM1qoG0u9U53sNdrl47tQi81uT23p3PIKm5Zuxs+
	NzrWIda/aKu6cSOnUtoQS68OM3X5ybsUhI1y/5pu0pv/T0cb3djE45qN8RjMNea61Cmbca1L0Wa
	PpQSzZuFuEXb7etDrWZGiTigZhSCjj+erW5S0L0+ujAoi/gaA76kz257J/QVnEQfNof19sbpIZw
	/PxpCU/apwQZOldWeL6uKSpqR/vO7PPuxw5RNMS8KoRKXVbQDzmFlRgLu1+6vXvxVv1yHnexFcw
	4zcKwBLC8nzCTXk7TO932edBkEBjwS5Z0Felq8wF+1B499qnW+BnIvHMet98OGNRugoFrXMLkQ2
	fGuRkMNWJ1PBHIvDlwLLkopae1Ln9boK+nN3Mm5NNv6aE0ni2oD8fljAUIHVHgBM4fYsw4Xc15U
	PKyfDPG2XPClCIDPdvK4hX7XBdhXAHYsnnn/O1L+Zdd6NJGEllpYI5KmltRcJ158cyxAWToMDMP
	VhGGPmZ329ThJLdMoH4HIp2+U6EHiCZ2YKNP6C0EBWHzY0NqxrD8O1LunmqVIiRBF+dT8Dlw/KL
	gA/XL5FQBDrt53B+C5S+XAdPaZRVNjwNHCo0AiSF82zVaLSE2zX8YPY5RaZ51j7kB5fSY1+rix3
	Geq7mgtcKBmBpBudTpLaB3Q7zncY0bltNQ+NLusuenuhIz++lmNbwwZNKQqonWumK2zMcSIeOxY
	Pd6rg==
X-Received: by 2002:a05:6808:67c2:b0:4f1:a3ac:a637 with SMTP id 5614622812f47-58242c346a3mr168053b6e.27.1797375352265;
        Tue, 15 Dec 2026 14:55:52 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e8e067sm2411302b6e.11.2026.12.15.14.55.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:55:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 15:55:41 -0700
Subject: [PATCH v4 2/8] dmaengine: sun4i: mark lockless accesses to the
 physical channel owner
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
Message-Id: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-2-e71a5e5a8994@gmail.com>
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

When a physical channel is released or reassigned, the interrupt
handler can read its owner concurrently with the update. Writers hold
the device lock, but the handler reads the pointer without that lock.
The compiler could reload a different pointer after the NULL check.

Use READ_ONCE() to take a single snapshot in the handler and pair it
with WRITE_ONCE() in the allocation and release paths. The snapshot
identifies a candidate owner; it does not pin the channel assignment.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index c877defeddfe..776b3951ea1c 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -322,7 +322,7 @@ static struct sun4i_dma_pchan *find_and_use_pchan(struct sun4i_dma_dev *priv,
 	spin_lock_irqsave(&priv->lock, flags);
 	for_each_clear_bit_from(i, priv->pchans_used, max) {
 		pchan = &pchans[i];
-		pchan->vchan = vchan;
+		WRITE_ONCE(pchan->vchan, vchan);
 		set_bit(i, priv->pchans_used);
 		break;
 	}
@@ -339,7 +339,7 @@ static void release_pchan(struct sun4i_dma_dev *priv,
 
 	spin_lock_irqsave(&priv->lock, flags);
 
-	pchan->vchan = NULL;
+	WRITE_ONCE(pchan->vchan, NULL);
 	clear_bit(nr, priv->pchans_used);
 
 	spin_unlock_irqrestore(&priv->lock, flags);
@@ -1128,7 +1128,7 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 
 	for_each_set_bit(bit, &pendirq, 32) {
 		pchan = &pchans[bit >> 1];
-		vchan = pchan->vchan;
+		vchan = READ_ONCE(pchan->vchan);
 		if (!vchan) /* a terminated channel may still interrupt */
 			continue;
 		contract = vchan->contract;

-- 
2.53.0

