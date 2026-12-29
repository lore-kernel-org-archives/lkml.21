Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556756;
	b=zShZGlwRSMibOBeKQUMz/s8ALGfXPVXGDQyC3I2wnRM/HvC/ueZF5yDK17wQhHpS8Mdj
	 mvIUv/TlRrsOo4Lw0wxx0/rokEMLFsv4lxqdFrqmPvuy8M9VGEPO72nIUbvIppUV1I/VR
	 XkAmU/9w+yJbOMgEeuXzqzZe9jYx5NJ9M2szr9TAaGAlzib9gw5zu/0iQRXTX1jTRHKuW
	 XwI6+WsoUojhlb0iGPwWlUnP4A6229GnY25VnjSzMeR00ny0JnywMOG5fRkscDL6llGcd
	 PiQYHlx1+4N6V5MJwa0Mu2f6UxgzwxfgGeFBkXtHkHum7tu2ESnH++asltKf1S7jCAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n/NFvCcEOLTWenwXXPiABsc+Ef6FLqt4bP1umsnOyTw=;
	b=Ueq2kKj946lgoJA7CItbay2i8pB5qaBGB8Xo9hWtW8XlvkXFGc0raCJ6MUhvRfpoIRiv
	 3m5aq+GrVXUSYRkwh9QHPc/cnUdp5p7D/ZGXHvuyxo46otSVjuCuI7Li3ghVOMlsEsgp2
	 3GQiqzqMTlvzNs0yy+/Z/d0iYBVnaxY+ROjs6OXvq0lw5tFkrcjmbNy1+7NOOfiYVbT3+
	 AZv9tU951cr7Jl+PEhDN+c9CDEINwTbk4ZClEx5rJCxtGa7O/zxmlPNcc0Rq7zGLuXJ5Z
	 UIYW9x/AbEnIju1KwyZaOUijJrpAIXvRDpVc/nbL1Piad3J0M5jletFbOdUP8Y5kdpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jc0ByTqz;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24DD7606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24DD7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jc0ByTqz
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cc751eddf25so4609542a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:05:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556755; x=1799161555; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n/NFvCcEOLTWenwXXPiABsc+Ef6FLqt4bP1umsnOyTw=;
        b=jc0ByTqzX5bmONuYXTdGA2E6tJAWpb9IuVkawCIl8UfrRxxgYpkcDeFL4iVC76FFfu
         mxGgxO2kSUQN59WIAeXOipou17+cr5PZYZxqAo5ypMrGTEcBe76dNNgvKprpaRobq0Ow
         BCQpZ0x4OPwWW00ZrsU8XHf2x8Lo8rFYIhp09wuK5PwqX/yzPr6oMY1mZny18IggDzwH
         2p4NzlfeiYDZt+mqudCAXQdqr/mMKZ1VB/0hOVxWBhf4xs/jlc16GaWwC1e4kHSMfnsL
         p8wrD9FCbqPIoJ044SNvH7rsixIiNvVHy9pao83iNURbX2EADP0NQxrZ442vbD6riY9a
         dZew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556755; x=1799161555;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n/NFvCcEOLTWenwXXPiABsc+Ef6FLqt4bP1umsnOyTw=;
        b=NKfmEeDgPhjMQZcndlVmMQJyyiKeVNNcq578YeMH+i7rpnksqngX9aOehTg8tFVbXy
         Kcx129yEYEA0XqaDtpd4lo+YNjI4BLupNs1cQxU0jXi2ghtrc7o8Ci55YMVtvVNZob/n
         aSd7vTGBjqDXNufCnEXFAOoeYNYyax/qD5YVNumQvKG87bIWdjrW8vkwchCCGqBzFLBk
         Saryc5F6Wf3ltu+hpPbpIgo8nH7zI6qqcYxufHPaIEkrDHb7YzuCvG6xLRnPG3GbIhgx
         AGmDKBt34YnyiD+0ppSYHhgrlCpCxk83DjWAV3yoDuonjPcN75/UvMqtZggAOTInHmjg
         NSAw==
X-Forwarded-Encrypted: i=1; AL+hErGw2rbCauhw6hbQ4rjJnowkRjDcwv9uBDdmkfF3LLaj61Z6hmxncYJZWWE5/EjZaVNuKZl89kjJj9ArL4o=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2rmyFJ0Tkx5i2YsaSuvWPxT73uywNgEKwGN9pLRClIUUsh4Z4
	qO3cRsF/H0WE0U2IVw6wO8H9CDFejOtAtUHl/jgooIy18m2ig7hWZLA8
