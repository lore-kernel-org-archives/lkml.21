Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491692;
	b=O5XE6v7yrIA78yo6shh3kO/fT96gv7zxcmvY1yQFpXJ8Pd5xVl/qM+eRFmkcrAP8yEr7
	 l04N/6aK3PlYKTD4le5KjFwCG/ewDvDj0YmiqRQ6OHV9a+pjLT3pTsDPUMUKG87GL/stR
	 oxYON2Ic0DjjeEejfJ0RC6Vdlw44Ciq4G8pfYAsYyxijZVv8T5lNIEJLbLh8zuhmxY58y
	 zyfsCZSbOfndV2Fb5AQQHwskUbmfoQ+uF3WSvSj7b/tsi0DXn1PlNx/0KCMZv9ChjZcY0
	 BTHBFEsJ4a+BUokXF33OuZgQjHLbC9EEbiG8W6lc1O2T0aGX/1ojht7hSC28WK0VHdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=BEe7lEJGLbt8svv3dmKV8i8y0xx59CMAK/Rvgx5BxhM=;
	b=upyml2RpQUREHrRtwj0vEC/7O3cRsl6m94EO5xHcGqbJoLp1ZBANAzAiCoSf7zHmPU4V
	 U3kATN/6ktEZ7dotGMx+CTtED1I4Yc1/WETef6sn4PJneJdm10nx+iwDVBpyolo3B9srb
	 CN9NC44sIjv/I28EV/8c22LvlzeRee19Tl2O93zhRpjSwyC7RHegctqJ+Ix3ibzH+zDVT
	 SQiYDMlhe7K5nt+o1vke2N+qhG6jF3dKSlSrKj4JRDgifPNxdB/UnVoJcnU0JDvrnH0Z7
	 ZKJnDtRiJ03ARQXy9WPsB9zIyDXBX0RQAs8+lQRmhq4wJYigNKT49+zwKBkbnsRDsMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nE9SnCPI;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4222E606A689
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 21:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4222E606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nE9SnCPI
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-865be8e64d5so3636125a34.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491691; x=1799096491; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BEe7lEJGLbt8svv3dmKV8i8y0xx59CMAK/Rvgx5BxhM=;
        b=nE9SnCPIy8vyglcSvD81w1LGq6WaWvpwdGejoR/14sU8mjUZRLNa6LHWNcVe6vJySS
         ZLrm5xaIeMaY/I2xt7PEAqSL/CLaVMr0I0S1xbawWp1H8HxQKnnTMZN/9nuz55sWth/h
         3ULU+N+3SGEwHDCt7G+TzgPYw4QsjUe42Ls2/XYNHgCGor2HB38NPyqx3Sgps07aqBlh
         LSqyI6vm7Rxal8X/GXP/WBLxnpTydT3prBlpXcMFqTE1UK3URnuDH2/j5NiG3spAg0IG
         sRjjZZsDJjRXX9niqdXMHeKA0WtB8Jj+enAqNq4YclQrpYRyxOdLcz42IcgwZkBIkpNJ
         jP1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491691; x=1799096491;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BEe7lEJGLbt8svv3dmKV8i8y0xx59CMAK/Rvgx5BxhM=;
        b=OSo6bInuX4Xi0BxV7xsVCxghFFKT1Rs6wXOQ22zIVcqewkz0aBRQuNUa/mT3bySNMS
         qZRtbyvmx356kv+jzvPJ2/gMge+wd53efqxyxzZ18Ihv8NCOirkGuBHRP2y/oXsAb5+3
         1fTkSu6/ZE37vecZaEZLaRBj7WgrqBUqsz23bERgJ8k49wvtwjMgGsSMSGilbOwyHZLy
         TvUOt0o4sH9urmfhxtbGP4bU2J4nb6ytOcEtteHUrAqGMCf7x4Ie2oCIc9LSr9KpMqvP
         tqVoWsMV7UpTy0Am+SXcr64P/7sDWYPC9oBZcgPov2xpJO8esZ5N8qhLpPoYgWZBa2Mr
         7ToQ==
X-Forwarded-Encrypted: i=1; AL+hErH2Ku5NA8jt4qadOKaG3ToBflQsqzAjb+g6xiGJPiXtDMlj0WfBvPlOSkElqogMLkM74DuouHLgJdeylvM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjXRLaICaxMiMX9deiRcRVVyGgj1TKUmQmBqPNYLSjWjZwBhmE
	Q1JWhd+Ad79yM1ha0AsxQ44GJenkHSpg3CJ2VdpXjSMEWnJyIpGFex/D
