Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143820;
	b=c4UJzWajxSgLnoH/QgZXZuJXrZV79ojZLCT8zcJTbdDU1xhHV4FD0UYOkl3Niz3w3wLo
	 dB/VhQIHcY2Biajla+wXvMZGMz/mil8K3Rc7tku1e/PQLStovYQ5P4RJDrbpF+pefMMwb
	 YpWYWamx3UUsYIOuDD3w/RE1fcuHCMLd+E+GoZyGGWeIjOIKU/YaifOMioW0x9w3eoWr0
	 ERZ5r53PZNndbOMvsqyqmFitb+9D4X5twhpu2FBuIaNAFOK6oa7uqNZ1yuG+QonnktPT8
	 r0L7MwiagJHXVz7nkHc+/Q6R5gn40O/SJfMrcWZGkyh0jeeXEFtKaPo+zjdma/pDCOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hd9JFnUX+gpldHr/BA5KXI0CS0h3yMAegObTVK5wRAo=;
	b=hGRU8qH7UG3raHPHFInvgLV7VeuFKpnFXikcAFEm9BYoe0BUTSZt/1gETC3m36y0lyF9
	 YzXdrq5KQnl7ES09c8hHS9g5vMo4Gv8VZ/DN5FYUYreVNYG9BRF65CKEGw5x9VtRbKmNm
	 zeQ7KMYls88BKFeUNNAJv/VBy52n805sLpK3rsxgUFZnHxmVJAGWmoi6kATT+uhubcgxK
	 2Oz6KpZF6KqX5KNWtdqOQ1lIVQ48x9D4tqnud8rNXC24hKs3SIwHudy9NC9dGscL/htNW
	 xwRmln2EIZ4t5PcP7idrxJ6/YME13DRSQNH7RxYaqsWlrz1zToGu2z8mvG6sPnbRjlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ll5NEYfq;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 625CA606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 625CA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ll5NEYfq
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-844a8bf7e25so1213123a34.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:37:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797143819; x=1797748619; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hd9JFnUX+gpldHr/BA5KXI0CS0h3yMAegObTVK5wRAo=;
        b=Ll5NEYfqtv14tbM4X0dPsEMbqwgejLvgPNs+5NcqFXahKaQ8ahc44nu7hphPDVNQyI
         YjkJjx3SwQdsYxXaAi2MalQpIpjNwtPOfPHXTIj6htPVqb3KkNotNtHRzCu5wI0VMtxF
         8GSQrpIx4kKOALp7LelP1Ynt+3f4SorVC9NSS1/J82RZmNdUPD42qg6HGXR3WI9/NogT
         K7FEAHeeh9flelq2yxY5fBzCqYGsx7v4ULZNg5gRuytNCCLPpfYOYdcuaPMxP2EzsgjS
         tSMWf+rpRJg3wh92o/ciAMS+2/L62kOHdY1mmcctZhUVJNsKfTRff46HomCobNRh5hM6
         HHZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797143819; x=1797748619;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hd9JFnUX+gpldHr/BA5KXI0CS0h3yMAegObTVK5wRAo=;
        b=lS/Pkjq1Gi50SfTAGt4UYSZzxpw8QEylh2EFmkHiP6XH/FC/tHuvzdQQlFn6WvAJfv
         39gOVBFn8dzFlSgC9YOeiH/sjQZpGTHQ1Hg36jEcsF+WizxOPVS2QQOlVvhBMVPCYTXh
         vavZxEqAi5Y6XYvpPu0ZTRD98oNfNttuYt9jYMSOq5iW3EviuHp8PsMTrEnrrUQgYqvz
         72if2qVNj2u15neqFeSHjytHA21C4EeXUjY3BjNxVTwPbfuEH/h5fwCUIM0Zm4nPePQ3
         c1susxrqaP/0+XXLhGhB7cL0BD1wl1tjpuKMBJ2+ZzBROvObyqxL8tDxnAWbQjtirD0L
         foRA==
X-Forwarded-Encrypted: i=1; AL+hErGbaMOpOUtP7nkn2OjjJWhTtxDOnIgtOYqo/CiqY/HjGukC7yfdNuzC8dKS5wqHagupc5X6rGifWM4z8Ik=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3OLCKZPODffYOx/gz3U0Pic2YP0/kevDBJbgVnk1H4r6ovG1e
	VKPPaDlf0sX2e6/WzVW9hNrDfzs2hhawyYw8a+XQ/YZRy2cHlTcYJpIz
