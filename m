Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411911;
	b=0RFJrwFvaFctjEyO6ljrkO/cYsiF59a1aBZo6WkSOhhDmMvNeDFhf0VWLhIOcUqTMvXZ
	 E7Ja4omw/VausipCArxUImH74uQChdSpffYIXmwraUPEpEIaJmn4iLEODdNQaKrOjxfXy
	 axF+lxIi8MQ8i2nwWo093cPJpbxD3eS7jZPz8adAWSXCcFeiDy1gTz8oqFVAW2/KiAB0V
	 z0+/cvsuMHxmhpsSFelJdyma15ZZtu+vyrXqMU6lXZVTTc9bUFE2IXbUt7jZyxMQLTtWi
	 ysSNcQeWuX3PYgmeCHjJlcI7K3NFbKS131OSRBosVY7O3kX9J3qjuJDl4Vxo4zezWrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pThmefox150aAwFn0t79LutWxItq1jXtvOzsUPmXcd8=;
	b=w+C3IPvT491DgDKQhHYmUqtJRPN+xbw414a2DTWbgtQiPOX8kgB6FQ2vexq1pvUWqOTo
	 PB/ydKDsz7V/350LPPJpWaWh+xkGeJcazhc1XBeFpHEmrXLxHs2eIOowcxzfuuSO73Ipj
	 8ycg4t6RPQ3Kdu3tEZxNPC712ZLK+NSLg/S0/5NAwU+q67b8ZCQGwHR2JXH9CGz3wD5aN
	 M1PNoHYojSu6MkNCVToiuvuvZTkQK+03+1c1/qlNZFOlNSTaVN96b6lTmk1pxhV25+4V6
	 IZTr2ZDWZQuLg2hWO9SLEfOiOvUP+1+359IpKETDeiRvLEpDRBBV5FqKMM6iIR53pqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEKLXEbW;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8176606A334
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:05:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8176606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEKLXEbW
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-49d05d51553so12210285e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:05:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797411909; x=1798016709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pThmefox150aAwFn0t79LutWxItq1jXtvOzsUPmXcd8=;
        b=KEKLXEbWbR8vTU1bC6/ROE+gw0M7Rzo85XXIKNb1MOFqoN4XCWlYAxcf9o0CYoRPvn
         88l7ebPUGO/gnO74VuL+JAYpJmVvmaKWx/bc6s5E3hQ6sOsfRFdSB+T+AgFOOeW9lnBJ
         IawNQ0ZxzVeiUIvD4zLfdHg4qC+EDWI84X053jOUUGS5okykDxXBWwxOrXYh6SejhEx2
         L5Ke2DCk4e0FFSGgdwBRyj25L/P+ZiclNt1nkhS713ypBmr09hn8b8q4vL7MGd0/fTQq
         VtLMuOSylCMd8jz8kAfInAITgGzhCRBr2jMzWkUVUnoxZaQzgma42hndrgMaJL6icHuQ
         ANAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411909; x=1798016709;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pThmefox150aAwFn0t79LutWxItq1jXtvOzsUPmXcd8=;
        b=ZX74MRx0FKd8rAl/gr42AqXFU2+NDyuEyMEUcMiVjYlDcOfxu9XPXu+nk8KdkP4yx3
         JFTqsos+jDbSwHGIRpHAcK5cq55Qkyox2q1TORatqRF5CMywX2I2VBhuRdM+Go+OMlKa
         I5C3z9ImGPpB2iJQE3l7BjVtyww0zaT1vgXrWZgELu77uEh8kkZweXG21hOQU2vLR0Ie
         72mNrWFvNLENTcvcl0w30ShoD1OLh3xjTXx5HYC4Zpipmo17cBzrqfiGQhhDJgxXqQyn
         K+6A6atuLYel1FEozX3/GJiQsCvGLkRl+gHLNQ3Ar7NMzLbut2UsIkdAKIQio9wkAcar
         TDBQ==
