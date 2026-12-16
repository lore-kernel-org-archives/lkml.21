Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398759;
	b=AXxPFTeTTK6zKSPQ1ozfI18J9bwHz+7EgeMck3xlJB1bPALO0YCiVK7utEwXh8XsEKCl
	 4hUCxE5o+XwAfzsb4e7rciCze+8c658CDh2W2bP9g6/Mew1gKQqC2tP0zPKmKFh+sZhW7
	 2SpEWSWszrXiH4PSwO+cUSuoSWOnlCZvGWujCe3UVATKxMOomXzI5oFCXxTkXP3bETaSd
	 LZECpSKWoyY7oZFQX9bnBX1v1R9OBZkLAYZa1CLL4zmw9ovfpusBNCt9zCmKgvLRXYWga
	 sfoDpN+B1zALgh+r4O7JSOq2Yx3La0yr85Dtl05pIJdt+wSHJp7xfUwcmplhd5jWEgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mWomCJHX9XSHxjnL7++FwRl6Obsw6pQote4cVfqZ3FA=;
	b=lisrODdvLaglga0ZC8F2eMpFn5+O7hzKIvF4iUXP2sqCnPczFcgKcDZs8Rq/fxNXuWtw
	 3wh2Ex2wLIMqnpjLdneP0/x0WXtpJwzXGH4xwKVYDkWMHbMGo44Vdqy0X0MyWJ6BGSkfd
	 t3g4fg9NoOtv64vXcIZNbXF/cc+bxJ1Vk0F1xQnsxxWIwW6v/qY7Bq7gj7GCPspwM1DwR
	 tozwH9VD2xSp5XPEjM1/ZEoGlzJsSQQ0RMMKmGv8IVaFFNtQvccYzi3Ni7TT2yyvLZ1DM
	 K+2anbWYmrurowKN61iPlRLR5j1gz/Gr7q11mGl5QhHAceBryWEgInvbWqQ0J/ir+6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q02prgQ7;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D1E606A6A0
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:25:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2D1E606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q02prgQ7
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-8651abf0325so935308a34.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:25:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797398758; x=1798003558; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mWomCJHX9XSHxjnL7++FwRl6Obsw6pQote4cVfqZ3FA=;
        b=q02prgQ7vVp0IWzFOj/HfqkUynnIPj845QfjiixsUMKF9bcWeUXBb3kKH+50bYchzC
         n2Y/BiGeIU66Co9/tEx5wUyn92tfr+LBgJ5ybR+vjPxOi0gL8Kr0TBobKqPjn6to6nvR
         KWvex8HUt+ugUikUQCK8cmTedEQjmxPkMe2khEDTxRwjqdStn49jBsmGCn3N+TAQYXlz
         d6FfQOUA8elBEewDKtR0xUAr9qbimTOXr9C3ewKPIVuNSElAV4k35fty8xiU+1rU3rWF
         ahelt8WCTZbuPlCKzExtL/RpQXF16slUw8K3ltCym9DIo0PABUZ+wZJc3dZ8QF47kY9H
         16Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398758; x=1798003558;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mWomCJHX9XSHxjnL7++FwRl6Obsw6pQote4cVfqZ3FA=;
        b=Xl0hQYoOfOifN9WAQb+XS2OlTfOTYGfYulryNPxwePAR7l3nEWI94dxQi9NWD2hGTs
         vsfVyuyHXHGbIJtvcH98EUF+farseLTXBTTjcZt0BzV/SKPX5vzJqE66IcCdTMQKuF94
         3LKosgybg6NliiWFbCJMQ7LPABGF+nA1fr1I/U5ebkBnnYlSHfhZFGc/6RJW1KlZXGyb
         qZHTWDb54TApb12a5JaD738fhN2juMg/aYjOiBjzK7Vcx/g3YmjxA8SjQOb/K90lX+MR
         +xclJgJvLKETvTdthso23RTVQTq98narhi1Zyh3RfVl7AKDmwv9Hq+3NycVycqruVG6t
         eRLQ==
X-Forwarded-Encrypted: i=1; AL+hErGPI+4M+7D1S5UbA3foePU6XzMs52lPp/P72WmT1hzgbA+QfSoLWS4GEvyQwZcPAOwbHSOhPT9zM2TXl/o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFN/4d8PnLzrUlzsriOzR923gkRDvXpOvHNr8QewdDLp197cYUi
	7iocHBP6ZALdiNWo9328lu749oCYEfxiemOjicutQlNXIGEkyUrct0SA
