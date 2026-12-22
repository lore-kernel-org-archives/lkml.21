Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946509;
	b=Mzn6ZUf7LsvKJlclY4j9Xxi5gZ+TGH33O9wKwRMFlJCj+BPKc9B9xQhog1aR9Cs0ZxG0
	 NtujrvBYd4iCv47nVPZqoAz4GbBN/DD5H/v5a9gwfi17D4izqusP8ZtTJp7Df4fqYDnwL
	 UbpGEHzI0l/PXRnLPSwd268kNKjcHe61OADehJefAJbnfe9qBVCM/9HAT+tMAvkOpzg5y
	 siUNwjlZCzvttyfIOJYAfhGgH60CsjxD1rkFTP6Srzl9B0uotfzjin5e4/QQcheGZdht+
	 zOcycCvii3yqqvbkiHPu9exK8Y+Ba55e/UE8rIaBafsHqj60voMiuFeHhRvDwU7BzIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MxmT5oNnKXaOaqRTqKwIoqC49TNiE5si+FogIk4fvj0=;
	b=xvOkzgAONh8YVzmudPW5uz4OnxP7fBjJOBZ7ae84pSUHBaX/LtH/nKwdGT+kRL3FZpix
	 jku9othAsxPaWBcI7U9lDpEDEqNl3LrS9BVIfPBhtCtMw2g3mulJDGzvK56YLDjeo2u+G
	 thA7m5sHrSlkyuJwTLUmWa0X4i/iCZuMmaDSsd9s9jVcXpzDbqrT5XtmFq3Sp87mgFbdJ
	 OGlB5Y6O6sdET6vQBdXhlDYvaKGNnvoq0W3TmkgarF/yx9vcre8RlZw0SAc7eLtbGRtco
	 kP7wk//p31+CEoI+/wJY3OeBTzH5Ie0kPxgbksfoOTtAMAI8g3EKBbhzNSDFeU1hTlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XtAnzgqb;
	arc=none smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B71A3606A687
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B71A3606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XtAnzgqb
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-9a3962e0ca3so124221241.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:35:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797946508; x=1798551308; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MxmT5oNnKXaOaqRTqKwIoqC49TNiE5si+FogIk4fvj0=;
        b=XtAnzgqbRnaKgfWhdYKvttE9tvBhggkRCVEYFBhV5BsErGICfKpXnryunMJUOLM6nm
         P+hEbu75q63NMkjTxKoNM2PSbFWT6KGNycllmQaWlAVMB+zAwD2n7lGn4FBIapnxRCyJ
         yJtf52vAleBsY2vFBEwCnqD6Y1KkLuUIVoX9slotAjKToMa7cOdd7q85YJxZSEl3HWi2
         nxuj7JbxLldsORrBv2XOwEHoReFsk7pn+9QO8XCo6hz9k8Eb3y00frgxWrH1+zucd5Qy
         xFTCO27ZmVh7zmf6+fCa+XXfYd0zEoNgKASIjCiY9uJW6Ji0XKFQ06kuKRkygz8S5cII
         4XxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797946508; x=1798551308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MxmT5oNnKXaOaqRTqKwIoqC49TNiE5si+FogIk4fvj0=;
        b=RsuulcdTYkxKrUhQWtfuGrGtMlUBLCoA5YULgCCqls5/tkW0YB71MBXH1qkQwC7cxD
         N9xzRnX3hoga1+3Lcfjx9+Y5jWtXQdwK4r+lVsdUF3/n+9M1oQkcazIuMjsOgITK4Vu5
         lOJ5y9GOQAo4pEqRNJFN8uKs9jQ47+9qrw7xwU0bAxGxRIjjsN4TH9+1Rqj6xFfAvHBw
         rZJEH8DvxC61T7o6Gxy4QeF/CLVcl8xMkDktRpM2rXjaBCaal/Vn4Rqw7jEcfFX2Iwvx
         YbB9qOISECqDU039UkwHhOVY/bPVFQVMUtoYyT1ZNx4P+evHTtEvhtKQz8wsDk2dESC2
         fz/g==
X-Forwarded-Encrypted: i=1; AL+hErHEUj3x0hm/aO1uykgOQmpYCgbbVQGzzgNi1z7uZFudGTahdci3HSxQ9wzfpr6sLoYgChrzV8wPMe3MmDc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+vbvNaEIsRoDWHv12VBLnwDcwEa3nv/RStq7qZ9fTvPj+1kMU
	nHwi5fWtxfbofMcvtZS7EERVHEVupt1Bgs++uUZnlnQld3hSBPF9iBDu
