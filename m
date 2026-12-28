Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798471181;
	b=SrHneE+CEm/kdfgAaDrP6Hf8vu7FrhMifYjSV9daiY/EPR/TJPQhXzYnDJ8Ro0SEA+C7
	 uxr8C0QafHa41ky7x1/xNS0vCYse5ywP0NtyAoa7Lgf27qXMcmWyLGqbt9RLHNYTyWr7d
	 HK1bN7chOwZU/y2kA+rIRMPfEwGjdgGlp69NC9o3g9l5VGHG2IrMIYizGUkB0T5s9iniX
	 FCnEmWVAbu7FZERtfq3VyDB6zDyfnLY1EiOOXzfUGj1O4mPFsDXpyxiEtvwrMdKEXRVH+
	 5yMd5fsFNUlbAllB6V/xSYmFUu5/AifkC0xvjq6YqieS8XX4fwqVCx4fpH6hLALIHpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798471181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YdVbvuYRIe3Ypr0EH4fQpcqiveddou6TougImoxnwlI=;
	b=zws5D+h7qrDzQj+NlTeQwpUeZi1THJBaiI88aH/lowDuh9CzY4Qnh2lr7DCn8IZtrl+Q
	 rxB4HzQQIFfDWjKKEowKJOLyop/DaauiJEEkmFp97HXZbwSR7CWmwNlV20scljTDVoZQs
	 TlSzfJ+7HF9lVudLWRUZP5Xe+sXAk1loPAijxt3SrzvMtFzT1hqZLU5X1Z847SrvT+n5s
	 cwbvjmp/fF37EaxPRqdh5fBT71fKHRNgWhW96BGGl5BnIMP775astdvNWUSEgs9Xqhf/k
	 OlEiQ9MCQS1WZNnYeJG7uySUIoyGIXrWCGxUGR6T4hre26xJWvA6Hz24lN05CN0ajPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DvjO3X0A;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8CC6606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 15:19:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8CC6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DvjO3X0A
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce48a9322f6so543781a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 07:19:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798471180; x=1799075980; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YdVbvuYRIe3Ypr0EH4fQpcqiveddou6TougImoxnwlI=;
        b=DvjO3X0AnEELnbehyYilWwvHYyGZX5MY+oCy0+1mhDgYRZ+zsO2B53G8Xdm3YpOhuM
         4zqz44l7h6sP/M5pfoQXPubvQV0lB0rPtwHq8qJwX4aJPxuCd+hrhQTbc3v5kikMQPgl
         8M2+6c7Fm8DAQPd1H9yjE8aTRUjH7E7hefeHa59bMpYarztRPKGR5scwfy4l4Xl/XAhx
         wRC6EMCBJRjEaA+rNUKTJ+ZrLxMpJhEcciTfX4Oje95AaoRICVhCe2CKb7awtVoaRqTm
         3ScV5aQMqRCMOUw4UFMPjFmQTR2L6HzEr1NZ+7xep7840D6th4OMs3q2gavhgELFPcOR
         45Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798471180; x=1799075980;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YdVbvuYRIe3Ypr0EH4fQpcqiveddou6TougImoxnwlI=;
        b=C2ZRGWLrf6w+HYdbeZDTB6IDMcQtyf1Baxjchl33KVcur28AL88ytUsbN2SYlmhOnK
         7e7+g2noQomO3fbYKopzivOiTcYvcUVv8g2LlQZscf/Rgb5n6a0Ursl0csFwRQ+c+QAJ
         xcDPKKn0FfFzbX7RYTr9T2wTvv/x6bvzIbTD0cTVr1/ZATgRMwQY/XEVWTnyuZwaEKwM
         +L6y7JeHg/lvhHL3SsazzX590buz+qDpFY4aUt3Bhk/XR3mxjjTQzztqN1+8GQ7cnq/H
         UPvksX88IJQ+6GvzNZeIn6SH7VMEn1XMNCica4ZQmic4X7MXHnOfr4/WiKo+9LnpbzX+
         Z90Q==
X-Forwarded-Encrypted: i=1; AL+hErFupJHzLKDhATg+8NeERjUdFJ/UH/OmYKEG7HbA3Q71qefqr+CyKoGzGwMt1mhcx0AvQV7PqND+r81OTvY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEk0Dzuh/nLPfXBKFHjTCKg/HiOW+Z8PYeK7cuI0fBgRk6uHnTs
	5Zc6V9RSDNqKStUcV+BKGbY6jc8OQgbsbDHQzCCuE1wb1+q2Q7QAX0eB1ZHsOQ==
