Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519021;
	b=SS9Ky2lfr/Pu/QkRN5GhKP/bdZufw5PLqrQhEs8Xt0VDuAr4KITNa1adkA3k05eW1OO/
	 hhzYta/yIXgbUEddZAFeUEaEdyz2XeGWbAclZTY93ElB1QSpOpM2VMSdOlIz3InBUZXOW
	 sBt9Ab9/vunShbDQHe94H5nE/t5NIA+fLGkp0Ghw6gyvLAxN4Gw76eIWFwM0i2m6oswmU
	 0t+IND4W8DGhr7xMoVtO3aZwdgiDAUaFKu+McrWqZ4M4UnHd1M8Aw3TB/V4LhBbr+I50/
	 Ei3eOZcqcOUdz8FArtwbgGCdhsUp6SZMme0JjjY076L/wvNndHa1O4VD/72IKotkXjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IbYcFFkICWMbYTa3Pm/ClZtZxYGuxNt71oOe17Bavec=;
	b=orD6DeC88HjD5Gg8g47hpAPkFU0hhU4sQ+obMezYnaZN2DSYEiVAW19+2CtNfistz6jK
	 V2ahl9OwxUfoFpPKhYrCVqbPLtyyhpYKfeu3ia6S/ymwz6qhLF3M+a6FCxrlNmJ/6H3k7
	 rL+b6rbZ/M/re01sQyriLI61wiRSKrXx8gh+uSShbC26HwKmDxQ4H9i/SmXK6FUI4++jC
	 G2nhXtqklVhWCuxTGQOSz8twJGkzfKNl8kEYAHf5K4IY45JsLtwiq+vIC536+NVU8JFvp
	 IEGg2S+UZP2+6gNZabAm7JLYquQEtA7iIvG6XgojV7zXXvsNm8Zl4yHPlePU3PNdkLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBATurrb;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B9AB606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B9AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBATurrb
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a4e434818so1119319eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:50:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797519019; x=1798123819; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IbYcFFkICWMbYTa3Pm/ClZtZxYGuxNt71oOe17Bavec=;
        b=kBATurrbkEPSEVRNvOk8QzK4O0APg5zsGBQFgVtKc/+c4BZpP/yrVZW+N1sxDGnTlK
         cYzC2LW2uwGlTVyAu3kntzcLWlR0qBSmaS1EmucnB/NCSxz3jxeTtRULf8gq3hSsbgWR
         70uOs89kOLSTJAxFvcyaoxTbyzVnjQbZiyEGmJ7UASkcrEjh9QqWVuBbXGKKzVA6vI+n
         F7Bi/lugrnHV6twsTfTQClQ36sJ4gxgIo/L5YskvRkusxB6REYkkNfOxyMuDECqbJdK1
         RRFWb+iFJLKpR8chTNwFZA15m9mx4mGTd40b5R+o3EldYrMpfu2owhv6bybuFvJCNEuF
         PAsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519019; x=1798123819;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IbYcFFkICWMbYTa3Pm/ClZtZxYGuxNt71oOe17Bavec=;
        b=bIeFoUpPaE3E/OlYL/H7KrajctjBVZgIsXrQOE24cNIhy0zz3W72I2bE3n4iHOM7Rs
         xhlfwIxiMZGZregqUDwreHF7Y+WJLf7HNpvRr6dItgQNP/cQWJv4n9D9m35IgvfSe7XO
         ROvA4Mepx+lCmhxj72ulPMV5xd077m8xZTJ/Bk2ciD3C9HAVW9JKcfpVBboOtvaspt8G
         M3Y11AJa0x1011lHeQRE1vnqp0s/I7lcNLEKgYmxaaRxqeqVqxjt+4avfM0Rp69Q+O1S
         dul9sb+DvHAufTrfRDZs98v8g1kNI2nlLFY2ziZZS8z97mE4kAja5a/OIlBc3bh2Up80
         /Vww==
X-Forwarded-Encrypted: i=1; AL+hErGjlScA1ISlc/Xwoi5ONm6/N715WKP9KCL8PbvzFTCIk29QR7GNbf8ZfOg+e4l9sFYqb+sucB/Q8KBAy8E=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+aojl3GP/AOqFlR2f3tjx2mKOaG+NNvQWDmnWteCxd2MejGWJ
	FOCf0QuFbFYEHNFZBJRAnFHW8hB6JJh4Ae23ktaA0ygMmjD0MzGBSVAZK57cEzPOjcQ=
