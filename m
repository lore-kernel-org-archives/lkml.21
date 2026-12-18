Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618268;
	b=oW2fHk4ckxP1jw5vo73yfN4Z1IAuz5+jG9PUxBuwrH91JTysqz989nKgMH18I6XI3X/K
	 +aBhsBV9B4mV/8EKYfgXB9UDtZ0H83CaXJnXKjvwBn87aHNw7PTBdwPv5/WPYrJh/D7ug
	 V7x4lK/ZEvZ70xPxRLhlt6NIhVzZSOzQnycOGfcdXpFWccirdFjY0bfHhUFAHgn0e1BY4
	 NsqhJJnHhLEZUAwz4Z8yhUBBGNW4d+9hgFG80gbOUOoapoEnkBbkkmIRXc72lsHv54p+E
	 DmX4FKxIPsTER+ETLVsrrXufdKPBCf5elnctAQhH1RFCR+nM63Kvq6Rsm9f7G80qjZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cwG7FC0VeLx152uznG2xIVQr2jRd4xd71a0jko3NweA=;
	b=1ax2P77gBszJtQkF/RHfn6RuZ4LOQzDGUW5kRnNC/gy6qUbzFZHWUvM6rZdBQ8AY0tcU
	 toGsoMhvm41H+JbN9nmDPgx+XAXYt/1AbcPJqPExq1n0UKae0eLDwOi6weVXY7W794Ecm
	 8dEsbR3+uozNz9DnMjsU7KgcibLu91BXQSGdItDDOaJG1Y+iBdPHqsbLrsy0x1/MSTTxw
	 1j58F0RVohYL+W3idvIsN2VnNmwgVeqyn9Ea0GpUmPcT7pw4o9lFrmvb9TRzYfkqSSPEX
	 /KwBkc2iZxgtYV79/mLaGM5GM9sHYn1wvKSYLoNttyTH7r16VZmuAovQQCTXptezcKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yuzi.co;
	spf=pass smtp.mailfrom=yuzifovich.name;
	dkim=pass header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=J5pjsftt;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4544C606A338
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:24:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4544C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yuzi.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yuzifovich.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=J5pjsftt
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so17291765e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:24:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=yuzi.co; s=google; t=1797618267; x=1798223067; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cwG7FC0VeLx152uznG2xIVQr2jRd4xd71a0jko3NweA=;
        b=J5pjsfttb+PJIGdkLjroZspN+bTenfTmklqnn+8KPnGMlFpcBBuuZTP1PrUhfStoTm
         NAzZycEUZLPPj4/hKFJij6HqgE3wViI/FV/ByP1mr0Erpo8COLVLgAh/67j/MsmHcUkY
         OryRM6Hpz4xxhJTnQwB4AiJRL7wqBbjhy6pS4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618267; x=1798223067;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cwG7FC0VeLx152uznG2xIVQr2jRd4xd71a0jko3NweA=;
        b=qcIT3UEost7bMkjR6AxyFkMN4OBiIvUnrbp/mIcO+c1sX1+hbpE6f7kswtp7NlyqrA
         6itB9txcojVfAJFT77YP580n2ZABmGyCyYcAEmapUiw3bVToQXFDSNEmfDIksB0GUrrg
         pDkO71tt6l8qztDpbapEX8QW2psti2fhRTTvNY4exKaKE+V+T84J1blcBFBeT+hqzLiW
         RE9I+OIRoC6cWC+4VBIHqgr6zoXqh78RkD70RmN+S2SrL9IxfD8OA6munXYVrvdrbyy0
         Sahpz7wLp0RGNzEHSQ1iK6fLKzpxNEYEsTFZLVYNmsXM7ut9C5MTyAI/ZwYh5Rn8wqHm
         QUkQ==
