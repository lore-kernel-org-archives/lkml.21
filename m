Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730027;
	b=IG5baJXruzG6kmkx4rlqZfbB6Q/bUV4g0rchNmUobWdxdSyel5+BC0IRszohQogOpX59
	 sg9myTUsLgvJ4ret70UFR6f2mAT3QwgLh3I/a2deJrLnF/Zs75sJAY20HgQdFAKSDcUMp
	 tLSS6s+nYhXpCtzz52q8crP3kmj5Vypy0r5ZGqCcLrqVXs5WNM+hkXEN2k876quq7DSvq
	 d7VaRxXPA7VdqaztP7WexFJFC/SN9Ccv8alfpeo1bREQMSufxFHiKX4Q6x+fRMgOq5xhg
	 ZC6vFVjdYjoD3TdoG+c0nz+QttjDUyGi/QXixkAUndQl4aDkjGkj29Ezvbn8lbU9uCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=QanKagcJaAIRnORo85Yy97ShR3RUBGv1mteZ4gsHqes=;
	b=ujbZe1FECCUB2EgVPeAqGdi9vvg/VQYxMFob4cZYL9bIfaKAajd/U5H6MuwdBeCOMi5i
	 X74ypAOJ9B+ndtGBoe7ToD7M7KZB0zrukud7cRINrtvhyMxM1K4LgySZ+b/UB/1HkLXzJ
	 6AXgFnmex08lqr1SZyuojbYqraPPu85iHrATrKwuWATZu1wRE3hwRFxsTRUWngeghC2GX
	 KM/yKeJuwR9sCge57ioFl83Tgvp4iOfPaMAQMV2TiEZh/8rl0igecOaSXkN/nUqVCTDXC
	 +UiQ7daDGZGHan+pugLfWOv171N/ez4Y3uomcgvqxkzHcf0VQ6JpKGHGg5k7nEwv8Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O9zs1AN0;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9629606A6BE
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 01:27:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9629606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O9zs1AN0
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-866154e7ca4so1405393a34.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:27:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730026; x=1798334826; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QanKagcJaAIRnORo85Yy97ShR3RUBGv1mteZ4gsHqes=;
        b=O9zs1AN0w9VA/wJl9X70CyWgWlEK0I8pQLr9FqmPbq5knAiSXpV70BvcrGZMVRa6qV
         arR46U0orqAR+hziFFWjKc0dT0vlocLhB8CfGIMg28kS6oUZc9gr1z1hAGyoOIqOZEcZ
         JqQ6VJl9lWcZ7XmIrQYeXsXUpehmC+nufj1ZmsdM78u1r4DR8pPqHUAyRs+yjSM8uHRF
         hILFx9Mlea/6gVbxuQpLBc+h9GDxgBD5IzXkPN8VeVDtqEgC1SNlGoEw2mWjLvVmZ7IY
         2ezewTKwSgCmPiG9Gm3zVxmXPGLOPVxqx2hbcxQ28mYy8EBTtzw/ZI4KnJgCK8DmOqVZ
         grvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730026; x=1798334826;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QanKagcJaAIRnORo85Yy97ShR3RUBGv1mteZ4gsHqes=;
        b=AZN019Jayd1CxBc89SP4hR/xy2jgHvSm7CoRuPDCcgmD1BUlVEvpgcawEF9GGg0oRO
         motKdIAg1c2cRkrmpX8/Yquny34cIeVskzPnpL6wmLiuu8qfVlJYBRB2Y9DJWevhbxhW
         MOpvlFlBk9mYdRV3GrciNOuqI5f38/9/iIYv8Q8TvD5HarirwchYooE875K1SoiqOb35
         +NoDEtJigIrJuUZL4IB2s3VnYji0y+TrTCpel/zUKGa0vTMGJqu4z5JKd1OokZuxlaop
         n6HhayKzIemuuy6Z7FNYSXBJnNyNpy5DGXI0GNzwdBLcYRvxeKjch6qCnUmtSfLahRD6
         XHAg==
