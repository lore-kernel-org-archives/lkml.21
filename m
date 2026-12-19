Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721047;
	b=UXfa/yXhX4YNRODI2BS5UHcsim/tvV/Fsy0EPM8yMIUV9H1jzSYbVFvLKDmU+6MSQYa4
	 9++dgGXFxtM6KDgRnstRHmQziDyTWZJLmFFv/geGKnTv1TcLVKmO1XIUMWuDXAlAt5EV+
	 pMCshlG9NNWoqTWN6Z+DGeStayquv10P4UWTfAKWInKqzwuD0DE/u1WODXqEhDp+Hl6u8
	 8vCofRhL0j21egNcpPD+Macd5E2JziluODl0LeXHZZ1KWVRV0Wxudx7901Hj4L1q4zuGv
	 HJebE+OKOhiJq/0y6njeFCRS+aZhjeWdvrWzCCTbOgdsqBzJP94LLSJi0Nnh8aCh/FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xlJRIrdIEsO3OQmmomVzRtkO3MubMC/BcjW1KMBdgV0=;
	b=rdGU7nwzRwjlWsx8xjN1cORfLJSiQqjQ2qJBke4JNy3DM6+gtu+pWFu/bPqpcWQKYKqR
	 1j8aWSCq8oVM2hXZb7E+J7ZkYFiq75Q1duV5QTNxSgwubz7dTTqanUAuN6743qCDi0fvZ
	 qLDvGdGrgHK5h8ynDhOrU1pvCmbChWlG4pSx8dZRW2WjaGtusKTn+VWgVprcdodTQ96f2
	 nzp3dXssCWg87a3LZWv5IjA/rFwt9WVARtSXZwZHj126J3LXHiEeDdTyC5FbDNcIfRoE7
	 jUM2GCW3MqPNmm4pwYusErmKtLdiMpAYQGASVmiTxfaLl1olrLNX9QFqofVGGlq01xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xsxcqa2m;
	arc=none smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5249606A334
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:57:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5249606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xsxcqa2m
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5f038c6f3beso1133375e0c.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:57:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797721046; x=1798325846; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xlJRIrdIEsO3OQmmomVzRtkO3MubMC/BcjW1KMBdgV0=;
        b=xsxcqa2mrdhxmt8NcmDaIe/YrcJL00UOZkcp/CxXvYC15QlNqALiVjhLAdyBt/237i
         8OnUO7dLfvqYQaCdwlpxWQe1gWMamPf9iHjyfR9AEkH9TTYFVq0p12bvft+T8wMoXygc
         0Q7wsDvULQQzxNs/HAT7T5NE1tNPylKGPNcroD9iz40TUOAPT3QV5BRAD47UNSAVkkji
         5fZ2Mc0dHc7XldXn27ofYprNdO0NKFi7PSlK5ceRh21KJDSuSRkCnc5gxSJrmZ1NJayk
         5Jtrt7FOWE7kcglqGsX/DxxjyQhYDPtxYpri7Ps4sH/HcEPXiOQ54A+Hb+ZRsBsQNXL6
         Grtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797721046; x=1798325846;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xlJRIrdIEsO3OQmmomVzRtkO3MubMC/BcjW1KMBdgV0=;
        b=mPQ5RK/mazWUBT2Nnfa4BLQ1LBURAv7lX3wnHY4iSyC0GEzr2Tr32SjYE5RXwt8Ljt
         iBlM/45PVjEN/KfOyQEaRl85wLr1RbCz+YV6FdNlkABA7JDy6EG/24vNy1Nw11f7Ympk
         pS9E8YdRelsnYLu6rV7MS9blD0QBlH6NZszKhtfEn86PzCxGPyjONtnsR4Sr/nJiSNld
         V1ugxUZMau7+J3SQSbYH/+O8cpCQ9uW1QHTBNXDtVGZrOwRDinyOD95/RYNEphdXdCNj
         g0DB5RQ6zaVVE6ZZTZ6HyvAYUzj8qvccn9ILSKDQsFVTg/LV/XUKT0qe7lDhs0EH4KGt
         bd8w==
X-Forwarded-Encrypted: i=1; AL+hErGG7PMkN6Ui+FJX1TLKAUQYmMFt2Zkz28uj5Cx9X15JrUp371XUZO8id+hD+dRQ9R4c0TOyYTDht+77p2k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpEgDH4xrfFFbdcnV6vB9+MxpEBUlXWHT43nc8N/6lnZ4tAM4h
	ISGViHYTli9Jmy0Ykk/H03UEtQovnv9M3iCxeIZ9uVcJwX4s6wS18mmZ
