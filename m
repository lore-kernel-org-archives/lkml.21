Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618269;
	b=aRhycNRLXAo7EyFu7jHQv/SCd0Tw5p57qivHXtDtIjJAFq1ZDyFddQmb5b3z4cdLgHCs
	 h5W4BwetVN0iEnRRLT2tbj60r/1vm9icMI4IFByha4DuxkhtHFQ6s8/GJ9L7lsEq2vFSf
	 7YpjYW91ZasUqQTfnSVM5hsgKMBbtzGGQaIn5DRXyjBGv5U3xo6o1oOXMBfDceRY8OBLh
	 MVmQGI2kLy5K/L0LKswY2oGB5tcdB+H7aeu/o1MgF0/DPlzqxyc/vAmjyIHGddr8Jgq9g
	 JE8bwlIaPC6WXil+shddZFJ4uvyXc1rewUNSmoPTMx6LR8iVNIkq3nIhge6Wlxik9ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SoCJqcGY2JgbqQhIfhAJ78s6i8ASe1dbkUaTUny4+qw=;
	b=l5ao3t2xVa1VHLRO5B2qsNljv2LCH49scuznks1qv5qF1/+hzdlMKkDz9mX1+EqQN+BL
	 3g5pZ+5F+dWCNaZYDSr9OEPi8NLnY7gdIm+ZKmmZHA17sWd+gPwomYcp2Hf8kKYbx9/4N
	 YOOzut2D6nE/mS7xk52vSc7c7w1mwPewdPT3TJ/Wnm20FKss9igpdLsoi+ZtHUAO3RDuZ
	 RsKY7585QeAk/KP7P8MaCSx8TgQ3KX10JyoPbrM7zNNZCIkOznNNpQw3WDrKRcvtQEUCb
	 1VQlcI12Q6k60qIBv1KMl2jLQG8LMLROHbSEL+bJlW6XvARri5wcYiQnts0629NW2JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yuzi.co;
	spf=pass smtp.mailfrom=yuzifovich.name;
	dkim=pass header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=V5RXOAh5;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2A83606A684
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:24:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2A83606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yuzi.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yuzifovich.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=V5RXOAh5
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so22279605e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:24:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=yuzi.co; s=google; t=1797618267; x=1798223067; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SoCJqcGY2JgbqQhIfhAJ78s6i8ASe1dbkUaTUny4+qw=;
        b=V5RXOAh59wom6WeicYhKnNYwhZmxtzafnf4lfc8oT6CBEbJOfgxtqXQdv8cb5Heiov
         XIv3Qqx+6rLCEiqUhkybOGh9lHftZj5XUH8+EodAJht0F8qqMfRo0VAvVtHqL/A+G8Q9
         /N4SAN5oaGWuT+GrCnsJ0YFZHGZxa8ArVdLq4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618267; x=1798223067;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SoCJqcGY2JgbqQhIfhAJ78s6i8ASe1dbkUaTUny4+qw=;
        b=Yli3IWmozodvIE9WyRQqYWDpIKDbPecTvQ0Gn1Yx6Wo4+AojB/PguUGRzUga/3QQ/o
         2zn0mEccCu81wZq78L/wbSF8lGBqpCslQCBL9rVm+p6pRPHyAjDfwg9mQJYXAG2X2Pnc
         n1c8YLFk1clDn+PFWGbf3WAd3/dmmZl15NWGY07xA/Vl2SzLan7j+tPY5uQ5dJBlcl/g
         XPIWsww66dW6c53kYlBRWUhMTan3KlGurbvgSLV4VZfjpMk5Xm7PyfLnQrNJfwXvR16j
         7ydAeHhDnI7ZtXhe2l7ElH56OUid2BJ4XoT4BKhHp1Fo1C4caKRpZqP3YS3sqR4dP4nr
         N97w==
X-Forwarded-Encrypted: i=1; AL+hErEe8IlY5JKQJLDw6nsGuGkRuLcxCmPjJDxTiKKwT2sL3j8xAMU+tFCNeT4s1NFmbjKh+PYOB01tLlIcP5g=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4oCs730ri6Os7YwmtQ46TR7mD5rQHfely/t3jNGj7f+JphJ5c
	U8xYBt7jqkw8L2FQYPNMm9lNt/grFUWIRjWN9VXl1UQKIUuGB+wsXPDTXVET6o20zLE=
