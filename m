Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618273;
	b=PsNhEp2dW73UUrPEZoIWTKSooxaaDB5NrglNyIeLw7LZWD0FR08+T7ILLTidEBUz2OvG
	 pInwYFzGFaUry0XhLNMG6VKh5oN3yoCwAPchSAkxwYnbFrMynD3EhnNQwrZA2nrvlEvi7
	 CpSQ1+kbTEDqw4vUm2uzmfxIMZM0NZj16RhxgrnrCZuFcG3q+ZdCC4iH18msgR98mgnVv
	 dyCptipFbruq+ZwBEW8ILx5g4NuTyX6tMsT/D6jkXhdbdrmAO74pVMklUcPYk/qCTeI5D
	 H0iDwmc7hdz1A8f0wi+lftieZa3HWR5M7pn7eKqurIDmyzBcRHMCm3uS+cnEo3U9hXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=txwZcbvHbkdLaWaOBVIkaRqV0JpTRVhOoJbuBSYMT7w=;
	b=0/6UU9+9lDLhH+RPHT0A0ckSioMitihl8REOTDZbO0a0EntXkSoT2tqwe7UvOra4O1mP
	 guY79l0es52jeUczlZu9H9tx+1RNvEYe7BW2jjSt5xLevOqpFrolmrSgBKvRPwsKfY42m
	 jaRZKTdAWVDnXR2+cUJqMOe5XXI7OSNGVimloywaTJTf4lZwqYZqtfYQkHLgX2roS8ZC8
	 IWmRUli1zi+7zLypGJHxxKZiJJACttY2m2UCL8GEHSkoY5MPNbOHN5xFwywyjYQw8dFmB
	 SsH1qAy9/J0O1aLOgEg3697ew9gQbRsmzIU2cX8zWhOQdobCGzY0PWeyNTjI6bZFLTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yuzi.co;
	spf=pass smtp.mailfrom=yuzifovich.name;
	dkim=pass header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=doWItc4X;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B43606A684
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:24:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3B43606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yuzi.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yuzifovich.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=doWItc4X
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so13747175e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:24:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=yuzi.co; s=google; t=1797618271; x=1798223071; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=txwZcbvHbkdLaWaOBVIkaRqV0JpTRVhOoJbuBSYMT7w=;
        b=doWItc4XGguxfeIyHV7XMZgUimC/thYkYWJqhJxNQfxnK/ipW3W/tFlvqO2XsZM9/I
         MB0BzUfZRVOfj8NdZ9KS4qJsUxx/pqP5Ao6LQT8D1wOVKsVE6aqGLq0yOZqL0rnfsTnQ
         gdeUfZvJ/9CSJKdC02DQo9VMt90KwC3el8Pg4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618271; x=1798223071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=txwZcbvHbkdLaWaOBVIkaRqV0JpTRVhOoJbuBSYMT7w=;
        b=HJEh6CfqZe/qIPVvAcwlv1YjND2yzRXs99/FjCtaRVUxjpYwp3/EB7u0sqTnagrPvd
         H3UpQ3EWGeu96Oomzz7alW3rz3iMwWl6NHXcm0hUTRmviVSHtPAqh4gNSfIFzIsg5OuP
         8RFREVGq5tX/SFARbfs794DsMXQvvE3TTMGBX6M3+ZHFvQWel/YMTj7p7yuJ0yePyaDR
         93GPmV81HF/EaMsISi1X0M1JtFQ1+1dQi+I64fSghUVNJC4Pz24IlgNWBzKS6maGU7q9
         4aydEYEMwCyE9HUtK6Ji5I9ndGcXy94aDOqL+tcvMCa6lQf1QN3xrdOE9p3n404msvuT
         OfMQ==
X-Forwarded-Encrypted: i=1; AL+hErGBSPatwZqjLGW5wLo3dwobcVKwPwvlfKEvn0jH51HIYjOlz1FC95eL21/0YBdLfggpdM1Xg5J26hTz1po=@vger.kernel.org
X-Gm-Message-State: AB4q+uH83FaTx1AZ2j6IEwjlD7sqPBPEB1yQ0SLvT7mFB3ljP7ljA3DS
	53WhaIO8JlYqHtNY04wICTNAXuIQo3rcD8WJKy0DbLGa/NcZgp6p2AkGjjedq4Ad8ZI=
