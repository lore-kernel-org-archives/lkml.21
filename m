Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665000;
	b=uI2j/4Cs527fzuvrOQo9Lz90mowperzuUXrn2sFQvwCBijp0tL3kjJ5WHbBNEEbMp1Ko
	 G4PD/a7fjfgvXb9r1qz8K/umyvh1OAdnh7q0rM0PuX1qo0Fh6ULIXpLrFWEUEOdBbCqye
	 w+Gn3hjez/qsE6nyqpJhEVv4XBzcz7AMqOFSlAxe0vkckHNlN/FkNPY5pYB4rvUSTZhW2
	 Vws+IXT0UaLrNnC21qmUb7lDL46S4ORGV4bSKLP++0h5zUzsLYurYl7Qd5bF+AKRjIw+k
	 FMvu0SGZiapaA167GGN8nWXPDuuy2Hd0gr6SfVaubRPLpL6hPL0CWWEqf1/lbxcgpBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
	b=K5xzAv6Wo6TORIm5ke1YSOZiJQWAA/L22172nvORR4dgPtqCRrjK+xOVk4guxYXt4BBr
	 4F243IBnTq6Sa0O0tFKarT1XTxlCabWScBp+YAqqrubTe0NJTSinjDWXQE7vZZrGSyyqy
	 SU4BKMHzUKifsReePMau1TTaMp4vNgTTVOhLWJ7KD0FzcsU1DX1L5YDzrjtMVVwXCI7Cn
	 ilpmnCrmiNE/TTW5bQWxYlEcYreUP5Guy1syur3IObOSGGiZssaUVE7pvmsJFz9RzGKLL
	 KlJ/MuNE9C2i9+vLT9pXqlf++kYtsjp+D//LLsEDB225X3/vkc5Z5/9SwCzllf+1YIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z7ORfBiP;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CDE4606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CDE4606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z7ORfBiP
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-8643e92736eso1741367a34.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:23:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797664999; x=1798269799; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
        b=z7ORfBiPUJs9FGO4r2E8mVuOhn0E3TaL+iNOLBDoJU6gzchfDdTzlTR+lDaWmvmOgg
         SFH6ZB+M94q6C7u2LHWVrFmgqsp+pTzlHBzLr6MYkPl2cYzroiHckorMh9FbpCD/oNCa
         Pnfbzy0M06mSe6y6eFwncx//cQRBLPLMdrJ7Po94YZ8BF3tanMYKDK3UtKyKAa6UoD/U
         SP7DthGG71FQbzRH7u0t2Sp6LMUMZ7azFHmbpBzeoxY6z25eN05G+vDcmNu9lsJwAIft
         US2lRgJvdtHpCWTJwQ+sBR+2Fcudtv7zZ6R4PBbJ+7vaUNXXXVBW6oELudFLxNFmO3BA
         TgQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797664999; x=1798269799;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
        b=gdsTed6A75b5bkCKV8uCqAzWFjTR8MzOzoStw8MvFsc3+6f5e0iUZN5mj/DS+VGlVL
         0yvxCZrcJ/7nMCvz+AoYHmC2Nix5TKBbSuc5GasLcD8DmLa5mVeWorqpjilaAUcsfwzW
         bauAx9oq2neFQHjhhBXi+D4PSwa00MXjUAb3MEJFrX/ngXXtyODZ0E88P1BygiUrwrmm
         EffeTmHhvMPAuyx6KcJtQFLtESZ7dgoTgrxeUELtEs6I+va7gYS/jNN9EMlswqA8d8C/
         sjP98Uep9tb7IdxfiugZZergopnnwIpR6P/6h5xQtqCZQhuK8BIgax1SQ0cWdLtzh+4o
         T/MA==
X-Forwarded-Encrypted: i=1; AL+hErGoz3gTx6+VR1DEN4TW1RbsGOAjCnFwV+dQ9CDFjzQcF7jcNwVwnSgO741YQTp4isa7H6l4AAtFM64ApqU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWRFTMVV2eaIBsTy89QpMjKlfMlA+c6rI9c41asP3zFp1m3eUr
	JDd/rY5SUChk7xlMCeve03ccPDoiyv0VWy4uwe038gztjE6qZ1WS7bsA
X-Gm-Gg: AZFdTZd6G3IYi8IZVKTimUfyUw6JgNeLNetOBTH2i1UUXEV3FNS1WLEZxfsGdy0x+Hk
	aGJ7R4MvQJmfU0SsF2rpDlhIpQjqXsk/jEeXNTQKtQINy2wfXApzCUUKIdPI3YtxRfHAKp7y6oW
	NLJhjMsH/2QgjOZk94bpJ03+cHhQXvyGhCxIsmDIi6CsU5LzLX96mWUnu9wdUk1mhw2u/MCIH2k
	TgWxvub81OUm2a7hFOqTMSWPMmK7JgQZ5Is4ByrBi+9vxxP1wrBERw5F4ON60ThlVBYe/TyKJLp
	Yq3Xe+kp2YHYs/axMc1lny5k8vWmyuwEsv2dSCevH276uAZw2wCv+tyCSeOooy2GiltkAc1gYFg
	nM7+Ny/MYuc0hr0ixrRlRcMKN+SU3KaHj/NtjP/52PlgjOlsbfb/DNQhNNSIziYmFggUi7LB34X
	Ew0O/wuFZlBLbs+j9ciXslHREUTHwOAVCraOcnxIzYVCmSSn4E8iVwnu9a0cEDEAdTPHaJCC3mJ
	8+4QNwDz46F2bZ3fa3v4ESV5gkTM9UdxXAHbbyttCrbHfT4CBYd+eAOHqDa9C8ASVF9ucNgVniR
	L1i6bDsTrpOt6gwmlwHV3pqR/DA0BOoml0xUHM0tUgdGU3EC4AM7g33T348ZNUFeEFMcm2MiV7S
	18kXz3zYLmI6yMU5tzsKaRDXJxg49HSJtLygBkP7RoHnsUuJO3RX2SsUiPZsM+v9W9OlN61uKgy
	wZR/s/SSa4GMUysAq0OIpThv794IV6IOHrGx6vipPZNjCYmU2mnWfHLeGvCs3765vRlyyV/2PG4
	22LZm9lfFJh/lCSCD/ezn/h
X-Received: by 2002:a05:6830:411e:b0:862:a48e:24c5 with SMTP id 46e09a7af769-8664ba646a7mr899814a34.7.1797664999007;
        Fri, 18 Dec 2026 23:23:19 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe60sm1055416a34.2.2026.12.18.23.23.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:23:18 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 00:23:07 -0700
Subject: [PATCH v5 2/8] dmaengine: sun4i: mark lockless accesses to the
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
Message-Id: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-2-7f67d9962409@gmail.com>
References: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
In-Reply-To: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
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

