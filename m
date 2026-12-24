Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126540;
	b=WkldK6ez3/VHEvtNhCfGnHk1i9T9GMmZ96gt/ndMFUbVTbsf8o6zlYdIUcub55JJdOpb
	 Lm5HFoeokI0Q8UG948nINvbTMaCjDJ9MX+m1acwwJhcAHyEzzRgqQ2TXw+S+MYQ0s+Acs
	 +Y/TI4MYxvK0WMfGh6E9vdMahAeC2UVHWDnBnlav6Vdcs8rOZeR/3adzettH0+Hrah8RP
	 f34pptCf70ryeQp+RS08qRs5qCB2RNp8Q8lt4HV8mz2+OnyqBsWdzdaDhXKWPvwSw0OHx
	 PBXxTeg39exbORugnE+Oe7is5SXJ51N5RPss2veo3MuQv3czWGjkxe0pM03GX83/zRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Vg8GdqthJhN3BC1A3gtpH7UnNiDy3OO3QzX1s4AUUYo=;
	b=lTSI/FFk/Mf97e8zz5TypfoxsA+bp/gRb8HhxcRSpJ9ElFNN4fx1Lbq71D7zGVJkbnyP
	 gY+Ru+Y8ihO5C1i6xmzMkyt06HLDMd76qatzL5Us39oceE9u0luanJcR73H/iv99C/YNl
	 7jxJqFQDu3TrhStaXk+NxopZi3BNOeoDAMYABP6JeHtZlcISKGHSIVnwecsGAh02DMi5d
	 prSR9nE+9i0jf1qD+2PrT93bYmz6VyJEmFAhKrKQQE5Uavzdh44IKnY62iNldDd2WNiPg
	 jSSzK7zo3pdrdeaQlejLQgvm4mCb9qQTQr8Enrlj8CpgqqjNJ29/cJjGzmOvuhsoKCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ZNPTq9S/";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 819B6606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:35:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 819B6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZNPTq9S/
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efce28383aso1819685f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:35:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126539; x=1798731339; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vg8GdqthJhN3BC1A3gtpH7UnNiDy3OO3QzX1s4AUUYo=;
        b=ZNPTq9S/iieyTKVJMwWtDHQ8c8/SuV2t2wQXRwWw7SXpXCSnwN4d6gDCXtbSZHxxEy
         PBQ5Xk91tCe7F//v3+NMcbXXLnCgvBtgNQtnTX1i+x43VSdWWXXOny5C6Iv6OlS45iCG
         SyCVGQT08wJ4eDCAfKeB9qdHD9gzi71QWFEaHG1v/p8msaLRd57zsMG0WmEA5tTbjrBd
         hnNYCe7Nl8mlN86Lbrk+J0XcZe8V3qKbspa4AZQayqQGyt4uMuANsC+WV4oP5FuUi1xI
         /eg3XyhcCOJ6nlytsjReHBvvq1vgOA3WAENpkGdA9CM9dAWLU+SZktbCdKc2Lbg8mrOt
         QaUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126539; x=1798731339;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vg8GdqthJhN3BC1A3gtpH7UnNiDy3OO3QzX1s4AUUYo=;
        b=yF+Yr2Q98Z5U5hNj9AvCV93fSmYrEof1m0ZkYlv+s5A/GZgP6aiQr0hWISugiuN5gJ
         k4wMqFu/O+eWSe7JNkjIcaCuxlfnJ/QGOuW2pzogusYu1+ZO6ykylOy+CMbBiBUpxrD3
         ZTC7SiaX0PtXcR50xwSCiVThT/QUiXsGuXH9cfrKlu8i4AJuTgVGQTEgXh8+nJHVJ5CW
         gjiC8YNONibK3y42F1kOF0DyEcyRA0zhNOItkDQPDTxC91yUXMNXkSGg+NNwIxks2KkP
         FkPUJ3HQgRgVPqnlDhSURHRC1B2rhBjPxVIrM9zFST+1Qq5giCm9F/S+uaIHItq32EIa
         0M8A==
X-Forwarded-Encrypted: i=1; AL+hErG7iAUCZYDAOpWo3HWfbzCFsSlD2UkdEAPGcTOxzgtr+9LHI9gAOBW3gKBLwngINfdDxJCbgtJI/NbjMUo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4Zhwl2mNYSXeku9VazE0kmIQPXw9kINaVxCDdjQ4UeBsZaTiv
	VnRZnbwZPSueVgMOIwgwAKSP3GwCB50cq46XxcE4qXQu5YAgsRy8vBNg