X-Forwarded-Encrypted: i=1; AL+hErF6/yOUoRyYT8QZUn0RMCCPkFuLVxmJbVAjH2BqCs4BWDjvTDaKl2YXiBFqUIhrnWn4fxvkiuv8ZOlc7eY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtuI3jJimSgRsDgHhuwLdovL09ui0Hv5AhRt1ce3qhBFcnt3Ie
	HJ7nJgyI71efNlGGNL1OIhgtK+Zz6XP211397IhbiOnpXHKEkhcU2/o+xOvMibIdb9I=
X-Gm-Gg: AZFdTZcMBKysLKacV0qCjlwbpcoNkKEsr1hgX5z5Xvr7X736VX8LuAl4991KQaxFp7T
	m2NzRF8ZvV4aavqxumzXzZvB9IWup+lLyyTkujZbvtx/0sGibd+OLkBwR8gOIoQOOUyJnDkE8Oz
	1GRfFxbZ3TtLTGOYxQz20te56P5/VtcdewiBhvbJAOtf0duvVH8vOaOqsw7TLV2nmyUHH7FeJd6
	oc8B7GCmD8xCz5ZqKONX0DXKhU0eD417yKEkc30SRudDil1yprnkOovSGKN/pffKe8Mdgz7Dpt/
	ljguzL0Kto30QzKRpB9TR6VWiVUOoQT1/zeVbqTiQUCnqMnCNrCNzJCl2KZglte+XSRPGTu9QjY
	0IWd4xwlVljO7EuKj9j22kAetNcSIdu9diq/LJAM1AHudWrp8r9zfwcKg4aiqYirR//NVuycHo8
	BFk1pgxDbRRRtkgbmTGT3MY0XfFQBw6R1CyVGvU7RT1rqAK0VQD6FruORkrphDO9XCDQLjC+JtG
	JdxCfpDZDih/K8sJyGxHr+g6jGdLWRQcNhyTV6KzhFZbe7LWkPW/vRz1qNa+I0G46ZreWYKlBkD
	ocxlnT8R/iudC57uz8kk+HwTuWOb+oNAUTLcAE86IaqHXw6v3qsgEqi8kLOyYTidMnyycxOoZWF
	pP14TzPjImoTPuvZE3qn+5hbMZcvT1z5JKSGce+KupSF6+IvxlvZyC4yLxlOXO6NUSML+nAIotY
	qBhtHVf+QqTbVakZxaOidjNxBkLF6M3hqZeXxMQdlD66o=
X-Received: by 2002:a05:600c:5397:b0:4bc:316f:8cba with SMTP id 5b1f17b1804b1-4bd9e0bbc6emr106383885e9.18.1797618266231;
        Fri, 18 Dec 2026 10:24:26 -0800 (PST)
Received: from terra ([78.83.170.221])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2c30f5sm11211275e9.11.2026.12.18.10.24.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:24:25 -0800 (PST)
From: Vadim Yuzifovich <vadim@yuzi.co>
To: Thinh.Nguyen@synopsys.com,
	gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	chenyou910331@gmail.com,
	inochiama@gmail.com,
	sophgo@lists.linux.dev
Subject: [PATCH v5 1/5] usb: dwc2: gadget: write isochronous descriptor status in one store
Date: Fri, 18 Dec 2026 20:24:17 +0200
Message-ID: <20261218182422.49650-2-vadim@yuzi.co>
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

dwc2_gadget_fill_isoc_desc() builds the status word of a descriptor in
place, starting from 0. Buffer status 0 is "host ready", so until the
last step the descriptor reads host ready with a partial length and
flags. The core can read a descriptor of a running chain at any time,
and after a BNA it keeps polling descriptor 0 of an OUT endpoint.

Build the status in a local variable and store it once, after the
buffer address, with dma_wmb() in between. Do the same for the host
busy initialisation of the chain in dwc2_gadget_start_isoc_ddma().

Clearing L on the previous descriptor stays a read-modify-write, a race
that predates this series and is left alone here.

No change in behaviour otherwise; this prepares for restarting an
isochronous OUT endpoint after a BNA, later in the series.