X-Gm-Gg: AZFdTZeyaRuWecHxWYyY5R6m7Z6AYCIufBg9/ig5EfX7dAsqFKkYCJivDQLCGc/bmmD
	jp8jhacBeaAVchBunOhgpHOdotKPjf8CIH+lFDTcn42/FrvuXJMjq3mO8QSf/wixjVCBxJ/r4ed
	lPu/+PEXLcVYUEE0WbalP0A9LMOt1aDRLCELPCnafkmlbLU4Ad6A4/TE1gWcBEgUnpQcVjpGcS2
	NJ96sXF5j3SNbIc73p8s4AUgbnFQL9dGBmhFAxX/F3IlhnqFJOUkbGMYd32iMDBdqqyuydQSuj6
	PwFdCoTh7ymTe/Lh3RFDti37tVAT308XSIm8bEVoTgIGIuCp9sYJYJW1ZlvJSduGeRtdX5z7sEk
	gZTlONFFWUDLxUjeeCzgVCVHbq9onGQP+HiF6rOT/wWCmvc9eb3TCCHiS0Rm/AoActVWkMBcjhS
	SQ/9ydu77flK7jvLNHOU/5mfkfbfRqxeS21tyOIm5O7L1ux3145lpz5xPmCXEmawtVuhEePBkh8
	dKjkCdMh6x4q9luyCoyQ21nywEagOU7VvPupWvPrqXaNu0yFHMBpushplgLRrnmHbOuzFr/9+1s
	JojQiolfiQ3hk7tsL+4o1fi4vIyqHUiGe+dEC1TmnxBjPCjalrmUl0ryc1Kspj2RKkNjNVKp
X-Received: by 2002:a17:90b:53c8:b0:3bb:da18:3a3 with SMTP id 98e67ed59e1d1-3bbda181159mr17376334a91.49.1798556755474;
        Tue, 29 Dec 2026 07:05:55 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.05.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:55 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v6 12/29] dmaengine: mmp_tdma: hook completions to dmaengine BH
Date: Tue, 29 Dec 2026 07:03:44 -0800
Message-ID: <9b95b24cab84761cec2fc229c4ecdc62f2961916.1798555165.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798555165.git.allen.lkml@gmail.com>
References: <cover.1798555165.git.allen.lkml@gmail.com>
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

Replace the per-channel tasklet with the shared dmaengine BH helper.
The handler continues to run in softirq context while dmaengine owns
the common scheduling and teardown mechanism.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/mmp_tdma.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/dma/mmp_tdma.c b/drivers/dma/mmp_tdma.c
index ba03321eeff79..d20aaa7567a6d 100644
--- a/drivers/dma/mmp_tdma.c
+++ b/drivers/dma/mmp_tdma.c
@@ -102,7 +102,6 @@ struct mmp_tdma_chan {
 	struct device			*dev;
 	struct dma_chan			chan;
 	struct dma_async_tx_descriptor	desc;
-	struct tasklet_struct		tasklet;
 
 	struct mmp_tdma_desc		*desc_arr;
 	dma_addr_t			desc_arr_phys;
@@ -320,7 +319,7 @@ static irqreturn_t mmp_tdma_chan_handler(int irq, void *dev_id)
 	struct mmp_tdma_chan *tdmac = dev_id;
 
 	if (mmp_tdma_clear_chan_irq(tdmac) == 0) {
-		tasklet_schedule(&tdmac->tasklet);
+		dmaengine_schedule_bh(&tdmac->chan);
 		return IRQ_HANDLED;
 	} else
 		return IRQ_NONE;
@@ -346,9 +345,9 @@ static irqreturn_t mmp_tdma_int_handler(int irq, void *dev_id)
 		return IRQ_NONE;
 }
 
-static void dma_do_tasklet(struct tasklet_struct *t)
+static void dma_do_tasklet(struct dma_chan *c)
 {
-	struct mmp_tdma_chan *tdmac = from_tasklet(tdmac, t, tasklet);
+	struct mmp_tdma_chan *tdmac = container_of(c, struct mmp_tdma_chan, chan);
 
 	dmaengine_desc_get_callback_invoke(&tdmac->desc, NULL);
 }
@@ -583,7 +582,7 @@ static int mmp_tdma_chan_init(struct mmp_tdma_device *tdev,
 	tdmac->pool	   = pool;
 	tdmac->status = DMA_COMPLETE;
 	tdev->tdmac[tdmac->idx] = tdmac;
-	tasklet_setup(&tdmac->tasklet, dma_do_tasklet);
+	dmaengine_init_bh(&tdmac->chan, dma_do_tasklet);
 
 	/* add the channel to tdma_chan list */
 	list_add_tail(&tdmac->chan.device_node,
-- 
2.43.0

