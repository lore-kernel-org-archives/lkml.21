Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753441;
	b=2VTfYi2IuZzJXu06E4sxR21IIgbYb971BNXR+oMrfuhRNPkvdxbQdjT48Tsgi14ld/yJ
	 RpJ/lxg3QtoavkqL5EhxWIxrzox/RI4qmrJBdFZjC6KM7Zj/MvLUcbIpSSFEPRr7BmH/S
	 JtIDOhu53IccnhnOpB9kv/PqLwF6uR0luo33sr6vSFX8ScWiqM4NXClZrPi9kGG2kIp73
	 CkP4rTBLGqu9hmrxyTrU4Nm0y0LgHOrlSXJz7RkrzZXvgOBKf78LIrGXuBsalipsYvyxe
	 818jkH9phNvhPB9RvLv0Lg4f2sneumWekGDpxfsng5h0DzGKdjItiH9OQvB705X9/CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NXxas2puShyRC5cLcNXs1HhblJuFeee3PLdc0KlOwME=;
	b=47lj60Ks1+AeBAZ6kB3kiZzNOEb+Td3lQBYdVedKRD2Qs28Y5VClKLCmLN7UUOh+uPOe
	 gM1mpHt0Zzqc5Fxm+SzmatO2WuLCGe2Lru4trHpopZDoqPZ7k/GujHIa8vpaI/q5WhPTu
	 2ARd/FSsfwaD7jCz18XUc/eTxRMXlUGxG0OSt5rZzYXf8hovGW+2iO0YemkDKPj8ncS03
	 mt5Br8Xuc26ZuZkp9yxX/n6cUDb0zLBi8aZdgtN8uLpwK1iSxAoxSyhskrog8dGwbqYLP
	 klgPfeUU5mGjBiWOvnWDzLNxTAbkIUjZBriXT5kauK4HO1KcolFLCdqCCt0sgcvQnxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RTCMNCNV;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C163E606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C163E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RTCMNCNV
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso179615e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753439; x=1797358239; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NXxas2puShyRC5cLcNXs1HhblJuFeee3PLdc0KlOwME=;
        b=RTCMNCNVlnCUBttzZnyRwxOehO2/vC0uUHptrWZ5hTMkl/j+7lpDmhb58CrLxQNcbG
         hI9D4WqZNnhnrT6d2xJtCJQcoqo6pdIntZRzHqpycNwhbKwgFT4ok9yXzsg17yVj7038
         tYym1C23oApYFWIquh7mQN+dSpf7NwOQ3bX6QqhrstEnwtuyLdNs5QYs/OePoK14BbSl
         Px2nAkqZ1fdSqeE9BGm5ngHy2DK4BHH0CUNLJGZFHMNzXtElVZG4yNQZ0lfYPcgrOpqO
         XRd00j4LOvvCQ/eKj8xgebLHF0fg6Gi2BF0ZiHamho/1imq+7LyvDB1K1zMeptfVsZ1r
         fgNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753439; x=1797358239;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NXxas2puShyRC5cLcNXs1HhblJuFeee3PLdc0KlOwME=;
        b=v3bbkVJIEpQW/uw1SzpN4CnwrZU+8YEt6C8j9qKYRga9IMzj83lkTGaJCS5tbKVPpT
         nF1xIm7EZie3rebIPH3p6MGtdvCHMjpPN7BxbyI5DE003joONp8lbMXh7fBpwMYfjcYm
         wfsjF5lq3oepj751xm8yzdEkeM4V1pmNa9LDVLWy1kZWLbo/6jFpfYuzeNlehvs0XUCF
         //1fB7Ff8P2Hz3I1mWnatAFjrM08mxkxE1s529VHMyeSfGvq9TvnmcFKMEnJQJuEvexl
         aIOXW58A4r0SU/yJo0rbVxC5z51VfUEijnkVDCrDWunnXXtPXy0D+iide0RtwpYEf7Us
         ir3g==
