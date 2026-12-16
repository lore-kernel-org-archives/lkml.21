Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379413;
	b=cUCy2o0RiXZqurF5VS8p9jtASEbrHzncXvAvz9B5+8zbhoNLPaX/7/bDLxVfiO84vpLb
	 R4GLmAxSysZXOqvXVYAIQdrGsWS6p5KXgry/LN7g3r2suZ+zOw/4ajFJm197+VYy3BE/u
	 w7EaauvNloR1er81msr3xsbZREyaQDRGChpGkBOfmvEm30dCDQkApBy4bLhZV3rePAiFK
	 mhYtAUCzI7bPFdxAKy9T3wr6tAuIP4uu3Jr54T1nl/QKcJclFInlAcwBThw+U5yAGaRKi
	 a3q2ySdfMZk2hKmGUBTUY7ObOxyjk7OwxKqWfzrRiGT7tbSNBl7bzPvvHYJml2aZAxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=qyrsvqODyhWRlX2Z3/5QzA4KV9CLQ3QeMIzFPp4jcQs=;
	b=FN3V2DEVMrqNHLaVcBIgjM05nAAAZoEAxj112Vx3p6uLgG6e49wNt+9RvfNFy36L3gn8
	 kyYLSeRvDvX/jec+ez3By1BExIvTfiE/iaZqtjuICsjV+7GliZSarTdJM0/wUb7Vkf9r2
	 8IaiXpGgklC8mDUKVFx8qeOGnver/4scVkA3mVv12Mt5VL8SzVNkFeZpIeFu+NF74Lfxm
	 mcuAYq/SKGN4YzRzhlzbfbMWvGtn2oD00ypvQle9i9TQzydugFpvGp6d7AsoxHGPxFD+O
	 04be/3IObo30pL2bkGvCssFN0XfBTdjJK+xWclvpLo5tnhpKA6mKPG83rAe43BZG2Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M03OhEZ7;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 307D6606A68B
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 307D6606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M03OhEZ7
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-8479f46ecd8so601368a34.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:03:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379412; x=1797984212; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qyrsvqODyhWRlX2Z3/5QzA4KV9CLQ3QeMIzFPp4jcQs=;
        b=M03OhEZ7fxRQTvXJ7TwmPisBmx6Lp+xcsMpof7DdzMvMVK2Y4xAe5akv3z/GtceIbc
         4CTQWE2uZd1Fy9SdDZfSXzJPpztC05LF+KiVLYHlsS3pTnFAXOSsVUYTultEMbEdKe52
         j1Xuy/8hFvglnu7DccTAQUG5aAuWWHoiNGHFaapZEBqylo1F5CjfgN4IDI4FfK0FHQVL
         pmHrACgmfaxMOPCfYD2dAw4gRfav+AymaphMyUDVMRvEO38hSL98eaxNmfe9GNnGFy2/
         HjZ23tmO6kfXSwPd9ABbsFMYADdMcnrCW8ZVljj8XwFMmjNxj04ISVsJdwSCJZLzY2tc
         HAtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379412; x=1797984212;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qyrsvqODyhWRlX2Z3/5QzA4KV9CLQ3QeMIzFPp4jcQs=;
        b=PBYyanddnPITuWvnp76L/e8IIJ0M+ny9kYtEzuuYaB8GEEbDk/xvmzr7blEjOGxp+g
         YRy58O8oaAgbim1y4E1f4sW3engqA7QL5xG2tSYE+OlkTOoTuLc2OV9wRS8nT3cDKYDx
         2ayzW3mPn+Qan1e5AtrNZqucWDhLvCW5WzEHtDjZpeXuXDnDx7LBcAyDXSbsyilECABw
         h4INGNv2wcY0QbHXixuj4OEGwFAbU2KnlkJPEkjbyaTGEby2ZyO74hq414E5I8g5cixE
         ojK62LqPna4dKZmZtb3Wg+UVBcATH8HHpWm0kVsHoa3x+OIxo8WUiMmMhfxmLs5pt/nY
         Q+uQ==
X-Forwarded-Encrypted: i=1; AL+hErF5WrLoXiYiUoU9j0wvd6DXnkC3+TsJeqh1eQPmc8WqDYrQdNVuQqq4uvE1bGNmCHqedSb7rqOGZ8w3taA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoftNTyVWyMm7mLprTrj7J5fqFmQ4XK2D1bi4T5vifFFuqbXlx
	YqdoM0pYRjzkmkZj7KANlWy5gK0it8O4EbybMIZanMVcCACTx7yHlG8t
X-Gm-Gg: AZFdTZc5LufuaC+jRgExkvRhbmyKPTs6v1U/DAE2wvPgwb13noeVyRk25DRFjz5ueGo
	SrDFt+KC8nT2JjzougF5FAeuPJKJ1AttxZFH0Xe9NGr6xELUbzpzVCdGQ48z5oyfyBkGKKxsZNQ
	Mwrjqw3Sk+Z0GVZpgO3HC4t4LsGieKFExm7cooXi2/Ku1ya79iT7yBaqqKaigLReL8+gChaIp9Z
	CWgih8ncXc/CVmEkLfHT0doV+pVjns0k984iCG+59jz/M9q43aJKdViJ7NELuag9eYql8C3qVXc
	v29YKmLn29PhKu/cuWT5mOawEug6PVSGGcN4i9C1xUr7qgCycJDUAzfGoEwCrFLPdVqx7ZGF2c/
	palbZWz3nPCgo2gUVjpu0m4Pke2DGNxwm03e+iF+7X37L0bXTMUE85xMcYxgvkWLRrkr05uySWe
	FWOQb5t0kq5Y0XHzLM9JSfRaeb2DWeT3IOLmsZnhKw/jCKQg3g/B6TJLiPcYo2FztSSghMmGwRN
	Xt5vd4C94eg5tnAHLn8k71dIRIIPNXxk02zgvk4+2DhHl22W7vT/EynU7YWbemRNoh2TfsUL5PJ
	Fi1Zr/Drbqha3tTL0rUS/RfzzDyLl84UNE7VvXL7ZzOE2R2MZo7YtGxUrYGstGkbUM3kA2nAwrt
	kLBRMggB9tt1PNxj92Hyyk2oZkYmp9/Jt6e4JyyrH+E0qBrKCAgJs6jiCHuo86MPlBHr4l54jDh
	8vFIClxyitJPR/PGBgkEWJiL6Rbn4bCsUQB4oAvxxNxH2JT7N9Uzt5NVoHyqEEYxLbaFNIXLT2R
	iM=
X-Received: by 2002:a05:6830:4c02:b0:7fa:ab72:9e01 with SMTP id 46e09a7af769-8661cc8d4fcmr249457a34.25.1797379411947;
        Tue, 15 Dec 2026 16:03:31 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:31 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:01 -0700
Subject: [PATCH v5 02/16] dmaengine: sun6i: use the channel pause enable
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-2-71b695390a7b@gmail.com>
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
In-Reply-To: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Jean-Francois Moine <moinejf@free.fr>, 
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
index 495bf2e239de..a57f530c6f70 100644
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