X-Gm-Gg: AZFdTZfgJDb4afsVpJmsd8Au1dBV2KNjPo6tTlQKH/rRx/UBNH8zWXf1UbuIVpB6jyy
	/P7vbtei9AEa45MpPmWqTM35+Pzm7QXCV+teIMNvN71NGAzus9e7Jrq4F8obbBhQ4+9BWhPVV4q
	7b9VkbByusZGdbfv84zFPIK5LKUe0Xis6s9jz8KOZMSA6/jWdexzjgo5elItqjLObRSI1X4zCPH
	x3Z6wm0besfiovMjYmWWAGY5gfQk4eyRwXy6LBGegIP0bEY8JBLOiq90A0cHR+Jjpvg+6/RMvpl
	lwgnphtgil5AePI9pauFlH+HX7iJuDKnGjESvHwuHNvM76c3tRWlT+hRVgQsqEPrfdzVhtGsAM+
	pOsK5Dk4wtot0nXeeovlHqM7kNejTrxoabDC9HDznVRW4gQHknshI9GsN2krhKQmI2upB1c69/n
	ItDkBO7vLT97RCgXX1sQd/4QMSVfmcQxF7wimpFbAZWgjya3CVl82g6HYmB3ZAhvcF0F53OZQCN
	XhuBp+RE7Rq5cmSnYgluo1iO+j7TzaGSKIq8JLCYtu/+J0rs9hABCY9CY4vSllRD4sa8H/bjX9h
	A8h6dGgP7PFG6oCsBfLmP8AgNmHyXmuITCcFW2Z8et4CNi1FHVcjZzqKBQM=
X-Received: by 2002:a05:693c:63d2:b0:386:bd8:7abb with SMTP id 5a478bee46e88-38a6590981amr3226303eec.11.1797519019081;
        Thu, 17 Dec 2026 06:50:19 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ca5a3sm19350746eec.4.2026.12.17.06.50.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:50:18 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH] usb: gadget: max3420_udc: do not hold spinlock across kthread_stop()
Date: Thu, 17 Dec 2026 22:50:11 +0800
Message-Id: <20261217145011.3934863-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

max3420_remove() holds spin_lock_irqsave(&udc->lock, flags) across
kthread_stop(udc->thread_task). kthread_stop() sleeps waiting for the
thread to exit, and max3420_thread() itself acquires udc->lock, causing
a sleeping-in-atomic bug and a potential deadlock on driver removal:

  BUG: sleeping function called from invalid context at
  kernel/sched/completion.c:116
  in_atomic(): 1, irqs_disabled(): 1, non_block: 0
  preempt_count: 1, expected: 0
  Call Trace:
   __might_resched+0x13f/0x250
   __wait_for_common+0x3f/0x200
   kthread_stop+0x80/0x220
   max3420_remove+0x32/0x50 [max3420_udc]

Remove the spinlock around kthread_stop().

Fixes: 48ba02b2e2b1 ("usb: gadget: add udc driver for max3420")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 drivers/usb/gadget/udc/max3420_udc.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/drivers/usb/gadget/udc/max3420_udc.c b/drivers/usb/gadget/udc/max3420_udc.c
index 6dbea43022a7e3..4779d9c74d5510 100644
--- a/drivers/usb/gadget/udc/max3420_udc.c
+++ b/drivers/usb/gadget/udc/max3420_udc.c
@@ -1296,15 +1296,10 @@ static int max3420_probe(struct spi_device *spi)
 static void max3420_remove(struct spi_device *spi)
 {
 	struct max3420_udc *udc = spi_get_drvdata(spi);
-	unsigned long flags;
 
 	usb_del_gadget_udc(&udc->gadget);
 
-	spin_lock_irqsave(&udc->lock, flags);
-
 	kthread_stop(udc->thread_task);
-
-	spin_unlock_irqrestore(&udc->lock, flags);
 }
 
 static const struct of_device_id max3420_udc_of_match[] = {
-- 
2.34.1


