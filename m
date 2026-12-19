Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665003;
	b=1Sg05f0V9ofm9OZPzrbjQIYAHlyk4aTXwWyj2t5EvxLgqNYRoKPCIKcN9el868rjg99d
	 vrtaaRb89BjfqHbqOasXLDt7sP9OWp+9QU6Uw19i77cCuPx3/KxPZOiYJnBR8b44sn8M2
	 NzJBeRaoBqKPRaDcQ4TcoCfUzjte5TRUcqIDyLMv5iUWoHcmezrzXAwDzej6SzageEH7a
	 r7dImrpVwkXGimiBwsaSXAWrOher7eDkAIrOlkk8a/W98PnnOy4MsI/bckGuxUlZguZbv
	 BIhfingCmEbROc10wWb/rckpoow8JF+9Za9VfMR1quF6ehzlM2JeBrbOKGLDFtnd09A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=BEe7lEJGLbt8svv3dmKV8i8y0xx59CMAK/Rvgx5BxhM=;
	b=3lnyDXtURHhwaLdZMHi3oDblRQ7xBEjvUPPNXp2O0AKjTC6Pe/SmpAitYO46SOJmdH2Y
	 AD1Es1RuhIaaqHzh2VyQDJcx10A9v+ghLyJJhlYkyc3DaUdJSFoM5ioCk63qjgl56MnMK
	 UeS8O9Or3AqjyN3QFHHyMpggQjIA5QiuLSf8Y3zg0MbwlQUSQum0Ylmh3R5hq+p3IEkUA
	 fSYjE4j+eaUpLHYcg3619LmO3/n2VJVxxoJ8xpXjggtZ6Acgo8dLH1bnLOxToQ5Q8gW8U
	 dBGtny4FepXRZT/Xjom4ETQVR3ZMgIvzERLgwS7kuF5qKAKwBiLiwTS43ehEiHXEJ1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="leoNV6P/";
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93927606A33B
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93927606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=leoNV6P/
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-8654b652538so1644118a34.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:23:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665002; x=1798269802; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BEe7lEJGLbt8svv3dmKV8i8y0xx59CMAK/Rvgx5BxhM=;
        b=leoNV6P/K/WI8C2KAfUc0Sazf4WIqmFXOCUzDNzDvuy+20qvA8Hhb2Bmzo2FgIGlAl
         507rGbMpvcM6MK0p8J2rcl9lO5duJq3DMKpMA8DCaxw8tjS/0948ChF1Q5We5SD1r1PZ
         hlzzF5DRlAFVVCdUXarqP+mJhzfYdxiuybV0vhB8/8xF4r2sYNy9aWitxyMjOO83OWz0
         2jGYwWqxWsHWdu3Gc9mgPyBt9PF+BXPj2TcLtGIxH/wmIp/n41k8viWn67dP85C2CMkq
         t2H6lbdA9ac6VwK1aHqvBWmii4dD87cOXDLYcowjrkNRvQlez+gx1dFDeevtqU8fPZEl
         P6bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665002; x=1798269802;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BEe7lEJGLbt8svv3dmKV8i8y0xx59CMAK/Rvgx5BxhM=;
        b=Sh9S1Wu7wdv0bsDemttynE/V8R+TEFox2HXXowkwbCO+xb3waEaEVxwPlu2Yak+hQ7
         XjzrzLG3lZh8aAnnbiuaQzBSwCEU7AyEzsl0x+x09MjlMoeF+q30jxqcgqlfA9YaupDw
         Ir+PHt9OAd4/xXOtEuzDkZQEKo/1lAqWvfdCJ7vaAO3mEuQOuQRXQGx0BuRcLBc8jPzJ
         3YLdbFxd7F/yvkAh6uA4zM0heZKGJZuWQWo8rfcnNGWzYao7+smJSReaiNKKg/qA/TRx
         kgJpKCc9EKB8i/7nNOP/l6RQDBw45lPSb6g3cB9RuEdfWS2JGDDZN1BnwNEWLG5waL7e
         h6WQ==
X-Forwarded-Encrypted: i=1; AL+hErHvwE932KJBKT2RxOVBYO/Ki98QnzJcOr9uOUbdYwowcx/c+9EKsgr9fJ2BBIhqXfXt8WhSsFxSJHgnHX4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8eRpfwybZ7OQhedvChFyJ/VMwi8p03JVT3Cs2pg1B77kvPByc
	gj/Drb3EEfk8ThzLK6t7FGpnBzi6uIjRvl4fmhAlciCwWarc29nXifGS
X-Gm-Gg: AZFdTZfl7O4xZwPRJebfMbnfkYIJCSyRjY2Fles4NJDsp1dy53TjzYvfR7CYIR5XAbj
	brsmjFIzOmlhyAW8/XJ8juU8YjwLVtHBsQHF8+gx0buWeyGbPHx0Ij8yq8+rX+hifXv1wttT1n+
	4VL9itcnHKwfJ1BBpthXdHfCKSM25kuRiLs9PN7IrhXcRpCAgOeFPUxDomDg8GnIDbeihQ4FzkQ
	e1JGxan6o2ML8VMSNqd8wpbL5Upk0MzwfKyYYayKTKkIcCVfiFyDE5Wp1VZuXpSuv10shxovDDf
	e1gKYVlPFIbXUUme4Ys3LBrBcVdpLqziwCFlSKQr5CQ9f96tCFZMWJnHm/iRlAitbZPFJavCmPR
	ScjhPaa19FSXHA0VkDhhyyOtycejpL4GOzxdX1iSQW31SA06Cib+KIl9uKanWx6gEi4lKnfpK4x
	sijYKTtX/WDGhI/lwsUd31ZuO11SrNOib9J+/v3wLba9kKBsiBhsjrq0S3yao3fwcxFCnAM2iH3
	fBQ1P8cqJ35AyDlKc98d2mdnGg7eYsOiTfM3P4zR39U7yNXJHNvFWw+Dh3d74sdyDGWpot4iJTd
	L9OZ/w/1ilGMa73eSiemPmfN2w9DI0VGPqxRkfBV5SKdl8J9/718tA6yoKL/TVC22Zpu/v28TpS
	Kn7gCkt1Ozpb6BorrLMLKlTvfiH/go/9dvtVytzHuD+nIIwuHJxzpjIYTLISmhekUT8PlCYFTFO
	GDYm/lVV2lDC0gK7iY5Ru+2yh0VHblPOCmsKGQR5OsJo3avs9ze6RWS9eA0PXEHIump12Xh0l+G
	3Q=
X-Received: by 2002:a05:6830:25d2:b0:864:9d4:8397 with SMTP id 46e09a7af769-8664ba1dd56mr854273a34.7.1797665002653;
        Fri, 18 Dec 2026 23:23:22 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe60sm1055416a34.2.2026.12.18.23.23.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:23:22 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 00:23:10 -0700
Subject: [PATCH v5 5/8] dmaengine: sun4i: serialize IRQ handling with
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
Message-Id: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-5-7f67d9962409@gmail.com>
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

