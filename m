Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769281;
	b=GywAodbLk09LmhuHiJ8zbRhKrH303o3x0wxTVrdOYb31FQAl8NDIxhZ+n3t75sp6lONw
	 mwINi+hZlhzl9Y64l6IxvfKKaqautnxfozN1eaFE84tSBVpKq3iswlwM1HpPpFL1fas4a
	 pdpGNKMCGwGl2lbSOXtzoU5Hv+NHkMtJO8R/uUVMiOEZUqLuTFjmV/4yb0BY5NK4/MDT+
	 V+vst0jXDdezITC7/nnyH767rYe3g8OpIWu84xy0kidg6j8OAuZPJoudyYE9G/FImiSh/
	 q3YYXSESyxV8sRlGJCJwjKx9DCrGsnL57vdIZPqZLl5hR+cHo673Eh+Ltn3y+6Thv6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8DFpTT0LUZQtq0Yp2U68ckK3PixVGc4q/VFDmJYVNAU=;
	b=yJWCCdgMsoAPx790DzOPva/mQxQTKw19KBLhdw/wM5AXT1ZP5Vt0WpCRObAX1xbDGoAn
	 zgu9TiaGq1PbLtuHMkIxHyVD3LqPmMfvBIYoQAGDVVy9m/pFqGRU8DpJgwwvp1S735fJy
	 nNLHf3TGxMzRceComlieqAaz27kmOVao8ablqiEsV72sSp58hMUOaSwsQBXhPsop0Cks4
	 pcYZI4DzmRwA6SBZRzDUEoyJtuIYNbneeQ58zhx2PE5JCbsTWS87HL0sRYUmeQDoTEHFX
	 bIfC7L97MUglFZCr2EqsPzrtAtu36cAS+SSDVR13D/LbRez2Q+AUeO5UPd/t/VAQTwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jrpZaRaC;
	arc=none smtp.remote-ip=209.85.217.49
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com [209.85.217.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7BD9606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:21:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7BD9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jrpZaRaC
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7db1ef651e3so2011032137.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 04:21:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797769280; x=1798374080; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8DFpTT0LUZQtq0Yp2U68ckK3PixVGc4q/VFDmJYVNAU=;
        b=jrpZaRaCpRrK7/ircMP8Iy2ichiRPsvcn/7T83qJWD4M14j5yHNOhVI6XdONuR8HWQ
         0Q4lrZadpFwgy2C+G13eDGERv+y3l0lwL/9/CEVh51JUv+p/Gzrcm2rjuAee/iVTALM/
         IkgwHEX7VglUHQZ5hA42FdCuRakomLiItjuosutHICUmjr7xGgZxknm2EULyn4qb+jYW
         KcG6IyjY9o/3QAb9ubkCccv8ijFhR6AXd+GBMLRuJmhjHaZNoYvjcMJS90MdwI02GPJ/
         4KLmen0XsyCXNcdbT2zGL1rE54S994U72zSiPSGkMSr5x+9+UTUor3eVw/ESAD9o6mpP
         DbXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769280; x=1798374080;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8DFpTT0LUZQtq0Yp2U68ckK3PixVGc4q/VFDmJYVNAU=;
        b=VjGh4ChgtdjOI7ESEsObnRHpBMLHmO2bIgCN5k9Pos5kFslUWze0sDEvHU4F8IZmKk
         4EQKx0fBz/+PR3GdeQ4hydgd97eHJyTA6b1fUyIWmXh/7yzJh2SH51LBA7krYPe2VX+F
         JbskoagubJzQvsqvO3Md1rr7vjx8i+NUKAphuPpo1LN+PRHjbKvwppIn8tq5btA17oNi
         4MhKbyUo5IO3vxxYS87meH5iPo+lohsAgwGJbzpU2BxyirTvuBzUaRo3StGyocsq2kAQ
         a9FPMmF0dB0gNdDw3mfCQiBamBirjkyZq70uh/mUH5LqVHrxp5EVFWKWKrG8lVJ8o5GL
         EMEA==
X-Forwarded-Encrypted: i=1; AL+hErEIIueIUX8A426hmIVXRmukxx16mz2k8DgvWWZnXn4/zDz2OimgqXpC1HvEtc/Z14LcecUdaHIytWgfRUw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1J81CNkMvuPFWFUKu3QGsFwtLSQhk+4qHdSu2IxHgfD8z5aWx
	0lpJ7aPzYT53WpxPuXEqETDfV+edTnNaQwZfn0rxG7IoQ6thkThOXa0g
X-Gm-Gg: AZFdTZcPi/bUc4MRRktKdeV7cuE1crrdWj3+4/ze4tbMfwpRRZbzHqVNzJVMhmswxKs
	ePMxFABF2E4ucef8jkODpwJtH4qhlUuVONEAVQgWlXJrjjUqdmuqQkHPv8GpINK/Lng/5U569GN
	YxxUAEEhipdcyJaBxkl3JKr8LvatGv5ht/hrRiZ3ewEXEIaX2Kvbclx9Se9XhhtIY872/DkufP3
	GOKt1JB9tttADiQoMTJ/svB+3EN6hwp21vvTJCCFR+jvygOpVYwWlfrhosyIe6c/qm0XyFYbe/F
	83Daex6a4sqN/cnYhPbFcPkrEciz1F9kuUHeqI5q2drob/SVL0iQB1C9DOBuqmOnbsly1c51Ihs
	IBVSnGjofw9k5Pqj2Lkk0bOMqyVg1fND/KOWvgJ3vGJUbLVDTgJagnXsl7NmpPcu9FkmjAWSZ/K
	/C90b4YtBHmn8wJQ+gwLTk1pesaP+7peOzZLLf8T/Hf98GNPDMVUsk4FiSHO8yt8KChQOFbpMtp
	TR9mAY0p9ikl6GAkXNk1YzrZzm8lWO/yG8jKhxZkG6qOUHJPVqwS9brSna/Usf4ky5cpWzA5TP8
	7E7k856NFis+/7iCkL1N3WhjNLte1GWRk0D17BaqnvRPMT8vpBtT6R6NCMknB0YUEtsM0WOivUC
	Wwiw042FV7WsOJoFAz5BZX9/6YQZssVBR8ODrZiyeQFFAc2yWpJEateWtSw421dPNiwPWQIDDIQ
	5PputvJvK2h34uBKJHZVrc+Q==
X-Received: by 2002:a05:6102:5805:b0:7dd:7f71:ac83 with SMTP id ada2fe7eead31-7dd9093088bmr1159543137.27.1797769279677;
        Sun, 20 Dec 2026 04:21:19 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd9087b5d9sm1243108137.4.2026.12.20.04.21.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:21:19 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: kelvin.cao@microchip.com,
	logang@deltatee.com,
	vkoul@kernel.org
Cc: dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2] dmaengine: switchtec_dma: check ioremap() and put device on error
Date: Sun, 20 Dec 2026 12:21:06 +0000
Message-ID: <20261220122106.4009-1-davemadmaxxx@gmail.com>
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

Fixes: d9587042b50f ("dmaengine: switchtec-dma: Introduce Switchtec DMA engine skeleton")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
Changes in v2:
- Add Fixes tag (suggested by Sashiko AI review).

Found by static analysis; compile-tested only.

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
