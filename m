Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962336;
	b=2ItUCFdi+ljylmxkYnyo+kunu2PnlSaeQ5qtaRnKpxchvdiw+OroDGrILRBDRPsVHECC
	 sDFZNigl4a0jZ2DO3aO74t2ENnieI0qdBGwhTVe8vMizxS+QNzn6OA81jOnmOnegA5KvM
	 lqfx2hbJZUBvLfJe2rR6nNAnqq9KNq3zEZu2A2lXcwRLebE88+b0T14UiasauBVQv/fBY
	 M1O0N2+BdDL0oOgPs18WFTW20wBK45tKIMkutqH7a7NZL5kNVRa7srTKlzTMKRN03xTOq
	 PnRLgXuX+eu1MY+s/sN+7e1F1osaUu8xdHyAmomboC4p9w5ALVH21hxiSa2GgFML5yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WnCQZMBaWI/1Wii7/m0vF4sP2psOHc8RJiry4nsFE58=;
	b=OOe3cv8IEgZTq0y8OwxU5jQ9czKXyYWXQHLdsnWp9og12BsVr5WciQpOf3ImSyKecaN/
	 Ji7k9+oyn5ZE8uU/hEXG2QjPCJKMPFn3dFSyHg+Iivi2nr43FBLPybFWW0G0IR9gCZSsC
	 ngD1KzoktPBMMBcMKxOnDQeMhTfzrZyjP+mXQx6XFUm5daXReQQ+ucJ+cON2WnLGVMtqD
	 drpxNNWeKWiSyx1BtWGmdQVz06iiFxv6PHuYgzzv4QfAE3ptmhnNyue2oRA1nLmGqzz6t
	 I5ud5ibDltmIn7HFdJ3dUKg6bG5v3NqUMA1TYJwmBncFcBgQnLG9RCQ0v/NFprEOF0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D/tJwnfG";
	arc=none smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2AB4606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2AB4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D/tJwnfG
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-9a35b8802d8so480772241.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:58:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962335; x=1798567135; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WnCQZMBaWI/1Wii7/m0vF4sP2psOHc8RJiry4nsFE58=;
        b=D/tJwnfGwZ6GuaJ66EKnodoLDZi70xr9n3ULFVa2QBbLHtvE7ON7WTrYIex375k2zU
         XF8FNceZeS3S9UvGhwKAmcTOlXB87lrjfWaCJLcYD86Ak2LNvAlOmyZdcWsvhjpWxOQy
         a7O2hJUscg2s/yEUdNYsSvUgF55EJENfSWUKmN+JV+Nirh6Prh3EjXieoCH6C5OX75k4
         O0QJVyftku7NcTaKP5Dj9teSRnseYV8jDYo/RA4xscf13MEwy1TUls6QNlEgiQ3XvhcI
         ot/2SeTxTimWxTWoFCdkAal/N46rNGF4yGwX4WAEQEJM11AMD3weqloGYQjSDpDT5Vm5
         VEIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962335; x=1798567135;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WnCQZMBaWI/1Wii7/m0vF4sP2psOHc8RJiry4nsFE58=;
        b=AXq+dCO+aA+gPUxPgbPWFdguJHam4iiDu2ZsaXTI2xyHcAPa4rAXckh4BbszqYMVks
         h9XY35zHMi3vVIZIrIGepWXEc5Ag+RQ8h3K6DfjylcoHCgDKzTeHLDHKdi74EIGUZckI
         DgDip4OzfLe+qiD62/DlWksTnWR46bysmkqE9Ws0AhTAWqlMUGEttHbDdl9JEdIa2yyO
         iPA/S/Ea3aAm8Lh32+5eatgCKsj/9JCheqvbQdqqrUKs3rEAeWhKyQH4AheSplJkK90R
         P66co6S35Z2AEtzmHvbS43xPzN8lJpJqVSYFmp2bPSFMyD/3TisuNny20fzeHTNcaWOm
         WE+g==
X-Forwarded-Encrypted: i=1; AL+hErEIIdD0i78pQt1viEaIGjhVUlqXrUo2IZkcMwPAz7k/veQ9RIokQVAoRh2UHwBsT+3KhjY9e3UdzhCRW2M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaujCI9e+IckpZ1EPXDKzbdHiG99UTBiAte37Tyw3DQGbb8Ivm
	aH2cbhQrdKKfox/LqyXHN+ljLrxIHTs0HCEPJJavyy+poG6F0WaSoRlS
