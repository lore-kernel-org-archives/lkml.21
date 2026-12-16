Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398757;
	b=LupSeXwipGb/U9irw5nhdryyamW5GrTBs46nUstg3i5TW/YKyAsOVC20gobYfhphYqxT
	 6re76Hzirhk+czSssVGN87x9x7b6mrLOY/+kkKcYxcmPlwmBNmf74cVx7x/kN/98TCEpp
	 vhIiIr7aOFXeP0Na4SaStN+9Uygs0e76JIuvUEOUKRwtayrgAygih8143+VUV4Y2Q96gJ
	 zGyy/7HZ9hzEAe5FpdRQLAgeo+k4Y/M4bXIODG3z/meyT//caXlmNZtlpk+31I5T2xILK
	 po8zXGGG1gERyVTy2Kl/qgjiuk7K+lkwwtf3mCg8WTUk7dKH9ISTwhkUwgPcqSdh4rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=5zrIfgc+ZDHkz57joqevAzZZ0Wiio2p2LucuUovn1qo=;
	b=Vggo4A26ctoZLdQw2dirSSwCFYO/9u+PuOv68z1R2FJTLtNZvpZTmt2eiWMPYMTDBWhH
	 kseP8pGnEFUI3/ZeMKPs6stfvwD7i0ZVVyIl97ypWQB62WFiyI7Rkp5iNfg8McaYvPvG4
	 QdLSbtcSWOrWrpYHs81rcct7ndiqmldYzAloDW3tIwRw0sbR5NF/2wisoA8x5wb6gqhpO
	 EqR6nrwZNngofvvsuR/yN8QY/pC+5XFMmHjJoCziRPx1tuv2zs3EE0H7/vrdJMHE4tnVi
	 4pLRy0/PYtGhko4oAzTAXjzv7CgJlGRCrIpWC/oVthmwTy1s8ETwIB9ocYnVjJMYpBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xRjQFxYp;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 609E6606A33D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 609E6606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xRjQFxYp
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-8654be80da9so1015515a34.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797398756; x=1798003556; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5zrIfgc+ZDHkz57joqevAzZZ0Wiio2p2LucuUovn1qo=;
        b=xRjQFxYp5FzmzF68qCHZnbKv+AR+u9pYbS7/jG3WsdLJOTFM9OlmCmn+YUJmci0nzA
         3K5KaSG7nP1+v0X2b7sK4srkkRthn17Ohccadoxd9adcEFz88rToDGbDhJISMTMUeWz/
         xi7JcwDvtogSouOqA5d/lmFHxo1s8wja6RvBPtRCFRzv/63HL28kgiqmbSWT7VpnfQgK
         HxOcT4yjfi09wjE2SdHQ3ZEuVl0v0TEg1sDYgaN9lDSxVsHGgCysTHaMjl4107okJZPY
         u5wT1ifhZchcqmbLMcFIRdhr+Kcj729t4AKKuanLLoEbsSocgEcsrE4iUhhEJhoiicHt
         Vj2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398756; x=1798003556;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5zrIfgc+ZDHkz57joqevAzZZ0Wiio2p2LucuUovn1qo=;
        b=R7doppCJFCG+s4OXArFFh6t1hVM/Ufc2Q6VdRMSk0h+pcWVmjtOw0ulh4mHdcXx4mK
         MXzFr68CUtM80KVLntEjH8CaTa0WcxePuDnb42wbQvj+8Y4EAtLL2/+m3fJombtsYPpE
         x0ARRXppB4URIubxgEdseyUOieL8EgZCAwEahtGGt/KAvSunneeFj9UY7qRN30+r03/j
         m4SNbzkPfJM4DOKaapgOTAIbUR9dcCX39wOzVmdRX5n/N/q6hTtX9iKaEB/nObt8FwlW
         FaLXo+snAtqrIV3linK8GK7dpju1HojtJ3q8TBQdCG4mnYhM+doUPymc6JrAgq33+WUR
         zjzA==
X-Forwarded-Encrypted: i=1; AL+hErHmgnWMw2r5TS1oSiTYY4r6RQrGhxQmy3YqgMKIxtQzSSW+NwhqaNlzVjhGXtCh7nA51nxrAgYjnDtRGUU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5xtsA2ATrxB+ycTJgiyj0IfV+bWSDAkn7+c2C8ZL/xDrlNzEI
	vBLr0em2syo6SuM4uZ7V8RTZDfq5aGgVXI2aKEwqXvFMR7wFBdeefz+Y