Signed-off-by: Vadim Yuzifovich <vadim@yuzi.co>
---
 drivers/usb/dwc2/gadget.c | 33 ++++++++++++++++-----------------
 1 file changed, 16 insertions(+), 17 deletions(-)

diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index 0744dcf33165..2f71a7a24419 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -913,6 +913,7 @@ static int dwc2_gadget_fill_isoc_desc(struct dwc2_hsotg_ep *hs_ep,
 	struct dwc2_hsotg *hsotg = hs_ep->parent;
 	u32 index;
 	u32 mask = 0;
+	u32 sts;
 	u8 pid = 0;
 
 	dwc2_gadget_get_desc_params(hs_ep, &mask);
@@ -934,29 +935,28 @@ static int dwc2_gadget_fill_isoc_desc(struct dwc2_hsotg_ep *hs_ep,
 	dev_dbg(hsotg->dev, "%s: Filling ep %d, dir %s isoc desc # %d\n",
 		__func__, hs_ep->index, hs_ep->dir_in ? "in" : "out", index);
 
-	desc->status = 0;
-	desc->status |= (DEV_DMA_BUFF_STS_HBUSY	<< DEV_DMA_BUFF_STS_SHIFT);
-
 	desc->buf = dma_buff;
-	desc->status |= (DEV_DMA_L | DEV_DMA_IOC |
-			 ((len << DEV_DMA_NBYTES_SHIFT) & mask));
+	sts = DEV_DMA_L | DEV_DMA_IOC | ((len << DEV_DMA_NBYTES_SHIFT) & mask);
 
 	if (hs_ep->dir_in) {
 		if (len)
 			pid = DIV_ROUND_UP(len, hs_ep->ep.maxpacket);
 		else
 			pid = 1;
-		desc->status |= ((pid << DEV_DMA_ISOC_PID_SHIFT) &
-				 DEV_DMA_ISOC_PID_MASK) |
-				((len % hs_ep->ep.maxpacket) ?
-				 DEV_DMA_SHORT : 0) |
-				((hs_ep->target_frame <<
-				  DEV_DMA_ISOC_FRNUM_SHIFT) &
-				 DEV_DMA_ISOC_FRNUM_MASK);
+		sts |= ((pid << DEV_DMA_ISOC_PID_SHIFT) &
+			DEV_DMA_ISOC_PID_MASK) |
+		       ((len % hs_ep->ep.maxpacket) ? DEV_DMA_SHORT : 0) |
+		       ((hs_ep->target_frame << DEV_DMA_ISOC_FRNUM_SHIFT) &
+			DEV_DMA_ISOC_FRNUM_MASK);
 	}
 
-	desc->status &= ~DEV_DMA_BUFF_STS_MASK;
-	desc->status |= (DEV_DMA_BUFF_STS_HREADY << DEV_DMA_BUFF_STS_SHIFT);
+	/*
+	 * Host ready is 0: a status word built up in place reads host ready
+	 * before it is complete, and the core may be reading it.
+	 */
+	sts |= DEV_DMA_BUFF_STS_HREADY << DEV_DMA_BUFF_STS_SHIFT;
+	dma_wmb();
+	WRITE_ONCE(desc->status, sts);
 
 	/* Increment frame number by interval for IN */
 	if (hs_ep->dir_in)
@@ -998,9 +998,8 @@ static void dwc2_gadget_start_isoc_ddma(struct dwc2_hsotg_ep *hs_ep)
 	/* Initialize descriptor chain by Host Busy status */
 	for (i = 0; i < MAX_DMA_DESC_NUM_HS_ISOC; i++) {
 		desc = &hs_ep->desc_list[i];
-		desc->status = 0;
-		desc->status |= (DEV_DMA_BUFF_STS_HBUSY
-				    << DEV_DMA_BUFF_STS_SHIFT);
+		WRITE_ONCE(desc->status,
+			   DEV_DMA_BUFF_STS_HBUSY << DEV_DMA_BUFF_STS_SHIFT);
 	}
 
 	hs_ep->next_desc = 0;
-- 
2.56.1.windows.1