X-Gm-Gg: AZFdTZdLA+S+qXuiLtdD7EKRLnHbvxmt7VuVhKJwWfXyHIKGUh7G5bEs/uqBihLNpew
	n61Uv5rwdVFRYNHJelxYENzyETU+2hYTL2miOoO9+F9V9beJx+0nwDqkr9JBtYwBfZ50FkOyORH
	gfFJxHOl/L0IIpbl1slaZVRLOLpkMlGa7U0o/99N4PQyzXC2f86JAuOeYGcFJao7iuZW5ENpBqy
	UmmXEYrWoSaKA7gKlm8/+7q9r70+0eZ2rBBkpMrfMTwr15YtdTlr0dm7r4hxMKEQXwuRlFNlFf4
	UhjPOhwWb1Mbb5Ab/OOIzW0f0zdpC2QPaGvh42FNXoa/AhFgdqCEDdHjCsmouTAMmibmASIxgjv
	YFCtFqmc0Uw3oXSbgbg+RD9TPgFAjbdxPBvpIeAKezFqDy7OD0CwozhcpK/SFPHV/Rg7yZxOtAO
	jdACnxwNfHDIaIFGgOSXgIXOJu58iagR6W57VIzs2eoapb8W9yYlVU8m/DE45W6nmOlGnAled4a
	x3ICkNLfmAIHBQdcmiSJZk/EufmIZAAr/3kBdvvXNzdFFTBbDhl1PzgOGsfmDVbr3oeJRq5Pa6h
	8UN8yuyObebNW0qQDV6U00dQkUkcJcSp2/8idE95HzUExJ0RmHJFpfNgk7tcJB8zuVQ0d4C9QPI
	oj1TxP/LxqWXax0OCp0wRbi+wZaVHOjf4gtHaAtoaxF363m/ssLxHbfUoCz8RBLNJ34ynaz2krK
	8=
X-Received: by 2002:a05:6102:38ce:b0:7cc:9a7:7b83 with SMTP id ada2fe7eead31-7ddc0007f3cmr1298594137.15.1797962334597;
        Tue, 22 Dec 2026 09:58:54 -0800 (PST)
Received: from kernel-test.us-east1-b.c.kerneles-bugger-518311.internal (83.151.23.34.bc.googleusercontent.com. [34.23.151.83])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd9089d0a1sm3261201137.5.2026.12.22.09.58.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:58:54 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: kelvin.cao@microchip.com,
	logang@deltatee.com,
	vkoul@kernel.org
Cc: Frank.Li@kernel.org,
	george.ge@microchip.com,
	Markus.Elfring@web.de,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [RESEND PATCH v5] dmaengine: switchtec_dma: check ioremap() return value
Date: Tue, 22 Dec 2026 17:58:37 +0000
Message-ID: <20261222175837.8022-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CADy8qZhLv0iF16-qLUo45-_uwmt87WEVa9ce35Bd9sYLJDRGdg@mail.gmail.com>
References: <CADy8qZhLv0iF16-qLUo45-_uwmt87WEVa9ce35Bd9sYLJDRGdg@mail.gmail.com>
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

The initial driver skeleton does not check whether ioremap() returns
NULL. Subsequent accesses to device registers can fault if the
mapping failed.

Return -ENOMEM on mapping failure and reuse the existing memory
cleanup path without attempting to unmap an invalid address.

Fixes: d9587042b50f ("dmaengine: switchtec-dma: Introduce Switchtec DMA engine skeleton")
Reviewed-by: Logan Gunthorpe <logang@deltatee.com>
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
Resend to correct email formatting. No code changes from v5.

Changes in v5:
- Restore the v3 error handling.
- Keep the formatting adjustments from v4.
- Correct the Fixes tag.

Compile-tested on x86-64, Linux v7.4-rc4, with W=1.
No runtime testing on Switchtec hardware.

 drivers/dma/switchtec_dma.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/dma/switchtec_dma.c b/drivers/dma/switchtec_dma.c
index a386c3a28..4104c7694 100644
--- a/drivers/dma/switchtec_dma.c
+++ b/drivers/dma/switchtec_dma.c
@@ -1262,6 +1262,10 @@ static int switchtec_dma_create(struct pci_dev *pdev)
 
 	swdma_dev->bar = ioremap(pci_resource_start(pdev, 0),
 				 pci_resource_len(pdev, 0));
+	if (!swdma_dev->bar) {
+		rc = -ENOMEM;
+		goto err_free;
+	}
 
 	RCU_INIT_POINTER(swdma_dev->pdev, pdev);
 
@@ -1339,6 +1343,7 @@ static int switchtec_dma_create(struct pci_dev *pdev)
 		pci_free_irq(pdev, swdma_dev->chan_status_irq, swdma_dev);
 
 	iounmap(swdma_dev->bar);
+err_free:
 	kfree(swdma_dev);
 	return rc;
 }
-- 
2.43.0