X-Gm-Gg: AZFdTZdxRMs7Cz0AF+SaBhr4sB0Kz0KM32Fq0HPEdhLUBrorTrTfN07apkG+aHWpIfw
	ZG65U7VENQXSvBqXr6coFX9Nd9xfmIV+H9EvbSXBx8/cSAYJXTZUEEF+4qMxxN0qCs9i+f+Y7DH
	VF5wvP4zWc1q+op+jgwmVgcsIMaJBP8ZC3K5G7RP6werqqeK8zWjsz7UiJaQZlxpETHv08NPUaj
	5o1sboAgZL5UiQLow2TBwItjgi2BhrwMZczva0WCuGVzJlku9tJKqhqyESksO0UO/wxvJj7dCcv
	gqCMV3LHcmSEjWzyFNoyhw5TzXvuUmIxRUDJjd0Wehh9Zc3z+6i6Rb8ecbz2rl8LdQbeQ/ywyts
	KTAG5CRbngZW/brXfYU6MID7E81JsmJ2i3wSMfE6fh9sXd+Am/yA0adyEFmKl51RNTgbC+PYy6H
	1DRqGl4g45efaNEajo4a/2DFqpwChEGhr4kjqmZeidn0vlYvzNzAf9FOG832gsvqtexQfQCXrLU
	enswWdGaG3dBLJQvWocBmw4uy/hlk5hc6+duGTqD6F3pldLKNDC9NRtZGRL9BOo4QRrkIIlmkQn
	Lc+6SrW1rg9X5XKp8lti7S6t1A522vzHav7MfqdcJv2op/Rl6m5JZ2lLl63N7A+QtzLLk0X9eVk
	cv7XkHylp/pZqSi4DQ8NuQQL3bEegQcAZgO6CSdx8oizG+WJTJ85IdyK/nLuaJvYkUqkyiA9VXz
	rJDJ1z2CFBovEj+95o/MhWxr92bHmJhm0Twa5/mT27ga2IDIxgMwGcY+ZSCzKF0STUssaIevwJd
	dLS
X-Received: by 2002:a05:6830:719c:b0:865:f391:4f3b with SMTP id 46e09a7af769-8661cdf02d3mr958802a34.5.1797398757847;
        Tue, 15 Dec 2026 21:25:57 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596180b11sm4367738a34.12.2026.12.15.21.25.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:25:57 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:24:55 -0700
Subject: [PATCH v10 3/9] dmaengine: dw-axi-dmac: retain descriptors when
 termination times out
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-3-ee1f07a2d5fc@gmail.com>
References: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com>
In-Reply-To: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com>
To: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Sergey Khimich <serghox@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Baruch Siach <baruch@tkos.co.il>
Cc: Mitch Barnett <mitch@accuratesound.ca>, dmaengine@vger.kernel.org, 
 linux-kernel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>, 
 stable@vger.kernel.org, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

dma_chan_terminate_all() warns when the channel enable bit does not clear,
but then frees the descriptors and returns success. Its synchronize
callback only drains virtual-channel callbacks, so terminate_sync() can
also report success while hardware still accesses the transfer.

Return the polling error before detaching descriptors or changing the
peripheral routing. This keeps the transfer resources available while
the channel remains enabled and lets the caller retry termination without
treating the timeout as a successful stop.

Hold the channel lock across disabling, polling and descriptor detachment
so an interrupt handler cannot restart the channel between the stop check
and cleanup.

Fixes: 1deb96c0fa58 ("dmaegine: dw-axi-dmac: Support device_prep_dma_cyclic()")
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 37 ++++++++++++++------------
 1 file changed, 20 insertions(+), 17 deletions(-)

diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
index 44c188d6c437..19c19fb34927 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
@@ -9,6 +9,7 @@
 
 #include <linux/bitfield.h>
 #include <linux/bitops.h>
+#include <linux/cleanup.h>
 #include <linux/delay.h>
 #include <linux/device.h>
 #include <linux/dmaengine.h>
@@ -1180,30 +1181,32 @@ static irqreturn_t dw_axi_dma_interrupt(int irq, void *dev_id)
 static int dma_chan_terminate_all(struct dma_chan *dchan)
 {
 	struct axi_dma_chan *chan = dchan_to_axi_dma_chan(dchan);
-	unsigned long flags;
-	bool enabled;
 	int ret;
 	LIST_HEAD(head);
 
-	axi_chan_disable(chan);
-
-	ret = read_poll_timeout_atomic(axi_chan_is_hw_enable, enabled, !enabled,
-				       1 * USEC_PER_MSEC, 50 * USEC_PER_MSEC,
-				       false, chan);
-	if (ret)
-		dev_warn(dmaengine_chan_dev(dchan),
-			 "%s failed to stop\n", axi_chan_name(chan));
+	scoped_guard(spinlock_irqsave, &chan->vc.lock) {
+		bool enabled;
 
-	if (chan->direction != DMA_MEM_TO_MEM)
-		dw_axi_dma_set_hw_channel(chan, false);
-	if (chan->direction == DMA_MEM_TO_DEV)
-		dw_axi_dma_set_byte_halfword(chan, false);
+		axi_chan_disable(chan);
+		ret = read_poll_timeout_atomic(axi_chan_is_hw_enable, enabled, !enabled,
+					       1 * USEC_PER_MSEC, 50 * USEC_PER_MSEC,
+					       false, chan);
+		if (ret)
+			break;
 
-	spin_lock_irqsave(&chan->vc.lock, flags);
+		if (chan->direction != DMA_MEM_TO_MEM)
+			dw_axi_dma_set_hw_channel(chan, false);
+		if (chan->direction == DMA_MEM_TO_DEV)
+			dw_axi_dma_set_byte_halfword(chan, false);
 
-	vchan_get_all_descriptors(&chan->vc, &head);
+		vchan_get_all_descriptors(&chan->vc, &head);
+	}
 
-	spin_unlock_irqrestore(&chan->vc.lock, flags);
+	if (ret) {
+		dev_warn(dmaengine_chan_dev(dchan),
+			 "%s failed to stop\n", axi_chan_name(chan));
+		return ret;
+	}
 
 	vchan_dma_desc_free_list(&chan->vc, &head);
 

-- 
2.53.0