X-Forwarded-Encrypted: i=1; AL+hErEJY5rSQOtkEJaWKmCI8iv4NSUUjDpSORYbM+SQpkyreoT2JfXO8UgbZ3a8mfUtgUFba4MTm8re6uX02kI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9807NUhxsEWr6xn1qKRuxqkM/KUuvchgoX+tVMUna5lC/HA6nb
	Q9jEF5JAnX6S3j+dDUO0DiSjWTCH1ZCNLlRdRlvWkdiziwJCPV7xQ47T
X-Gm-Gg: AZFdTZejdYijck1AqR4Df0AiVkTaTwELmJaB4MS2NZHZEtguCc3OP36YVZfmmLTUvZA
	6RB0DuUBPwPjNmoyfDARh3fzy9goYmXVfdjNBCN4q0U8khb2+FWEaNBv17EEq3tDICnYbCPDZvk
	8syYLMu0RQ7ktphroJwzrU4KVQJak6+Y61FJs6G8enFHXVRoCM1uZiCdGcaZw3NpcwT3T8MA7zv
	Ild+8nZlPU7Jce8eoC/IjCvzws6wuhHtVvs/3wM12cPROXKCH5Y85Ix1kBg4vKYgYghQktYiRDm
	5feJKdx9h54K7ncEom8p/PCdOjQVkQeOWSxYwr5Jf0WLKm4mXFq77fKiMnR44I5UiJkVlBsoMYf
	zDdm+xJlxH4g4SBx1MKtnmJoDVlxyAVk5XzLD5Szn95A1v+/6N15G5QcdDRguTaLxuK6KQ/eLKv
	oS0byYemeZTKSF78QbIMqZfmYK+sD3DIsIM1E0XpK3U64obH0qeYB0bFkLQUg8MH2zvy1WVrhN6
	xWTfKwODEy+wWJyRgffRgQ01h5zD3znvpyBZ27STNs2BBc+LEpOza/w5pJq+Ew+4mkC7JHNHt5o
	JzztDfRl26pgvCxVBoLWOA0rfvX//JOXdD4=
X-Received: by 2002:a05:600c:8116:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bc0ed39842mr2871125e9.27.1796753438878;
        Tue, 08 Dec 2026 10:10:38 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ecb97a8sm2446845e9.12.2026.12.08.10.10.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:10:37 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v4 0/4] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Tue,  8 Dec 2026 19:10:32 +0100
Message-ID: <20261208181036.1795541-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

A DMA write to an address that does not answer leaves the interrupt
status behind (patch 1) and its buffer mapped (patches 2 and 3), and it
fails with -ETIMEDOUT after DMA_TIMEOUT instead of -ENXIO (patch 4).

Tested on a Colibri VF50, also with threadirqs: 500 NACKed DMA writes
all failed with -ENXIO within 25 ms and every following read was right;
without the series 124 of 200 writes timed out and 163 reads failed.

Changes in v4:
- 4/4: end the wait only while I2CR_DMAEN is set (Sashiko)
- 2/4: no Cc stable (Frank)

Changes in v3:
- 2/3 split into 2/4 and 3/4 (Frank)

Changes in v2:
- 2/3: new, unmap the buffer of a terminated transfer (Sashiko)
- 3/3: check the acknowledge of the last DMA byte (Sashiko)

v3: https://lore.kernel.org/linux-i2c/20261207172344.3616028-1-mehmet.fide@gmail.com/
v2: https://lore.kernel.org/linux-i2c/20261119134225.265242-1-mehmet.fide@gmail.com/
v1: https://lore.kernel.org/linux-i2c/20261113073250.1037215-1-mehmet.fide@gmail.com/

Mehmet Fide (4):
  i2c: imx: do not carry the interrupt status over to the next transfer
  i2c: imx: wait for a DMA transfer in one helper
  i2c: imx: unmap the DMA buffer when a transfer is terminated
  i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

 drivers/i2c/busses/i2c-imx.c | 57 +++++++++++++++++++++++-------------
 1 file changed, 37 insertions(+), 20 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.56.0

