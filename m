Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556729;
	b=dW2OrWvv3qfBE3yvvSabmgQ7kXhJvHi3SZFVO5cFkP57bdYW/5XKz6C5Q56KtAguO5I2
	 nEOSSkkxmvqtdzmUnZTE8HoEv6s9Tfpr+5MjEUsw1+yjjuuMrghEjDMSj1bRfG5GM4q9V
	 3Ly+dzxgqudhCjag7FKf8J4DG1r7GFy+Y4mhxrRZgrmsyOlSqiJZWBOXNOWdeJpLwlZjB
	 zPr3P+GCTc+RDQCUU8lWFNg8fQX/b6xzQR2oYi9Ons92HD/HbLzVZzvpxmq0G2Jt5w9qJ
	 fqWJMIVO0dWVSpfW/cqeEtKYkZn2Da4ae5qmdshz+pRnXB7nr5psGlNNQjyuzFGSGsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xamryZYYZIONDAnlVwXTuoTzjzxiMiNpHHWMuQdLtPI=;
	b=obAX22UMMuIrameI88qpXjuB4bRCuw8VB9twEzMMknRvFL7T5x0YerzrlxGsJkWfhLz7
	 hg0HyGVLATN4Dr107mkYr5T/ld1aOqlZ9xmwjOJ6Wi+3Lv8WCec4elxSQk4f+Se8ItE3G
	 kdtvxdGJtlKcvjjvgmhSqMUWp5kbhdbXldwkIukOlOfac3AF8Eom54RzmSKJrcb8tTtOn
	 bYtloIatdLR6ljxg6W1rRE4faBlSP5uEHYxKCKzCryysRPze7/bODW5k5jCfA4Q5Mr+e+
	 eVrlZCj+LFT9gSu2xeh0WKepudx1c/g3Js70alfvZlB/DS0BkFC4Wrs/pFwG198WH+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4CVSiC3;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98E47606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98E47606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4CVSiC3
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce46f965939so1094434a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556728; x=1799161528; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xamryZYYZIONDAnlVwXTuoTzjzxiMiNpHHWMuQdLtPI=;
        b=J4CVSiC3oxnqIZZ4A/6hyOAXT+O9CrGOEF91hK/Kp67DZbxdTPd27sXNY1wvMOz0Je
         QGB47h68AWQ0wLsVQR9d1nZtypDI7pAXPcnUAg8X1bu5aE+fcVZiwG28Nn7gfpWsRwm3
         apC2rFUuWIT8grPBW9l+xlWhtAIcG4gaEOHDdt/IR0XzRPJh2SXwwCow2xwKKknNbX8c
         WqLasBFLbB7dUA6y/9RlnejxFVPRsjoo6r8AXt9xgPAmWNLMefGdVLMWryuPFA6QaD49
         VHWswzONHBLRqxADLOUCBixhxVt+OJvnE3M/d62Ot/F8tnQia+Llwqfm9nTZkg6kiX/1
         +S2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556728; x=1799161528;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xamryZYYZIONDAnlVwXTuoTzjzxiMiNpHHWMuQdLtPI=;
        b=CMyr7daVdivxcTDHlMTdDt+p/ZVPKs53cVHENv5/EscM7an23R4SspU3UwqPHV21jO
         bgj5A7K/Xt0f8Z21XNtVYyJOzbN/rG4jd4YXcokvFLZeQSM3wco0h9vlTop7nDAZBQDn
         tfMClhC3o3zCLLlgRdiWN1x5yc7J/UBpSFtt3YbChUg/xbd6JcIfY5wZxw7MKYTP7lQ0
         YI7tvQjFVWmA8dS2Z91E4ZJ5JPGiWhCbuZzvUubiACDeo6gKwNHDPWgWCpTKItTTJP9L
         7KcLLh4KlRh3vXS03VS5FzBlKcKKzwai/1dGu/g1yn9gOY/ttKTp/d5RCpCGED8PzSEF
         TkKg==
X-Forwarded-Encrypted: i=1; AL+hErE1FKTXyki/06l72mwMezs0kYye0NUxV6QCvPN2OiMGS9b4Yx+geB1+0hIYf05ui3uEkEJZBaZ08EsK3cU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2UPQ3F10u4hsM+PN8Hx9W76aPYFGO9lI9A4zgC3d66Fi9guns
	tE0wb7bZaI81xaw7jaM+8unHCir2h77quBbmt0ECPYiE4iRIAQbuRru9