X-Gm-Gg: AZFdTZdueijLFVHg42wdP2mT3Vcp1lWW6SCh8U5QHBJfly+UhaVJLFZHeT6N34aAL1a
	a/dZ4dsM+ViotXNsus4w+sAou2CHyYK7ZltrZwtbhP1GzuABgvUTAbjcjS25D4nr51e2aH6vRyF
	Xyg8FWHzZ4HXmBBhgEUIYcOMloLL5UWF5O/SU3N1gaiMwAoHRB2e43ueVCg7shllMuIK9eyR+o2
	9NGqN0z1I0RSyO1nBuhBzB0SYHE6K8IO35Oo4/mVmV+1Wbafm81TbxJwOxj833bd+VuwrtGd3F3
	r2fTmZa+VeXzpj206AfeEzDXd66oCvbDO+/We1iZw3soQYd4cQ7htE7FrU2Q01rYjAV2u8ACB70
	JmTGzK14qdfO19nCiNJHcnKrqbBvx5p6UW8GfD4xIBr3SS9lNdUHS+dOyo1dl5x+/nLNoHRY0ho
	soNFXiGmP/AmQUnogRUrQxerAaLK1+MDoHGd0AUohUNk2BVDWhtB9mKDdWt6PxA3jF5t+BK6uQo
	loRAiV72/WGKbpwSP4N8TkXhoyfyOGQHhsGUXLiaA70fSWtevzgBIeC2FUOuuDQK93Qq4kPR28q
	093wEEDfColFz7MiQSl4/70m84NbnlDxHJ7+3yGaoeH9Ks34er7aSF3RUMKvS70ytveP2QZTeJD
	ByVXSRFSCXaUfYZpAlJAXMaA3x6j87eg6yRo2fy54FIkI1+5NZbQ0eh60/lo+5XwUNgoWK6sT19
	dlVB5Jf8HCP9gZSpLP+aDwOh/xVMAqTN5x4mUOVDzdYNo=
X-Received: by 2002:a05:600c:8597:b0:4bd:8c7e:736d with SMTP id 5b1f17b1804b1-4bd9e0dbc18mr88414015e9.28.1797618271250;
        Fri, 18 Dec 2026 10:24:31 -0800 (PST)
Received: from terra ([78.83.170.221])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2c30f5sm11211275e9.11.2026.12.18.10.24.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:24:30 -0800 (PST)
From: Vadim Yuzifovich <vadim@yuzi.co>
To: Thinh.Nguyen@synopsys.com,
	gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	chenyou910331@gmail.com,
	inochiama@gmail.com,
	sophgo@lists.linux.dev
Subject: [PATCH v5 5/5] usb: dwc2: gadget: drain a disabled isoc OUT endpoint on ep_disable
Date: Fri, 18 Dec 2026 20:24:21 +0200
Message-ID: <20261218182422.49650-6-vadim@yuzi.co>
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

A descriptor DMA isochronous OUT endpoint can be disabled by the core on
a BNA that the interrupt handler has not seen yet, for example when a
USB reset or a SET_INTERFACE on EP0 is handled first in the same
interrupt. The packets the core holds for it then stay at the head of
the shared Rx FIFO after the endpoint is gone: EP0 stalls, and a later
core reset times out waiting for the AHB master to go idle.

In dwc2_hsotg_ep_disable(), drain such an endpoint when it is active but
not enabled, as the BNA restart does, for up to 200 us. With nothing held
the drain costs one 25 us wait.

Signed-off-by: Vadim Yuzifovich <vadim@yuzi.co>
---
 drivers/usb/dwc2/gadget.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index 3399931693f8..55125f7e7c3e 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -2279,7 +2279,7 @@ static void dwc2_gadget_complete_isoc_request_ddma(struct dwc2_hsotg_ep *hs_ep)
 #define DWC2_ISOC_OUT_DRAIN_IDLE_US	25
 /* The longest the core may take to write a packet it took a descriptor for. */
 #define DWC2_ISOC_OUT_DRAIN_WRITE_US	100
-/* The longest a drain runs from the interrupt handler. */
+/* The longest a drain runs. */
 #define DWC2_ISOC_OUT_DRAIN_US		200
 
 static u32 dwc2_gadget_desc_buff_sts(struct dwc2_dma_desc *desc)
@@ -4537,6 +4537,19 @@ static int dwc2_hsotg_ep_disable(struct usb_ep *ep)
 
 	ctrl = dwc2_readl(hsotg, epctrl_reg);
 
+	/*
+	 * A descriptor DMA isochronous OUT endpoint that the core disabled on
+	 * a BNA not handled yet still holds packets, which would stall EP0
+	 * after the endpoint is gone. Drop them. The core holds such a packet
+	 * for a descriptor, so an Rx FIFO flush would not release it.
+	 */
+	if (using_desc_dma(hsotg) && hs_ep->isochronous && !dir_in &&
+	    hs_ep->desc_list && hs_ep->isoc_out_drain &&
+	    (ctrl & (DXEPCTL_USBACTEP | DXEPCTL_EPENA)) == DXEPCTL_USBACTEP) {
+		dwc2_writel(hsotg, ctrl | DXEPCTL_SNAK, epctrl_reg);
+		dwc2_gadget_isoc_out_drain(hs_ep, DWC2_ISOC_OUT_DRAIN_US);
+	}
+
 	if (ctrl & DXEPCTL_EPENA)
 		dwc2_hsotg_ep_stop_xfr(hsotg, hs_ep);
 
-- 
2.56.1.windows.1

