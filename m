Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743296;
	b=NVqlyptyWHyld3jhcvjhRDtHTxDdzEwx0IvHsybQ7lCeCkPNaqREKD0KpUeN5WhYdaUB
	 kD3Ua/YuRmyPGZH7yMZYUmvu/6F07cCGhi48HsYCGRDYfKamQQOgrrUBKQTJQsFFmYbjc
	 IV7f7x8oO2aRQYIoEuQb37mYfyxFBCVvmUko4LcvehlZ3FLqSCedRZx6mz+IpO3KW5jC/
	 1CUW1VFRSCwIU9h3zIAnODbcCgF6uao1gA954hTmTdcX5XVoqAmBRCW2jDGeP3/W8dkNP
	 qSS4g8UPkc6VqSjlFjg0ivKopuP21HZ7kBZYqL5F4BGFDJSOFpLD+NGsjzyHSfHEE4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xamryZYYZIONDAnlVwXTuoTzjzxiMiNpHHWMuQdLtPI=;
	b=qdz8H4qSJtpQHCjNb7k7QqhhPmtYIdEDdeyxUNjHBACU1N1QyHatVJiS1+cyDQ10vOKB
	 AaVpEVeYeZOXiB9hkvrTfWSH7tvxqblm4IcBSGmb0pvzOoD32y/iECKh334fongnK89q/
	 7l+zSZgtlR51gsU3szySnhuXX5T6DMPPJh1qjiPMSb7PkeHZpKf525/XCS2GM0SzH8QkG
	 B33dbRqK2qptC+0wKN1hR6uBrZBZ2CYqOYNOmDwoD40waEteYiNjXKqV3ppwFThRfJcLZ
	 9U6Ga7O/d4PhBZI+TpjtSGJlnD5rQhRq+95CldXFnOszVacWNIyFenOIlvqt8fdiXgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivjIno1C;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 245F4606A334
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 245F4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivjIno1C
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so2279616a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:21:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743295; x=1797348095; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xamryZYYZIONDAnlVwXTuoTzjzxiMiNpHHWMuQdLtPI=;
        b=ivjIno1Cj4aCnk323ZrrgqOyeCHK9FExbQMnoJj7Q60v31eksIp4zCniPT0gig1VJG
         fu+ldodJB6Kpg9Ig79S0tUlChcHBzFlpxMPazkyySOp/OVImJAHj6ZLENX9hFPxXEE9B
         9WjuOzrcg98ME+rrEiWtxMWvOi/tw0dZEv+jMKlN2QO+s7L3NZ6iQGH2nymQzuOqK1QZ
         VOBPyPn83iug5ym6rXl6CxNgD1Lh/93TV/hWZx2RCX8tzjPH1i/YQz5MwtXpUip2aj0E
         iPEAB+o1MZ8B9R56CUGcVOMr8al8yCo26B1nXx7Y6k4NaDekzN5VAHdo6QL0pZZNNlVV
         RrXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743295; x=1797348095;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xamryZYYZIONDAnlVwXTuoTzjzxiMiNpHHWMuQdLtPI=;
        b=NlY5eKfrOFClH0pRA64nQMBpnJll/YRsgN6U36mhaWhy9K684wuL1iz7QcpZVQMshD
         J4bLJAqsmgohaW2N3Q16bR9iEw22Cshs5kCCMV+RdVe70oyogbjaHL230CmtsWBhROqj
         KGyuW0ImVLvomlSssLhom8Ayy8B3TItS1V0B32Va3yKDaXcepYr7J20u0RF7yB7mfkaK
         2K/FCvaJEKQ+ZqSkgqhnuSZy6ntvyaPZfzCKq4VflW1eRwbQLE2gefahIHneQR2UZ7mu
         2YF78agVv25rz0Xb2KfzMK7u8GWV73jqF0AO5UR/PDwSZMW9bRSUC10DJ+MbwwLLnoOX
         bvfw==
X-Forwarded-Encrypted: i=1; AL+hErFCASFh+MadwDl36Wqd1UrqN/ysYfLnUNd5rlKR0yrvtm2ZdOjjRC18QeZO2VKZu2/xjkDQijFvFtPMw0Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+/6OMr5kWbbKX8Fsaof/t8QiaAjt3wX+lcvTCgWfWucPeVLb0
	wnma2w/k2j21VtpiT2TNkp3DbALb/pARLQh8r9mnf/NI4FzU3LvDMUFT
X-Gm-Gg: AZFdTZeT3ZErZb4WWDrWGypquloh49Y7V5RFNiVKpvAgEa8kdH0WGnahjdO6mbBJwc9
	P1Iz9kkpqLANOHOI8Naua0abj4DC07XneAr/aOeADylUrg7NvXWHuFYjoYXnEu7QIvcReExgDV+
	lmWnvQJbuYfVamm56SrhYsFR3Qe+tPzGrnMODwWpsRek0efK4qzYiertasitjNTd+EZE+xsAYNl
	LZGLVAbCQ2GG/NT7SakexdSqGRJChC4i1nOD3n1rhDz/ctW9r3kAlcWvMd2arsRAjDRG02O5fpe
	hFZoECvLJ473aptLPUmwR+sqWtTE761acib7QHX8Yud9/PBo3FUB2odciWPhQvvUe0nZJwK/VSm
	hfVOrpawnMgMSXLzdSzKwvEN1sCGDQbt1tTJjinU43MAveiACSkdOL/UBxpnPU244LYA/nYab95
	ZzSQuo/ncK7fpWo+wBDrWszbcj11Ol+EvI63kwr3t2M3YcL232N1r8qQPL9YKTnvI1vr7IZTyIQ
	hziBxNosmVz+fNH88xEdCbSBvbDsBPoa8i6nLTiO3885mJBcpYoUx0NVrTsasVMaEL4UXrFe2Pk
	DeHnH7JIDY+y2NmNygHMkFLqzeaSpaQ=
X-Received: by 2002:a17:90b:2ec8:b0:3a4:9dd7:296f with SMTP id 98e67ed59e1d1-3b5e063977fmr10859053a91.40.1796743295246;
        Tue, 08 Dec 2026 07:21:35 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.21.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:21:34 -0800 (PST)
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
Subject: [PATCH v5 04/30] dmaengine: apple-admac: use dmaengine BH callback
Date: Tue,  8 Dec 2026 07:19:21 -0800
Message-ID: <757440f127678a0434fcacc3fa35c590a34b3186.1796741956.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796741955.git.allen.lkml@gmail.com>
References: <cover.1796741955.git.allen.lkml@gmail.com>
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

