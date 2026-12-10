Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922913;
	b=1WeExjN/CC6D6Auua88UtT0LL8xL3gpl9VaPawrT2bCUI0Fz84NotC/yq8+nR1AwJqDV
	 wHNlnKo9HQtCLW271TqD6rtnALxKnOwfosJInSMndxErTOly9eOyfxaJpWIuiMvzLerFH
	 1EWLpaZNzAChs3gq4Kj+LMzBwmGMZMcOU/cUgrLRd4hDBbrL2CtdvPeV1Pei2180Xm+rC
	 idX9/DAn3J1pKcw3uTeFndWIp85wRySaryhjeKUNxL2qdlV2VJmLHNxxhuEcZ12IWLIIU
	 BliCYQ51O2TqE/6kPw2ev3Nes6rLBrLy/Cqi6t+SElJTt2931/Pp4k/eoIhPdsi8evQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=m6h4chllMwUN8beKwtF44tn2jptuE83RJMo11bA8yMg=;
	b=ljG7zkRnobFv8DB+/WEeMfIAmOAXrmVz1gWaCNYQzsPPWO7TFvjH38Uhsl+sV5iLIapU
	 DIHGIkbV0mHD3Meo122wqjh3jFH5N/W5Jawp8ap2KteyHPYeUu3yzbuqGwKMoN8ZtUBMI
	 P5egw/ZTaQFIrDFcksIJrmE9/CzdTnqr4VKQAk0itniIIQFX0EoOpaVfhsi0wfrFo222H
	 SmWC21HQnW82bALIyAR9z9TYSD9INGYZAOd57dqI9Rm5f/fnaDU4KBhCD/FPsZLi58N0w
	 PCgICzft1acZG65Zyzr33BijsMaH50vCwsV7GcQNYx9+WssqXqnkt11zznuo3qKmxBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VfSgsAiZ;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B59606A689
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4B59606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VfSgsAiZ
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo948707f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:15:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796922911; x=1797527711; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m6h4chllMwUN8beKwtF44tn2jptuE83RJMo11bA8yMg=;
        b=VfSgsAiZcW4b0hlA7qOWHb3CHcgWmkA+YneELNmKtZvLsFouKPr8yRmAA0zY5myo39
         0tKy/DWiH91E2DSLij2tdnJF7lWHotcbmhatt47nqATfrN2OUdnkpvisfHaC4G+Wm1Aa
         rxir7tEo0jgiBlqt5J7A1cnwDYvpUD7+5ux7mHOAfxmW4b8QzeNm/1c+eNOAMQH3RTmu
         sRuLt7s0PhSKpJqsxG+35BRGhJc3+mMEcsLqOxUyGA7jkcn1S0PPROrt+UE4EZoSRSpu
         rw9Qz0/q0zvpAFPBCmIIqHMfL7ioxcIzILP6ZA2voO3fa9UDrHt6tpzOxZPNRr/SaUCG
         U5Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922911; x=1797527711;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m6h4chllMwUN8beKwtF44tn2jptuE83RJMo11bA8yMg=;
        b=SdMWl4PZar2mkVf5qXhdAPrRr/EeXKzf3B0IHKmDI6uv95OA5eaXlTePh23VQxrXJK
         dHpPm2QiVva6rMvgQoDZE6LhruQubGKvzs3Ft9xwfC2oWKajDFQNkitY4JEU0oY8Tbu2
         ux2KvBU6x4En4TlJ4Rg3F33kK+ChQki1fut1o0ET2YXhwiGWYegFkMX1AQuZADCRZjdA
         Jp9XdN1sJo0eQwGbaqhe2l8ffFnWKvYCrOnEXqkSqvewA48OAtm6mrANIMdkfke6Ougg
         MTTg3xYyhL65ac21WEMV7TDIbCrCCkCaExXy7hsVUn/DiQAd3K0+P6sojEmNH8iGcDKr
         v3TA==
X-Forwarded-Encrypted: i=1; AL+hErEF2rLiB1qdFVs6zxgLaanpmqnrcD5XyYR2z7D8OAntMaz+Mi2ac0eEY4BzQC5hY7iKskBbZzw054mmnL8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGda7aLaxxjh93xYbKE5klmWB5pGwg4dHrdXNEGs7gq3rR+1iMs
	NTBe9rzpHUwx31sRAxKla8UmOZo//wLP+aFSiWpRzx/Skwnnkf+guljFRPyIby6sADI=
X-Gm-Gg: AZFdTZcMdQY3XikHkRK33+Gs0k5gGjMX3nCg6AdYiInaQS4yTDjBwFGkO4yCrN15qdH
	+B+IWXb9ooTxWPfWcLL6RTMpGiQgAp1ZpX0vKno1dMAqvpy0cSPhF1rjJVDUZsjY/FwvIpUEaGm
	5PsjP0LZMDqektJjdkCSBi3s61b+yzPOi8LXwzm9o6o5kiMkpv7t92wEFCu4hBcdD70Eo4b0CzW
	7de7ZpS9F40R3sXnSoKIo3i2BxfVvzGqts0qR0D8ClLvnMHNPDgt4FwK77lyPngT6nw0V1z6rUk
	F8Moa8x8RHy4xrMWMV02lP+gKaF//N2RgT4Gg00oAuhRLt3rWKPsE9WCmPAbCoZ2TcbLpYrTb3y
	jNC4vVwWZOJsdhHHMsMjfCyqJgwFs5YISANcdgvn1EeFxJ/2Ush+xhrYNChuFhc4N+buIKSzIBJ
	6q7BcEBnrZC8MWKSH6LuK7qkJNfmPc/f7lt6h2wLki5H71J4B1/Fz8edtl3dagg0s8Z8+3azGc7
	pZJk48u9Yoy7m+mVzxfWgTKPOjVtje896nBajcbs2OMfWue+8eDhpQZzP+eAPi/xdOcBUINgzdW
	Zhvvw/bMiHCyGl2y2MhG4HS0XK7B0Q==