X-Gm-Gg: AZFdTZf7fFcDrgevEZHTNuo7WB8SmpD/jV2H4If8w93+lkPE1rHjvdxqxpcLnRpGQN3
	/73pZhcocfayC/U8IYr1RfaCYsMDeNQtXYfRtQwkDSSqQgzAiDxhBzBpVWYPfkytO9JGWINgmJq
	PrAbuvAFAcbXJMHEj+s8vVNVudvX4fO+a1naQnuQocvMQDvIFAMwDq6diKfUaF0OOjVzRjJiFj5
	3ElyuQZQLUBQMghDJ6FURAapZLIAcG87vYR79qbTkzW3A5a1RpT2B4EiMwQnC2ySU812U934acx
	iaVDK+f+Fgj/PnP54vCC9mAXXlP7ZwddASwDpWAB0Jqe9CPRlm1lPhRNEkhn4+CNmqGBAqup7Da
	J6qqLG9BKqA7O2eppsB3aQarFip+sXjRYMuDxalnd4DoFCdEaJ5y6WJi/o5XbaGoMvIEvdN3Vp1
	4i8HtwQ0caOZLC6fKP/l2pMk6AxFgm5vloPfZoHg8djS6FUQcypQ0YtkgOgJ8CPXQ7BVmAPrpb6
	9X0XhXYDDQLvMik6/oMFB2oJqLurhI7cd/CvlRSxjU86p2FcfoEggvlaKmslXlgwIaGcHVYqwMz
	R/72AmX3Cr2JObTMBPzKcxGOU97893j6+2yC4AQmUACO7eHQCdTOLl3k+6C5xfu7etTzal7K9FH
	bFHU6WR8mYzQEwQ3UfDGtJ5bjvcGbA9G0Q6wD9HWvCzpGMPN3eMZStfPmXjsw0BUja+CiSfvnV7
	p6g+d5/l6ArWLCxQcAqVZ536Y=
X-Received: by 2002:a05:6102:6444:b0:79c:99ea:2c9a with SMTP id ada2fe7eead31-7ddbffe5806mr521180137.11.1797946507561;
        Tue, 22 Dec 2026 05:35:07 -0800 (PST)
Received: from kernel-test.us-east1-b.c.kerneles-bugger-518311.internal (218.176.24.34.bc.googleusercontent.com. [34.24.176.218])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd908fb1b3sm3153205137.10.2026.12.22.05.35.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:35:07 -0800 (PST)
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
Subject: [PATCH v4] dmaengine: switchtec_dma: check ioremap() return value
Date: Tue, 22 Dec 2026 13:34:47 +0000
Message-ID: <20261222133447.3504-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CADy8qZi_9=oL2Su_dpmWan-=sYz137OhzS3XbWBhPRRRUdscGA@mail.gmail.com>
References: <CADy8qZi_9=oL2Su_dpmWan-=sYz137OhzS3XbWBhPRRRUdscGA@mail.gmail.com>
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

ioremap() can fail and return NULL. Accessing the device registers
without checking its return value may cause a kernel fault.

Return -ENOMEM on mapping failure and reuse the existing memory
cleanup path without attempting to unmap an invalid address.
Consolidate the -ENXIO error handling.

Fixes: 30eba9df76ad ("dmaengine: switchtec-dma: Implement hardware initialization and cleanup")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
Changes in v4:
- Remove the blank line after ioremap().
- Consolidate the -ENXIO error handling.
- Keep the Fixes tag on a single line.

Compile-tested on x86-64, Linux v7.4-rc4, with W=1.
No runtime testing on Switchtec hardware.

 drivers/dma/switchtec_dma.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/dma/switchtec_dma.c b/drivers/dma/switchtec_dma.c
index a386c3a28..31c11c176 100644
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
 
@@ -1283,16 +1287,14 @@ static int switchtec_dma_create(struct pci_dev *pdev)
 	chan_cnt = readl(swdma_dev->bar + SWITCHTEC_REG_CHAN_CNT);
 	if (!chan_cnt) {
 		pci_err(pdev, "No channel configured.\n");
-		rc = -ENXIO;
-		goto err_exit;
+		goto err_enxio;
 	}
 
 	chan_cnt = switchtec_dma_chans_enumerate(swdma_dev, pdev, chan_cnt);
 	if (chan_cnt < 0) {
 		pci_err(pdev, "Failed to enumerate dma channels: %d\n",
 			chan_cnt);
-		rc = -ENXIO;
-		goto err_exit;
+		goto err_enxio;
 	}
 
 	swdma_dev->chan_cnt = chan_cnt;
@@ -1329,6 +1331,10 @@ static int switchtec_dma_create(struct pci_dev *pdev)
 
 	return 0;
 
+err_enxio:
+	rc = -ENXIO;
+	goto err_exit;
+
 err_chans_release_exit:
 	switchtec_dma_chans_disable(pdev, swdma_dev);
 	switchtec_dma_chans_release(pdev, swdma_dev);
@@ -1339,6 +1345,7 @@ static int switchtec_dma_create(struct pci_dev *pdev)
 		pci_free_irq(pdev, swdma_dev->chan_status_irq, swdma_dev);
 
 	iounmap(swdma_dev->bar);
+err_free:
 	kfree(swdma_dev);
 	return rc;
 }
-- 
2.43.0