X-Gm-Gg: AZFdTZd3N7IfHq0oEsK5TAd4u5oi1/lQAnGPR/JfxVdIJMcLWI+8nhtIHPlGoypya1i
	d6pwMnBWWazB3rtx8ggwSfrMxb3sVyJUq8AwNVzczzJUol8nbK43ZljAWCoBsd75Laru3Ahjd0S
	b22hKE68OJYMQHNAP1P4b/EsPydqGbxUAQaRQEdZHQbMZIhbEkXLK4qslrum4NMpefepal5aYmM
	ly4v5Ya/dCTGsSCT+aBWySW0mHjOkI6afEezUiFzxdl8OrIZDBlGNHbi04N/2StvVKiVkxkrBMO
	n1t7a5DwamH+8/9WyoHb28waThyAd1VXUQPwrZkw8c7X4EjD1qd/Y98OPyC+8/XRnhPWi2Ysqo6
	jYEkC41LpsVVeLhNqw6GBCydCpSobrVleoNGVbk6b3eL3dQgo2bY904WsTLbVJZxIn81EnZHHri
	QCoajSQ5SzARqonO4XMizXoVFlmWXo8bckHrHfZGm2tzqft0u1+DE8Xyl79Uw8hUngyc5LUALdo
	JeqjaP25L2jSgjAV0lnmZUBhl6PivGwwqW4389wHrZsG5jvxV3WRaZpBL+RlalC53AVkxLq1Yy9
	Ker1h5szMu08uelbZmi11gJYqGdmds7EyLd6rfblFgi9SVDxas8=
X-Received: by 2002:a17:90b:3fcc:b0:3b9:59e3:55ad with SMTP id 98e67ed59e1d1-3bbbb7c6b85mr17508176a91.63.1798556727839;
        Tue, 29 Dec 2026 07:05:27 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.05.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:27 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Frank Li <Frank.Li@kernel.org>,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v6 04/29] dmaengine: apple-admac: use dmaengine BH callback
Date: Tue, 29 Dec 2026 07:03:36 -0800
Message-ID: <8b923b6044e7e870317f324dfa7a01ae0af59ea0.1798555165.git.allen.lkml@gmail.com>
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
 drivers/dma/apple-admac.c | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/drivers/dma/apple-admac.c b/drivers/dma/apple-admac.c
index 9a1c79c12268c..4a4ba4a3e7fee 100644
--- a/drivers/dma/apple-admac.c
+++ b/drivers/dma/apple-admac.c
@@ -97,7 +97,6 @@ struct admac_chan {
 	unsigned int no;
 	struct admac_data *host;
 	struct dma_chan chan;
-	struct tasklet_struct tasklet;
 
 	u32 carveout;
 
@@ -530,10 +529,7 @@ static int admac_terminate_all(struct dma_chan *chan)
 		list_add_tail(&adchan->current_tx->node, &adchan->to_free);
 		adchan->current_tx = NULL;
 	}
-	/*
-	 * Descriptors can only be freed after the tasklet
-	 * has been killed (in admac_synchronize).
-	 */
+	/* Descriptors are released once the BH is flushed in admac_synchronize */
 	list_splice_tail_init(&adchan->submitted, &adchan->to_free);
 	list_splice_tail_init(&adchan->issued, &adchan->to_free);
 	spin_unlock_irqrestore(&adchan->lock, flags);
@@ -552,7 +548,7 @@ static void admac_synchronize(struct dma_chan *chan)
 	list_splice_tail_init(&adchan->to_free, &head);
 	spin_unlock_irqrestore(&adchan->lock, flags);
 
-	tasklet_kill(&adchan->tasklet);
+	dmaengine_kill_bh(&adchan->chan);
 
 	list_for_each_entry_safe(adtx, _adtx, &head, node) {
 		list_del(&adtx->node);
@@ -671,7 +667,7 @@ static void admac_handle_status_desc_done(struct admac_data *ad, int channo)
 		tx->reclaimed_pos %= 2 * tx->buf_len;
 
 		admac_cyclic_write_desc(ad, channo, tx);
-		tasklet_schedule(&adchan->tasklet);
+		dmaengine_schedule_bh(&adchan->chan);
 	}
 	spin_unlock_irqrestore(&adchan->lock, flags);
 }
@@ -721,9 +717,9 @@ static irqreturn_t admac_interrupt(int irq, void *devid)
 	return IRQ_HANDLED;
 }
 
-static void admac_chan_tasklet(struct tasklet_struct *t)
+static void admac_chan_bh(struct dma_chan *chan)
 {
-	struct admac_chan *adchan = from_tasklet(adchan, t, tasklet);
+	struct admac_chan *adchan = to_admac_chan(chan);
 	struct admac_tx *adtx;
 	struct dmaengine_desc_callback cb;
 	struct dmaengine_result tx_result;
@@ -909,7 +905,7 @@ static int admac_probe(struct platform_device *pdev)
 		INIT_LIST_HEAD(&adchan->issued);
 		INIT_LIST_HEAD(&adchan->to_free);
 		list_add_tail(&adchan->chan.device_node, &dma->channels);
-		tasklet_setup(&adchan->tasklet, admac_chan_tasklet);
+		dmaengine_init_bh(&adchan->chan, admac_chan_bh);
 	}
 
 	err = reset_control_reset(ad->rstc);
-- 
2.43.0