X-Received: by 2002:a05:6000:4285:b0:4e3:842:23a7 with SMTP id ffacd0b85a97d-4e3084223demr1039313f8f.12.1796922910827;
        Thu, 10 Dec 2026 09:15:10 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028671555sm13554810f8f.25.2026.12.10.09.15.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:15:10 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Thu, 10 Dec 2026 18:19:13 +0100
To: Andrea della Porta <andrea.porta@suse.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Saenz Julienne <nsaenz@kernel.org>,
	Stefan Wahren <wahrenst@gmx.net>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Dom Cobley <popcornmix@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 02/28] dt-bindings: dma: brcm,bcm2835-dma: Document
 the flags of the DREQ cell
Message-ID: <axrfESaJUwTs5e-W@apocalypse>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-3-andrea.porta@suse.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127122236.4976-3-andrea.porta@suse.com>

Hi,

On 13:21 Fri 27 Nov     , Andrea della Porta wrote:
> The single specifier cell is not limited to the DREQ number: the upper
> bits carry per-channel flags (AXI priorities, wide accesses, burst and
> write-response handling), which the downstream Raspberry Pi device trees
> have been using for years and which the driver is going to support.
> 
> Document the meaning of those bits and add a header defining them, so
> that device trees do not need to open code them.
> 
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> ---
>  .../bindings/dma/brcm,bcm2835-dma.yaml        | 13 ++++++++-
>  include/dt-bindings/dma/brcm,bcm2835-dma.h    | 27 +++++++++++++++++++
>  2 files changed, 39 insertions(+), 1 deletion(-)
>  create mode 100644 include/dt-bindings/dma/brcm,bcm2835-dma.h
> 
> diff --git a/Documentation/devicetree/bindings/dma/brcm,bcm2835-dma.yaml b/Documentation/devicetree/bindings/dma/brcm,bcm2835-dma.yaml
> index c9b9a5490826..f81740e49301 100644
> --- a/Documentation/devicetree/bindings/dma/brcm,bcm2835-dma.yaml
> +++ b/Documentation/devicetree/bindings/dma/brcm,bcm2835-dma.yaml
> @@ -37,7 +37,18 @@ properties:
>      maxItems: 16
>  
>    '#dma-cells':
> -    description: The single cell represents the DREQ number.
> +    description: |
> +      The single cell contains the DREQ number in bits 0-4, optionally
> +      combined with the following per-channel flags, which are defined in
> +      include/dt-bindings/dma/brcm,bcm2835-dma.h:
> +        bits 16-19: AXI priority
> +        bits 20-23: AXI panic priority
> +        bit 24: use wide (128-bit) source reads
> +        bit 25: use wide (128-bit) destination writes
> +        bit 27: do not wait for AXI write responses
> +        bit 28: wait for outstanding writes before signalling completion
> +        bit 29: do not pause the channel when the debug signal is asserted
> +        bit 30: use multi-beat bursts

Please wait to accept this patch, ongoing discussion here:
https://lore.kernel.org/linux-arm-kernel/axqVdCya06yQCp6s@apocalypse/

Thanks,
Andrea

>      const: 1
>  
>    brcm,dma-channel-mask:
> diff --git a/include/dt-bindings/dma/brcm,bcm2835-dma.h b/include/dt-bindings/dma/brcm,bcm2835-dma.h
> new file mode 100644
> index 000000000000..ace34c32a860
> --- /dev/null
> +++ b/include/dt-bindings/dma/brcm,bcm2835-dma.h
> @@ -0,0 +1,27 @@
> +/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
> +/*
> + * Flags of the DMA specifier of the BCM2835 DMA controller. They are ORed
> + * with the DREQ number in the single cell of the specifier.
> + */
> +
> +#ifndef _DT_BINDINGS_DMA_BRCM_BCM2835_DMA_H
> +#define _DT_BINDINGS_DMA_BRCM_BCM2835_DMA_H
> +
> +/* AXI priority (0-15) of the channel */
> +#define BCM2835_DMA_FLAG_PRIORITY(x)		(((x) & 0xf) << 16)
> +/* AXI panic priority (0-15) of the channel */
> +#define BCM2835_DMA_FLAG_PANIC_PRIORITY(x)	(((x) & 0xf) << 20)
> +/* Use wide (128-bit) source reads */
> +#define BCM2835_DMA_FLAG_WIDE_SOURCE		(1 << 24)
> +/* Use wide (128-bit) destination writes */
> +#define BCM2835_DMA_FLAG_WIDE_DEST		(1 << 25)
> +/* Do not wait for the AXI write responses */
> +#define BCM2835_DMA_FLAG_NO_WAIT_RESP		(1 << 27)
> +/* Wait for the outstanding writes before signalling completion */
> +#define BCM2835_DMA_FLAG_WAIT_FOR_WRITES	(1 << 28)
> +/* Do not pause the channel when the debug signal is asserted */
> +#define BCM2835_DMA_FLAG_DIS_DEBUG		(1 << 29)
> +/* Use multi-beat bursts */
> +#define BCM2835_DMA_FLAG_BURST			(1 << 30)
> +
> +#endif /* _DT_BINDINGS_DMA_BRCM_BCM2835_DMA_H */
> -- 
> 2.51.0
> 