X-Gm-Gg: AZFdTZfPsdVBxgzDaZoBnbR6EmfAZaNYGvaEeEAmfH8FJ+sF6MdoGF/5v79lRUnzVYZ
	IDYgrhUzbWMv76yip9OScG2jZ1Q2ldIOHjXV6PeTOuQcP9MtKg4pHm+lAwOHMNDESQr+wZbslbo
	N+4F8e9e1FyXzUO2poNw5J6lV9VvJPeKlU0hadvh6k2vHx1YO5+4IkepXOUcbFFG/YYp06hSvg5
	3MGoN2dJj8PtisrsaMCaEyoudM0k6d5UwTliicl8b5l8GKr3ENI9Ho+ydV9EJvKPs+doVASeWk9
	9hXRnwTKu6vFbsYtzXlOmWnlJ71JFi89+fC/TukpkQHFNKjQegGggllgDFfMG5tR9TCnZhz2egc
	RdIm/yJu2wwXLNMDXirshefgesaHzQM5yQdKFqqwg9RjqglfEOQ9BcnhaXzeXZHGJ7ALSN6//WN
	5qxJ0Hzj1rfuezJYimqSDZjgSqkwgPqMXyWzblGjlYbl5dW9SbGq7iZ+KNCf+dJEOGtITs5doRd
	Gag91esOziCZhrhxFMVtivT6UccrFIfBm+xcpIPQF/MOODsyHm35f43i+k1LlnF5rbq7GG52TdQ
	l44mgzYKsF+2jxp48ybH2U/yUv/B7k2r//Lkk85f1whcI8rv2fAFzywmDPbRmNKoMtCwxAjZHd3
	UTYLavbMOsLoRffEsqBKVC/RS9dTA1fEJS84pOxp25z36/ovlVwgOfxrldpVCFiH+aAc=
X-Received: by 2002:a05:6830:2e06:b0:862:af57:78e with SMTP id 46e09a7af769-8646f6ba105mr5680252a34.6.1797143819367;
        Sat, 12 Dec 2026 22:36:59 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd67b79sm2982611a34.17.2026.12.12.22.36.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:36:59 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: "Enrico Weigelt, metux IT consult" <info@metux.net>,
	Viresh Kumar <vireshk@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-gpio@vger.kernel.org,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] gpio: virtio: use the virtqueue passed to the event callback
Date: Sun, 13 Dec 2026 06:36:56 +0000
Message-ID: <20261213063656.1523948-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

virtio_gpio_event_vq() takes the virtqueue from vgpio->event_vq, which
virtio_gpio_alloc_vqs() sets only after virtio_find_vqs() returns, while
vdev->priv is already set.  A device that sends a used notification that
early (the spec forbids it before DRIVER_OK) makes the callback pass NULL
to virtqueue_get_buf() and crash the guest.

Use the virtqueue the callback is given, as virtio_gpio_request_vq() does.

Fixes: eff5cdd745a6 ("gpio: virtio: Add IRQ support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped me write and run this reproduction test.

Compile-tested only (W=1). QEMU has no virtio-gpio device of its own, and
with vhost-user-gpio the backend gets the rings only at DRIVER_OK, after
this window. The same problem in virtio-rng and 9p crashed the guest when
a test-only QEMU change sent a used notification before DRIVER_OK.

 drivers/gpio/gpio-virtio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-virtio.c b/drivers/gpio/gpio-virtio.c
index 759d5cd0f62a..7a6b8f89d78f 100644
--- a/drivers/gpio/gpio-virtio.c
+++ b/drivers/gpio/gpio-virtio.c
@@ -400,7 +400,7 @@ static void virtio_gpio_event_vq(struct virtqueue *vq)
 	unsigned int len;
 
 	while (true) {
-		irq_line = virtqueue_get_buf(vgpio->event_vq, &len);
+		irq_line = virtqueue_get_buf(vq, &len);
 		if (!irq_line)
 			break;
 

base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
prerequisite-patch-id: 640a8ecb80e9f0b97e932e872245fe9c16bbfc40
prerequisite-patch-id: 016f14204e4b6b3f4aaa0d3f4085e271ad7c133d
prerequisite-patch-id: 139db41572727219f1a4125ee6e454da0865b04a
-- 
2.56.1

