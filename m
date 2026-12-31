Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733565;
	b=5ENgGsVyvDEnSYtuSrfizcjiLTz5lvSkFjdZBkHkgk20MeC1aaBl2R+zMelsmuh/emd0
	 rl6auerE1RPUqgxEm1oTVVNm92IkQEBZYe8WRA73+d1WQddwFm3VwL4lb+ObFYVeqgS9p
	 lBgZi69FBUwldJITUfP1qTUwds7G5Gh8OXv/Oq3EbC5T6I7GobiVEWey7oCYWLuTmN3bN
	 figbZWu7uoYItro9vZ+JQ1NNb+W2aqomWUO+XWdbPKI2/1ahJTww6bxCo9PBIGfei/UsN
	 DbMP4q0sLg2JOqknzBZ7/CKherLDYiCX0Br1N27xibSDQAtfDeN8koFCHrBhEGSWaIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=tAStovYBGNzlLHa1VnX68d5m98mtqwjrBTVQ48N44Yg=;
	b=bmoWk+6FkaLDxoLcHs5gpUz6cpePprRAXJa7tXNzstd6OBiMJxdLG9urDmWaPyRQ0b2q
	 y2ZYo5K83WgA9oHdPKY9e1TrBY2Quhfrdgj8uJuX7pCSIGeqKW7g0y+6AHmqxWvPTQXHy
	 rqe1NAOT1vvTBkdXEHXGvhdJCqrY0ACNG1nNsosdTD5U3zmYrJbFyLx6+xgkhOayui8Z3
	 L8AlvIccnnxs916+UhD8SdUwgyNAhYBYNxCoR5pVNcAwUVexUDaVNnii+50gNSsaLCZiC
	 L64y92EdPog6SOphBb4B47fhRJJMiY3VoR5k42UTFhysSrzaZ8kj8ixUZXIvAYwXlpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RC4Mvc3K;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 252C0606A6BA
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 252C0606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RC4Mvc3K
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-86851905879so2139341a34.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:12:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798733564; x=1799338364; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tAStovYBGNzlLHa1VnX68d5m98mtqwjrBTVQ48N44Yg=;
        b=RC4Mvc3K1TEiyfxRl+C+g9sp4t7QXmp/VSgGwBzyvPsRD77f9pLDKjp27WvaB0dxng
         Be9T2Svz8wFvUCh9zpbaGxQKX/VyqmMLA4n5uKpkinzFcGlTVxhXZLpNnF3/vr9qeJvG
         Hra7TFaWGyvtXEV8ePEWDyYdqmqlMGaHE5wTl0Bm42IdF0pSoUHdYH1B5TC4rEQQVL++
         B/mldwCD77RUQCMkq/27Rc2Y3dBTOuCD0TVYV7EmXH7uHySMllK/Iy1ypFPSyiHsP6vX
         Rm7XBDwJznGtSmOE3C02EBft5PghOTHPN3lKyDgTm1ZJIHd38D4lY6B2ncjKAFvHH+tD
         VdSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733564; x=1799338364;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tAStovYBGNzlLHa1VnX68d5m98mtqwjrBTVQ48N44Yg=;
        b=JF6PJNvfxOi+Doo0SGEwJrf5SpeSOoUEqcv3DUGGuXcyY9Azdla5kxjnBXYa0GGjT9
         lnry4lPYnU5bFU8waPdi1FSSc+ikiWxNDLuigOxkeXdvIAiBPkMbeigfLmEz0/2p5fR7
         uajrSzYUeJBCYuARh4sixEvocyh6VyV7iYhHPAwa7vfT3oYrzgaHUFhnkB/QCyKrpiMj
         ZBb0RU2FB9XCscOfEM/8vL+LZX3Ri0VtoUa3qodihDCnqdhdaYsPvdHAs8UUpkqFNiFs
         p+aEbCbu+xddqJ+Url4eThV/Xku9mQYZrzi3fbbEHRl/mHpHNE6DVgvP2US68cdI3L5N
         pw4Q==
X-Forwarded-Encrypted: i=1; AL+hErHGr2uwktrkqZj+XkdqpGTiArgpxG1/Dr+93gJeMGCdlhUiDm4puHr31ByowFL2SF9JD6khsh63fHssOzw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGciqGzwaB1L3nj4xaFAk8sx/mDRISbixTlxtAZNXccSrtlDYyJ
	gaS0/oXGxhNE5Md/zRdlw9i8Fdyf6Qu9VulzlK5yHgytuGWM1WC7eL6M
X-Gm-Gg: AZFdTZcNqPKsoBqDzAWZcYeTQCAwEWlK++MTPvNgZdVoHbubRxSzcine2PhQQg1TR9z
	yqGErWNnflIArDAYdbjAngA/5fuoV+f1DmQTFDOGGi/mTYPddVal1VZIYouz9Ya8KENNbMlqAnQ
	gbYPfE2TiiUkO8oa4nHiJ+ON8GCAg5zo1WCFLawQJl9i6CdBNPxK/lZqLnTe0NbJjknO+DYX5dz
	Dd6kCd+4vWxHeJ+S75rvwMsNYnAkLyHwzDGOJKiEpdUSbkFy8MsvjYZBdB4VNoZt/MVHK+PsvZt
	L1rekDRqON3y5QXojy27Ye6jpsuuL52CYPjOyM1Rtw2GhpV4xKEeinMcuFOMzp7qfrpvkbgjhv5
	9L2y/6pqZvCw5qnpCVNqUGb0V9sKwtbXyn/syPA6hrWvoAsQ2U69rFw/S7Kx7HQASdl8vLspJdL
	FlBwoX/fk2TdMk0c0T+vx7mkGa3AIMkOqypaxzL4Ot9hsG64BCf/arZXkL9fUcSB+s71C7mYf6R
	4UE1sqQzFcA873JWrngRBJBKboLutMzEFXhgm82XW3Ei7TBsBXzjeLpEbuYmpFpumt/2kM/13zE
	mJVySEKP/jbDQHTFWF9ZJKrqSAHYcWgQ5YWglheN+YGhw88cHUWluEAbyHIfyMNe5ZyQGvMwOmQ
	+HcxUdb46gxOKzd8fyNe5pnv7lM/0BKjMTDO4b6yZ/IZ1mkOTwpg/m4+b4zyADzq7ROTxvyKChL
	PQLLY1px9roYzoMRSQHV95xt+XlSZnmUILGey1LHVcHFU2zqZI6aMRLskxVvl3LQGjQ2qh6lO2C
	2Tj
X-Received: by 2002:a05:6830:90d:b0:868:7318:bfad with SMTP id 46e09a7af769-8687318c051mr7415230a34.10.1798733564102;
        Thu, 31 Dec 2026 08:12:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665440a4desm35151550a34.19.2026.12.31.08.12.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:12:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 31 Dec 2026 09:12:34 -0700
Subject: [PATCH v7 5/8] dmaengine: sun4i: serialize IRQ handling with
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
Message-Id: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-5-3f2a538ef0fa@gmail.com>
References: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
In-Reply-To: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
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
hardware byte count under the lock. Since all physical channels share
an IRQ handler, contention also delays later channels in the pending
snapshot, including cyclic transfers that need immediate reprogramming.
Accept this serialization so termination cannot detach the transfer
between the ownership check and callback publication.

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