X-Gm-Gg: AZFdTZebHJc4FOOkbWkV7n9U0VKBFsBvtSjL2237M4oJnh+kaoPjf6qKUGtTNcKTr5s
	9JnLsHGmr6mpt1qmrZEv65gVuAIRQe9WBpUmB+REd+FCuSi4RdWW3C/m71G9Knq9+Hh6G34DBLw
	iByxyavBm85MCX2ECY8mTR2HwHMdMRwUaHnmvEkDn1OTreSPReKaZOPb2nofERHhCeXp9lNhhfF
	FZmexynnIcPQ6W2XA4rFuCKuqUFzUwkwPuxeOeo7EGGench+UVKuKgU83FhPa9RIRAxyHtL2rFm
	96HK2CESqNBj5fnCHkKmWVkUqWJqcMfUfrs+3N5ILr132SVUcD1N3rP/ZM4YlLwJRUFzfhQSxqC
	rre1Jyd0GsOcGcHKZ1BPRU3HkXfIth0QECnFQb5kKwli7J/3VfwYrYDS1QC20sK9x+pSw3I6gpd
	IRtK4b7KqVBrDKEaEZnv0veeKsSuBsdtPAWMl1I8GGSSpI6dCh0R9aJCAo51o41NZnbGz+V+Cpt
	wRIqoBgpZBpyJz96zv+pEzQAFSv3L/WnMAFQtoJ8+VhaBd/FQwfJgCxie0hByZQPKsfJPrMmTfA
	Vep3nEzeH1RlAyoW3W3YD8H7tLfjrTvaUtH+ckIsXOgqHW+tj5DL5ZnX1QKFmhdp8J6rv4i4YDT
	qTQ==
X-Received: by 2002:a05:6000:40e0:b0:4ef:f30f:28dc with SMTP id ffacd0b85a97d-4f005ffb7c2mr16111342f8f.26.1798126538821;
        Thu, 24 Dec 2026 07:35:38 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm17846705f8f.41.2026.12.24.07.35.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:35:38 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v6 0/2] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Thu, 24 Dec 2026 16:35:35 +0100
Message-ID: <20261224153537.321345-1-mehmet.fide@gmail.com>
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

Patch 2 makes a NACKed DMA write fail with -ENXIO at once instead of
-ETIMEDOUT after DMA_TIMEOUT. Patch 1 ends a transfer under the lock of
the interrupt handler, so that a late handler cannot end the DMA wait of
the next transfer.

Tested on a Colibri VF50 with PREEMPT_RT and with lockdep.

Changes in v6:
- 1/2: handler lock instead of synchronize_irq() (Sashiko)
- 2/2: read i2csr under that lock (Sashiko), Reviewed-by dropped

Changes in v5:
- 1/2: new, synchronize_irq() in i2c_imx_stop() (Sashiko)
- 2/2: was 4/4; 1/4 to 3/4 are in i2c/i2c-fixes

Changes in v4:
- 4/4: end the wait only while I2CR_DMAEN is set (Sashiko)
- 2/4: no Cc stable (Frank)

Changes in v3:
- 2/3 split into 2/4 and 3/4 (Frank)

Changes in v2:
- 2/3: new, unmap the buffer of a terminated transfer (Sashiko)
- 3/3: check the acknowledge of the last DMA byte (Sashiko)

v5: https://lore.kernel.org/linux-i2c/20261215182952.2883404-1-mehmet.fide@gmail.com/
v4: https://lore.kernel.org/linux-i2c/20261208181036.1795541-1-mehmet.fide@gmail.com/
v3: https://lore.kernel.org/linux-i2c/20261207172344.3616028-1-mehmet.fide@gmail.com/
v2: https://lore.kernel.org/linux-i2c/20261119134225.265242-1-mehmet.fide@gmail.com/
v1: https://lore.kernel.org/linux-i2c/20261113073250.1037215-1-mehmet.fide@gmail.com/

Mehmet Fide (2):
  i2c: imx: end a transfer under the lock of the interrupt handler
  i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

 drivers/i2c/busses/i2c-imx.c | 77 +++++++++++++++++++++++++++---------
 1 file changed, 58 insertions(+), 19 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.0