X-Gm-Gg: AZFdTZe/f/zuvgQf82t3VytORc6BjMhN7jr5A2/v7kvL5nWUxgIvkX8/hZ9wcSplDy3
	fhZv6JJFELv9zdP9OcqyqrMUCUKhIAwGnB+9z2yrC9nDYHaG8gRgio1u+t6hRTEb1ZzBp+yhmoC
	ZKtcan495q3f7pPj9GdAaj2dCH7DLxw7qouT/V0Uisf/zSE3kfa6Wm1taKdMXCk5FbHbx75w0Xi
	sCQ1pRJ3k9Q3f3MqAKMHcdD9N/1pm8G42SxcIGaFYYnHzaxIshBlWACF/h8Rw7q8aa34C2QVzsH
	Q170+BPdSkPKxQNdh7z44mKfgArGk0k+EiIjZIrqrOuTvIMaAMZpHyT2as01MItySFrkWD4Sm4z
	HX1fNrvAHfZXSR+ISovp0mVBbxp6M/zP+yUWhMrRbfPECWWWP7wbPcTOPFk9dmKAy2b9CflfH5u
	UvvcTntJpshbAq17xhxkuIO7FM6M0LFC6w2F/sqlVrMkLIdETqCo3Tx6lbshuFfIBgz7KqVzo6n
	ZderPW9eC5m68geI7PrzAyl0W6tWiS3QRbM1zpP8PMNKHiD/QF0Cb2pCjXvDy99Mszd1UWB2ooC
	XzaIZX8LplPPe0f2I44jnqKcjSPFxDfYWse4+/7MA355ncFsJcfmdW3XzlmSj5d2unDPBfLg0Fg
	++9Nb8PEobC6D8/ojho8wjUoU4sPiJkQwDvNQb2r9sIepYlq6S1rZJOPUwS/X0SqdeOs1woHCEP
	D0hg==
X-Received: by 2002:a05:6102:54a8:b0:7cc:9f01:1378 with SMTP id ada2fe7eead31-7dd92ee61b2mr559302137.1.1797721045732;
        Sat, 19 Dec 2026 14:57:25 -0800 (PST)
Received: from instance-20261219-201330.us-east1-c.c.kerneles-bugger.internal (12.7.24.34.bc.googleusercontent.com. [34.24.7.12])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a359247423sm608139241.6.2026.12.19.14.57.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:57:25 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Kelvin Cao <kelvin.cao@microchip.com>,
	Logan Gunthorpe <logang@deltatee.com>,
	Vinod Koul <vkoul@kernel.org>
Cc: dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH] dmaengine: switchtec_dma: check ioremap() and put device on error
Date: Sat, 19 Dec 2026 22:57:21 +0000
Message-ID: <20261219225721.31549-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Fix two error-handling bugs in switchtec_dma_create():

1. The return value of ioremap() for swdma_dev->bar is not checked for
   NULL before dereferencing it in readw(). Return -ENOMEM and free
   swdma_dev if ioremap() fails.
2. dma->dev takes a reference via get_device(&pdev->dev), which is
   normally dropped in switchtec_dma_release(). If
   dma_async_device_register() fails, switchtec_dma_release() is never
   called and err_chans_release_exit leaks the device reference. Call
   put_device(&pdev->dev) in the error path.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 drivers/dma/switchtec_dma.c | 5 +++++
 1 file changed, 5 insertions(+), 0 deletions(-)

diff --git a/drivers/dma/switchtec_dma.c b/drivers/dma/switchtec_dma.c
--- a/drivers/dma/switchtec_dma.c
+++ b/drivers/dma/switchtec_dma.c
@@ -1262,6 +1262,10 @@
 
 	swdma_dev->bar = ioremap(pci_resource_start(pdev, 0),
 				 pci_resource_len(pdev, 0));
+	if (!swdma_dev->bar) {
+		kfree(swdma_dev);
+		return -ENOMEM;
+	}
 
 	RCU_INIT_POINTER(swdma_dev->pdev, pdev);
 
@@ -1330,6 +1334,7 @@
 	return 0;
 
 err_chans_release_exit:
+	put_device(&pdev->dev);
 	switchtec_dma_chans_disable(pdev, swdma_dev);
 	switchtec_dma_chans_release(pdev, swdma_dev);
 	switchtec_dma_chans_free(swdma_dev);
-- 
2.43.0