X-Forwarded-Encrypted: i=1; AL+hErF35Z0MdoKmFuOb/AzMaiq/qNDbEOqJSi0WtXiQpRkcGk3CA4xFe9RmdsNsEdj3KX/Fa2p+JQ8h3As7pUc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcoVBI3vVNxzjlk5OA0/aYG8XB7Q4YpNr6tUwRSAN1BpWPyeUl
	fT9TNjxZvRZbRzbYHg/7rkwIEqybI+sIWvIzQ+6wQlNfE0ti3rVkREEF
X-Gm-Gg: AZFdTZeweF0rTrB98fHLZM5xhNSMqEUpYA8sYCLbho3Adg2U0xL9TANKvl0EJ6S91RC
	BbgwC0KsnplR38F2oSVGwyz3NAKjB/4dxDnQPJC2cxBvAL6AvIp7YLM4MyALGqr0/YNZOJsRqS5
	ahpgwa0snGOgaPlPb3T2IggQow/+icxOGp3uzM6RIqIn9U5bL9Zdu+MkHeu/g6fqB43enyOMS+s
	ILzzYxTiOYy+r++9cY6hdnucamZtDJCnMBHryZK7URrPqo2KOXA9K+0qoSg6CmR9flNlkL+Okwf
	ELfbf0Uws0wAYJqSsiypsz81nwjas2oDxBD8w2GUWIzL1YK/Zx/Bl+FJ2ceq0VAsI79N6yya4hb
	V+uIG+O8vbwSkHkKz34M+obkBeOez1HAoM22lvu7vEZ2rMxdmSBQYu2Gc5KZ0BxWzmIFpL7DmOg
	sPdpN9FnLtFFiZlvUQsKa+6QLW+rDPIigUn2Jm9VrmROYVjmXEyCPVCDeQSJd/2lxSYOFkj88Ho
	2Rei/CahF9bcnSuJzQ1yJ4TCeYJt23Mg6X+PpqDqbfTYvX8dpUO2BAufqGr4aMjPGBuZ9u04xy8
	vZlFrFuntJQqDtvDeXSXKNluGy1Cf4nJ8DOHdppVwwfo2oBnxLik6NASLb2FXZmQ4OoZfoNnt7l
	9qL+te6h9IAA3Q+WMRCiVgxAeTiu38aI0I0ZmIDJ62GFoIB2xOo4oQDUPZYRU82mLxN64buCjeR
	xys8MTuJmVdObXtRoVqyRXqVxEwcEAo4mfhe5fMBD4y8gDVa8VvATMhPa4Sk4ctmLTOyO2H/7Al
	sTY
X-Received: by 2002:a05:6820:1353:b0:71b:cfa4:c1c4 with SMTP id 006d021491bc7-72ee09f88famr1717651eaf.48.1797730025696;
        Sat, 19 Dec 2026 17:27:05 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:05 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:19 -0700
Subject: [PATCH v6 10/16] dmaengine: sun6i: use the channel pause enable
 bit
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-10-46216713522a@gmail.com>
References: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
In-Reply-To: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

The channel pause register uses bit 0 to suspend DMA requests. Bit 1 is
reserved, but sun6i_dma_pause() writes only that bit and returns success.
An active peripheral transfer can therefore continue while its client
expects it to be paused, for example while the 8250 driver reads RX
residue and copies a partially filled receive buffer.

Use bit 0, as specified by the H616 DMA channel pause register.
This fixes the pause request itself; it does not add paused-state
reporting or change the handling of transactions already on the bus.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index dea496bed807..039b583c5c8e 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -71,7 +71,7 @@
 #define DMA_CHAN_ENABLE_STOP		0
 
 #define DMA_CHAN_PAUSE		0x04
-#define DMA_CHAN_PAUSE_PAUSE		BIT(1)
+#define DMA_CHAN_PAUSE_PAUSE		BIT(0)
 #define DMA_CHAN_PAUSE_RESUME		0
 
 #define DMA_CHAN_LLI_ADDR	0x08

-- 
2.53.0