X-Gm-Gg: AZFdTZeECQhja3hBjAUgPqOLGxYyXzMLkAx7+vWtvi+aUYzldC0SLRyqaKD0pLz6lZ6
	eCkeeayvc37LMfoDGp7qAECYRKVK8BuqA/phXJ2sLPyxA9JmbIGjrpkpB076aorex6y9iuebKu3
	fuladEUB6QFGcmr1R6TIoGvPx6DWjlUeIERJY6DLTB18dp/cl5pLEoeqVA2E73k9KNw5hHRlaOI
	bN0NwayFz9Jk7Jw+hbUCDQluqWEZRlWaXkoUHHspQ41GYbIMVazp7ic3wcr6GJr7+pTXG0XL/Ef
	2qDhYPft80/aQfKV4RNFjiUfeELp8glVoOGkkQ4gjKbOm2mU9BYMnOCi28GyqUrJwKMY9QqQIW4
	RayT86z4ia8Ox8c9teFCIxS2GZh+/JVGwxkOxbC0m+3EkhToQ+tXZpRiEo59Ra6NMNkoWlHmvcg
	OhKkdl2Y7VvlhV5po4SwPhUDw5UYBag96bypZdgWdeL6zKpIbVpg1jvsNqZIBG5O5SsscCVhaww
	Ul6SKiVB7SmO3QbJz7HB34yI0x6kw/EbJtb2zR5eYhalli8sMutIKk6bt0YSqJz/HkqRZ236qSe
	yFi3hayWmMzThBBqyvgddwALHHM7emg2607uOcywEyW7d/VqKTks0HE1ynJGLm837tIX18e8apF
	0sazsK1ekI7OCgWMbN/42kAkZB8dsOM+w0bZFAnP4+f2p8ajoDMzbYPGPT42UoPI4yH9KyEYFTI
	CrSbccKCR5KZQDweMCBIOekvlk0pfbuqvqVA+qdHKAxKgYzUU93gQ+MOBeizuPswB3y4BvENs09
	hBz
X-Received: by 2002:a05:6830:91b:b0:862:a48e:24c7 with SMTP id 46e09a7af769-8661ce09cacmr929133a34.30.1797398756357;
        Tue, 15 Dec 2026 21:25:56 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596180b11sm4367738a34.12.2026.12.15.21.25.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:25:55 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:24:54 -0700
Subject: [PATCH v10 2/9] dmaengine: dw-axi-dmac: poll the correct enable
 bit during termination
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
Message-Id: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-2-ee1f07a2d5fc@gmail.com>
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

For channels 16 through 31, the channel enable bits occupy bits 32 through
47 of the extended DMAC_CHEN register. dma_chan_terminate_all() only reads
the low word and tests BIT(chan->id), so it can conclude that an upper-bank
channel has stopped while its actual enable bit remains set. Descriptors
can then be freed while hardware still owns them.

Poll axi_chan_is_hw_enable(), which already handles both register banks
and the smaller channel layouts, instead of constructing another mask.

Fixes: 495e18b16e3d ("dmaengine: dw-axi-dmac: Add support DMAX_NUM_CHANNELS > 16")
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
index ccb3c96c935d..44c188d6c437 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
@@ -28,6 +28,7 @@
 #include <linux/property.h>
 #include <linux/reset.h>
 #include <linux/slab.h>
+#include <linux/time64.h>
 #include <linux/types.h>
 
 #include "dw-axi-dmac.h"
@@ -1179,17 +1180,17 @@ static irqreturn_t dw_axi_dma_interrupt(int irq, void *dev_id)
 static int dma_chan_terminate_all(struct dma_chan *dchan)
 {
 	struct axi_dma_chan *chan = dchan_to_axi_dma_chan(dchan);
-	u32 chan_active = BIT(chan->id) << DMAC_CHAN_EN_SHIFT;
 	unsigned long flags;
-	u32 val;
+	bool enabled;
 	int ret;
 	LIST_HEAD(head);
 
 	axi_chan_disable(chan);
 
-	ret = readl_poll_timeout_atomic(chan->chip->regs + DMAC_CHEN, val,
-					!(val & chan_active), 1000, 50000);
-	if (ret == -ETIMEDOUT)
+	ret = read_poll_timeout_atomic(axi_chan_is_hw_enable, enabled, !enabled,
+				       1 * USEC_PER_MSEC, 50 * USEC_PER_MSEC,
+				       false, chan);
+	if (ret)
 		dev_warn(dmaengine_chan_dev(dchan),
 			 "%s failed to stop\n", axi_chan_name(chan));
 

-- 
2.53.0