X-Gm-Gg: AZFdTZfBxNPDlNnyP3ijN27uGmwTRs07tFG8AyC+2oTpbctLBHpAO60Himg/jPYbtQo
	dOvpJRNy194fXYRz07bqOfU1wWuT6nJSi953AZHQzygIsIFO+Ec+S+Z4DQ5bQlF4DT9Alx8ni7T
	WoXW1c8oMg7KARRtGqePACjOLcfJi2WsFTyWbVhIu+NH/QMDqzVtNpGeuC4RlDkj8zyczbjewSC
	nygVZnimw6LZvJqtbK/LhzdaeGtNSoAryHNCWi38rFJXEfa17vxTLO0ASm1n/uua3BHNc9Tfi1X
	v3Or3SJ6YsVoAjrT5xM2hA/fA0adFC12pVEdLpRdAPaSQYgSlAQO+Y9J9/X3ZQ++XoEgFHAQzWu
	VNuOup1W+JcOkCwmJVhzzjKioASQNKvYR0ZJQIWykr3hnPrw86V9nGgh2DBeDGIf+zIFxyHirrC
	LcB2o+wqlmg/edftsFXFtYMJ/flI89lQSICopavNk1J04oMk55KPKJofQGqogXq5YVTFbSypM9Y
	mtMQlDZSlGK8crM8XZZ59o/OrXAJZfkFAm2ENnaYmgEJBSrU0q0aQJqVhvHtgheL+wDdRtrtadt
	4cS22LxOz9RXpUgccon2lHgT0QfxV7qPpMSv15VESEGZ4qDOeMlEu/lppS1EOAWPT59AeIyVgeJ
	XSHsY0XNSNBzM/V8FKCK8AW51QG55Jqb8LoUNxTnwmlUXTFarrht28zfKimi8QZ8lOF+XlNpd6c
	vVAQHKPo1I839J8T5+/6meUzBa/2c/v0C9xzM7lSUBsUQ=
X-Received: by 2002:a05:600c:3509:b0:4bd:8248:bb01 with SMTP id 5b1f17b1804b1-4bd9e0cea12mr116925475e9.20.1797618267376;
        Fri, 18 Dec 2026 10:24:27 -0800 (PST)
Received: from terra ([78.83.170.221])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2c30f5sm11211275e9.11.2026.12.18.10.24.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:24:26 -0800 (PST)
From: Vadim Yuzifovich <vadim@yuzi.co>
To: Thinh.Nguyen@synopsys.com,
	gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	chenyou910331@gmail.com,
	inochiama@gmail.com,
	sophgo@lists.linux.dev
Subject: [PATCH v5 2/5] usb: dwc2: gadget: skip per-frame completion on EPDISBLD for DDMA isoc OUT
Date: Fri, 18 Dec 2026 20:24:18 +0200
Message-ID: <20261218182422.49650-3-vadim@yuzi.co>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <20261218182422.49650-1-vadim@yuzi.co>
References: <20261218182422.49650-1-vadim@yuzi.co>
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

When the core meets a descriptor that is not ready (BNA), it disables an
isochronous OUT endpoint and can raise EPDISBLD for it. The
endpoint-disabled handler then completes the requests at the head of the
queue with -ENODATA, one per frame, and advances target_frame.

That loop belongs to buffer DMA mode. In descriptor DMA mode the queued
requests are in the descriptor chain, and the OUT token handler,
dwc2_gadget_handle_out_token_ep_disabled(), takes a target_frame other
than TARGET_FRAME_INITIAL to mean that a chain runs. After the loop it
no longer starts the endpoint, which stays disabled, and requests queued
later go into a chain that never runs again.

Return early for a descriptor DMA isochronous OUT endpoint.

Fixes: 729cac693eec ("usb: dwc2: Change ISOC DDMA flow")
Signed-off-by: Vadim Yuzifovich <vadim@yuzi.co>
---
 drivers/usb/dwc2/gadget.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index 2f71a7a24419..4440dc4542f6 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -2905,6 +2905,16 @@ static void dwc2_gadget_handle_ep_disabled(struct dwc2_hsotg_ep *hs_ep)
 	if (!hs_ep->isochronous)
 		return;
 
+	/*
+	 * In descriptor DMA the requests of an OUT endpoint are in the
+	 * descriptor chain, not one per frame: completing them here would
+	 * take requests the chain holds and move target_frame off
+	 * TARGET_FRAME_INITIAL, after which the OUT token handler never
+	 * starts the endpoint again.
+	 */
+	if (using_desc_dma(hsotg) && !dir_in)
+		return;
+
 	if (list_empty(&hs_ep->queue)) {
 		dev_dbg(hsotg->dev, "%s: complete_ep 0x%p, ep->queue empty!\n",
 			__func__, hs_ep);
-- 
2.56.1.windows.1