X-Forwarded-Encrypted: i=1; AL+hErFt4gv1BomhuJv2I2Yyu7lAMGoWycKizjIakE6owIMhihYaxlSHT9VzDVtD56E62jT62dMSN5KyomjBBs4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKvTCnvioNyekCKeu1z2ysUddp2onmLov4ii8Z+9tbD/xmE02Z
	SkctCGSNjQNo5HXv8uiAAn9igG3+3KRMgxdgQRwNaeYcRrvrTFUD+l3J
X-Gm-Gg: AZFdTZdA7qbDEZvA7laqCQt1jbEiEr8ttprl0h8vwbZ9zjFwOHhi8SaoVhOobtj9csr
	4hQO/vptcy9aFqLFc7Fz+c3xWx8RGNd2H/oOwZb+3bgK9bVEYIhsbfgOJbCLgVd9sGfL0gYngyJ
	HFEKSMNV84zaT26LuQA3qqST5bGCD11Ege88Nh0Ojghw/BZIbkgkNdvKDL8u4T90rWns6PC/Yi/
	wlnmKp6CqeX8EUL2MkYNG2S+hyA/Qs4SwBb58bVyTr2oRGpgmWBp3nubEJZgOGTGZG5V3lRTHVY
	BCDP42UoKWnKnCTyL3e8PvAGc0/f0Ll70eaSQWo6limJyZqGSdmzUOfgI4igvRC1i2iLGdYgApF
	8PvsSyFxyyPR9MggN9hkVS9HxnhB2SRkASTYM+2ARKeaeC4Qqf16ohjiDA4I+rDQPWfDFYcxibU
	SG/Z3jI/Qaw00q+BpWuGYKVTKCdv1A8lbo9zBrOTdY38R51ZLoI710IyEuFSTi1D7ScJBRGBiO2
	TF4o2pLMG6I7+6nSFX2p2+dFziGaeDzTsgHC7aCNi3xRTzqCkg7f1+Gl4M5NzxJNLtxGgPQihxW
	ZwAdXlhbnrVVKWdmuFGSDTz7QQmThkLid5Kfy+OYucs5AgjkGz/II17yaKACPd9JOBFrHhGgsIs
	=
X-Received: by 2002:a05:600d:b:b0:4bd:88c7:f604 with SMTP id 5b1f17b1804b1-4bd936cc60emr24615615e9.24.1797411908963;
        Wed, 16 Dec 2026 01:05:08 -0800 (PST)
Received: from angelo-Precision-7550 ([45.139.101.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm4013218f8f.48.2026.12.16.01.05.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:05:08 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 2/4] spi: msc313-qspi: Read back the window setup before using the window
Date: Wed, 16 Dec 2026 10:05:01 +0100
Message-ID: <20261216090503.1033030-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216090503.1033030-1-angelo.compagnucci@gmail.com>
References: <20261216090503.1033030-1-angelo.compagnucci@gmail.com>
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

A window read takes its opcode and bus width from the QSPI registers,
which the driver writes just before. The writes can be posted, and the
window is in another region, so nothing makes them land before the
read: the read can go out with the setup of the previous op.

Read the mode register back before reading the window.

Fixes: 5e184658110a ("spi: Add MStar/SigmaStar SPI flash controller driver")
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/spi/spi-msc313-qspi.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/spi/spi-msc313-qspi.c b/drivers/spi/spi-msc313-qspi.c
index eec3a90b471d9..8dca04e84f582 100644
--- a/drivers/spi/spi-msc313-qspi.c
+++ b/drivers/spi/spi-msc313-qspi.c
@@ -232,6 +232,8 @@ static void msc313_qspi_window_read(struct msc313_qspi *qspi,
 
 	writew(func, qspi->base + QSPI_FUNC);
 	writew(mode, qspi->base + QSPI_MODE_SEL);
+	/* The window is another region: the setup must land first */
+	readw(qspi->base + QSPI_MODE_SEL);
 
 	memcpy_fromio(op->data.buf.in, qspi->window + op->addr.val,
 		      op->data.nbytes);
-- 
2.53.0