X-Gm-Gg: AZFdTZc/GsFhZ5Uh8VyVIS1BE0d/9sy13xV7+HAHNZvu6QvvHxihmNE3rUQ5Pi7GLR+
	SL+AEs7v/oC3/Bre+2GgysZYLyd3szAxpjiPDlyrml2avRKu6hrZ4HORG7Ph8EG4wn7JJMRqIZz
	ZkgR+cmLQEzA0KfkqHLF1N9mgq7xBXucmXFTURQHP/kmYrh859k0doeKD6CraRt93VbF7qltgI9
	RZ/7QSTqGitwa1bMYhOr05avdaRkvCsHTLS2idi86Ihf5oXTsZ6Qd60cY1jpGeNrcRLyVtzHtdw
	s5ljD2O1VV3njHubAfKtulV/x2zioQFfAINmNFZ3PLOGlyeW3560a02SGHik+yELlVPbpsjHN1p
	n0ZqYxgAr494crKorJ2T5ukQfdw+paiLWy/qv5SrQDDhZZ9F6KKNP67ocSXuDNGvITNV3OaXFmO
	GywxUgrn6czvZR5P/E40XJyIJkADfaA1e2oeT5NoboptACLwMR4D9VnVbyFKCUGFUBP7abTWIJS
	s7xPR1B8xw3xOAfqHBJ3jgREeQp44XhsWKM+KUg9LIw31oIWUlxOLP236OaLoZa7/rBUo57l7j1
	ett2knvlHCFnCadkNgM6h5s3/CxNFs9BgRmrfSzoZT0aBmvuFEUhGM7qvchsyJsJWkLjovN5wme
	JcKVE8Qy1demc0z7bhCJAmhVe2WKxH4QOqv8Z80nnNJRU/oZHJ18+2h0wdLnC2QlB3PuOMgvt0Z
	5mM5nHxoySfBYSVbvuB/oieOZkPK7qA95eqMlvb8pyFf9/eQRRl0bOPMHZf9+SyJJ4U3tJGUlIC
	Yg9
X-Received: by 2002:a05:6820:1513:b0:73c:4ac4:7ef4 with SMTP id 006d021491bc7-73c4ac4807amr16735189eaf.14.1798491691226;
        Mon, 28 Dec 2026 13:01:31 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm18888364eaf.8.2026.12.28.13.01.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:01:30 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 14:01:01 -0700
Subject: [PATCH v6 5/8] dmaengine: sun4i: serialize IRQ handling with
 channel termination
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
Message-Id: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-5-1d58e487b30a@gmail.com>
References: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
In-Reply-To: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

An interrupt racing with termination can access a detached transfer.
The half-transfer path reads the contract without locking, and the
end-transfer path looks it up before taking the virtual channel lock.
Termination also samples the physical channel before taking that lock
and drops it between collecting descriptors and stopping the channel.

Hold the virtual channel lock while stopping the physical channel and
detaching the transfer. Take the same lock for both interrupt sources
and check that the virtual channel still owns the physical channel
and has work in progress before accessing the contract.

For cyclic audio transfers that pair two periods, the IRQ handler now
takes the lock twice per pair instead of once. A half-transfer callback
can therefore be delayed by a concurrent PCM position query. Caching
the cyclic residue avoids the list walk, but the query still reads the
hardware byte count under the lock. Taking the lock prevents
termination from detaching the transfer between the ownership check
and callback publication.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 390d9943434c..d811feb5dd39 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -973,13 +973,12 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 {
 	struct sun4i_dma_dev *priv = to_sun4i_dma_dev(chan->device);
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
-	struct sun4i_dma_pchan *pchan = vchan->pchan;
+	struct sun4i_dma_pchan *pchan;
 	LIST_HEAD(head);
 	unsigned long flags;
 
 	spin_lock_irqsave(&vchan->vc.lock, flags);
-	vchan_get_all_descriptors(&vchan->vc, &head);
-	spin_unlock_irqrestore(&vchan->vc.lock, flags);
+	pchan = vchan->pchan;
 
 	/*
 	 * Clearing the configuration register will halt the pchan. Interrupts
@@ -994,10 +993,12 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 		release_pchan(priv, pchan);
 	}
 
-	spin_lock_irqsave(&vchan->vc.lock, flags);
 	/* Clear these so the vchan is usable again */
 	vchan->processing = NULL;
 	vchan->pchan = NULL;
+	vchan->contract = NULL;
+
+	vchan_get_all_descriptors(&vchan->vc, &head);
 	spin_unlock_irqrestore(&vchan->vc.lock, flags);
 
 	vchan_dma_desc_free_list(&vchan->vc, &head);
@@ -1138,6 +1139,12 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 		vchan = READ_ONCE(pchan->vchan);
 		if (!vchan) /* a terminated channel may still interrupt */
 			continue;
+
+		spin_lock(&vchan->vc.lock);
+		if (vchan->pchan != pchan || !vchan->processing) {
+			spin_unlock(&vchan->vc.lock);
+			continue;
+		}
 		contract = vchan->contract;
 
 		/*
@@ -1145,8 +1152,6 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 		 * interrupt (odd bit)
 		 */
 		if (bit & 1) {
-			spin_lock(&vchan->vc.lock);
-
 			/*
 			 * Move the promise into the completed list now that
 			 * we're done with it
@@ -1180,8 +1185,6 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 				disableirqs |= BIT(bit);
 				release_pchan(priv, pchan);
 			}
-
-			spin_unlock(&vchan->vc.lock);
 		} else {
 			/* Half done interrupt */
 			if (contract->is_cyclic)
@@ -1189,6 +1192,7 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 			else
 				disableirqs |= BIT(bit);
 		}
+		spin_unlock(&vchan->vc.lock);
 	}
 
 	/* Disable the IRQs for events we handled */

-- 
2.53.0