X-Gm-Gg: AZFdTZcsV5p8LgO6POFss7zwAg6VsJeK7FyJ/mj+78uy1NLYmauirhw1g4Bx5sHemCs
	ZENxTWLSV8Z51McPiUJe8WffNXXgP1QtJ2fOCB4nyIBlvRAioz+zGJZIo3X1mUSIisNBX0IzfuD
	XlR2XZKd20I2E7kj8nmc1sepzk3gc03PR+FBYVjHzmSjANkf1/daPkW6a1usUlX08yN2lcLXg7+
	3p16YU29xMOZi0kJzNUo+bsn6SlmftY486ZVC1tJg+UPJXfwUGxj+NaRK2nSzRTRsZX7bm39Nrj
	lb4BEvs5MPHZJxlJYutYkIMtjuJfTl6e9neA5XhiJ7FvD42Jk2ahXJ2XU1JFAAuaBHGVAAfgn1b
	Y0+sIcFcjZc9csOIo7d4oLUqm/SHMoERMtEw0oLKv0c2r0P6VOSoRvCeDiMxhG72z4RGoMmeMFk
	M93CBMNkxza1n1heN3cw2Nz1MyadHs2H1h5jZJBLACbrGfyq4YNJMzRAm3lteoZO3K2WuSHQoXV
	xGuVdGRaHGgN+yT2qwDZ1ZGQj93b/0CCqhmzBD8nk3tVbFmt9sm8jw0q9rV2hjjDSBWiE3uK7rK
	kc5OAcmNgwoJ91NLccwLvA9bAJ3ekFGQERVMTKaW+JSulg==
X-Received: by 2002:a17:90b:1c08:b0:3a4:f8da:2478 with SMTP id 98e67ed59e1d1-3bbbb48b293mr16456079a91.29.1798471180113;
        Mon, 28 Dec 2026 07:19:40 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462a0f5csm19423958b3a.57.2026.12.28.07.19.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 07:19:39 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] intel_th: Free IRQs before removing subdevices and on alloc error
Date: Mon, 28 Dec 2026 22:19:33 +0700
Message-Id: <20261228151934.454791-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

intel_th_irq() is registered with IRQF_SHARED and iterates over
th->thdev[0..th->num_thdevs - 1], dereferencing th->thdev[i]->type
without NULL checks:

- In intel_th_free(), intel_th_device_remove() removes and frees all
  subdevices and clears th->thdev[i] = NULL before devm_free_irq() is
  called, allowing a concurrent shared IRQ to dereference a freed or
  NULL th->thdev[i].
- In intel_th_alloc(), if a subsequent devm_request_irq() fails, the
  err_chrdev path calls kfree(th) without freeing previously requested
  IRQs, leaving intel_th_irq() registered with a freed dev_id pointer.

Free the IRQs before removing subdevices in intel_th_free(), and unwind
already-requested IRQs on failure in intel_th_alloc().

Fixes: ab832e38e4f0 ("intel_th: Fix freeing IRQs")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/hwtracing/intel_th/core.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/hwtracing/intel_th/core.c b/drivers/hwtracing/intel_th/core.c
index 56acf31546da..4b2f992214b9 100644
--- a/drivers/hwtracing/intel_th/core.c
+++ b/drivers/hwtracing/intel_th/core.c
@@ -911,7 +911,7 @@ intel_th_alloc(struct device *dev, const struct intel_th_drvdata *drvdata,
 					       intel_th_irq, IRQF_SHARED,
 					       dev_name(dev), th);
 			if (err)
-				goto err_chrdev;
+				goto err_irq;
 
 			if (th->irq == -1)
 				th->irq = devres[r].start;
@@ -940,6 +940,12 @@ intel_th_alloc(struct device *dev, const struct intel_th_drvdata *drvdata,
 
 	return th;
 
+err_irq:
+	while (--r >= 0) {
+		if ((devres[r].flags & IORESOURCE_TYPE_BITS) == IORESOURCE_IRQ)
+			devm_free_irq(dev, devres[r].start, th);
+	}
+
 err_chrdev:
 	__unregister_chrdev(th->major, 0, TH_POSSIBLE_OUTPUTS,
 			    "intel_th/output");
@@ -960,6 +966,9 @@ void intel_th_free(struct intel_th *th)
 
 	intel_th_request_hub_module_flush(th);
 
+	for (i = 0; i < th->num_irqs; i++)
+		devm_free_irq(th->dev, th->irq + i, th);
+
 	intel_th_device_remove(th->hub);
 	for (i = 0; i < th->num_thdevs; i++) {
 		if (th->thdev[i] != th->hub)
@@ -969,9 +978,6 @@ void intel_th_free(struct intel_th *th)
 
 	th->num_thdevs = 0;
 
-	for (i = 0; i < th->num_irqs; i++)
-		devm_free_irq(th->dev, th->irq + i, th);
-
 	pm_runtime_get_sync(th->dev);
 	pm_runtime_forbid(th->dev);
 
-- 
2.25.1

