Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922826;
	b=NNVWYunh7uaFx0fPpnnhR/nk8cPmOSFrIfZx+jFDpP3KZiLIZT0wutSVOXYQcbxsO5dw
	 cfWrP2jGaetkT+qQ0OL5nHfs8BXkRKimGorV3S6pjtCjz0aWdxElNLPLDs3hsy7Nb4Hrh
	 Sz7raFNhsbeudbr0DQ6OoeL+Y7V/1pY9uv0VeDHUp3BE0avPB/3f2dK+jzJ/SA9VoERz4
	 bHRRV69dp3EmTka3PPqIPuJlpNSpP3gs9TBJjjRFGRWHL+mafHplk76EntTvk7ud/b9kb
	 rWnr6lfYMu30dkOlT9dhw2zY9gPl/7SP/HBCtvUoJHiqVmOkQU8fHXnYrsIFMqm9zeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mGNKp41dLoQarYRFAgBYgP2W3X2bmSV52t4s/K3ryPI=;
	b=kkC0ZWjW/F8PTTlQTK3PpKmL9/wV5rzmR4U9vdlg221lLeQSwR8Lo5Upnztib5XKZGET
	 0eE3mv81pcJV4HbswpCVkX95dDk3lK+itovCh5k/G6W++tH0Rqg5mmGxGIgUyJtATRWGp
	 9YrviNdcJhYfMGw0pdXSbi06bEeZWgJaraLWmQHoX6MGCNVGyXrYL3ucFH9kihvXeNRll
	 J7+z1fUg7TO3L6Rkg1S4Ls18AWNanHVBnpRZ8PrCMrzHvNAN0HHSTH93xKS7TCfYdl8Hz
	 L0XOBT1LowAFzPmGDlpcLqwRTjaXyiot8W85ZcpO/5nak2hFTEgdHiKHnGKEXOTwzrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=HFyFehjD;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3191606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:13:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3191606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=HFyFehjD
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so270005e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:13:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796922824; x=1797527624; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mGNKp41dLoQarYRFAgBYgP2W3X2bmSV52t4s/K3ryPI=;
        b=HFyFehjDT0nfUCxUOBkzTkmWkkpUqgAS1+FheY5yUwdlH58olLfTQ7dsQOWeOsmKSW
         z2Uoi57YFE7Sup0FvS1/UUcFz/GQNdFL2b/4yJXNF15lDp2Qp5uTn95JGNJeTK+LRXfq
         mybB9TY3GHCpwvd64vS4cIub3gGqG48aIzDfeMCepc3aA6phvObJgi4fQzTu0JhwW0Em
         hiAqYdpwHi0B3mguZXZTvQLUtMxEeWp55ymYKATHvTQbe44EaEQ+jvtcdHMZzEGtxURX
         2ptpguo3ucQaPcZJPemt3lX+kEpBcxG1mk2KebVKYBgPu3cPwWWV4X918xeC/Z5OMc5+
         hLjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922824; x=1797527624;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mGNKp41dLoQarYRFAgBYgP2W3X2bmSV52t4s/K3ryPI=;
        b=cwsybREs9DImBSmUAOP0C7FkXl8UvfLqHkeued+GV5bx29GMTJ9XjJsFQ4j18MNeF7
         lTJxfnFMvDEDYopjRHGSHzyG6WmekWAKoVEWIdb5+270C4jFXvzeh9uMR+jObSQIdnmW
         wrTRK4Yz6cWEiTbOQajrf5D9F9SARqxBnkWE7Fb+g6dLRnh7epGXOtaaGIedffoq8xfn
         bVkrJAbpMJyTFhD9ua/zh1nAOlPchXZxlPB6B4gBIelrJUvEE2TH28YSzJanfITwyFSx
         w9YVg3wmhKadeV38GCPnFRQZyyBYqxkFJLBoUDLzl1AScYEe0CmUPU2WN6zCcJ2ybqTb
         RQSg==
X-Forwarded-Encrypted: i=1; AL+hErHqnNB3f0Wfs5To9Pfznt63xRoevBblq55WsCy+BuGnT1/W6dfvhE7FYQkG0DJi+nw+yGTAnLKBeA+R+Tg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jNdJhKPz0XIi4kKbXKOOK8gq9BvsTDVv9oYXHr8SXv27zwuw9
	bIkE7W562gQQOo7UITMCMaDfCBVn0UhmvVo8n1mghLsKvBIxIwz92np3rtP9JZ9O1sk=
X-Gm-Gg: AZFdTZeBOg8ytEqGFgLa3dz1MMpfJ7ZkAdAUvwmcHjHh3nb+H/k7KZ7Y/vnIn0Mb/J2
	fKtJrP6VPIkFOjUrCvjqRHCRdkCvn+1D+Who4rW3fFHqytNTYK3g5tcPeMFaZZQeSuT3OPkEinv
	eG5P3t87/SoUI0FuukqSNb0f7AqDr3BVw3X2Erqft9LDkW8GcywIk0QQaqw3Aiq9llk/kWGIhHW
	q7mMQGmf8kGw+nJKQb2w1BmnyAWdZqb+OCFTc+b629US/OOQSMQ5whqRiIpWFTroWcSroF6Y4DP
	uRkAPDElrwck4LEB4ePjJOQbWQGiDV0t+MTWWuM65/msQgsXX8jiLOeYpidhXmRp4rsUO+IZd7/
	Yv/5cjF+8LnOdETh5+hjcaC2JclrfrYHlHOFm7MHztfITmdSiVNN9njeATNSxdUz5w5XhNIsegL
	K5ckI5X9tgwVTslgbbf9oeICce64PiyTjDLNP8XOtLlpO88q5ikL25AbZls4mks6txrpFLg81Fx
	CJOt3xqBIgX5Y+j0tuqvn4p1K4y+62ZypT27HkYekAYLqUe31VGU+K3vJSZn5Iia8Q1vdmpFhO4
	fGaSyZznabGMgJ/Lyat6U0tMRrEv
X-Received: by 2002:a05:600c:8901:b0:4bc:25bd:de36 with SMTP id 5b1f17b1804b1-4bc25bddff7mr8802565e9.23.1796922824007;
        Thu, 10 Dec 2026 09:13:44 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e28834fda2sm3345728f8f.38.2026.12.10.09.13.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:13:43 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Thu, 10 Dec 2026 18:17:47 +0100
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
Subject: Re: [PATCH v4 27/28] ARM: dts: broadcom: Set the DMA flags of the
 HDMI audio channel on BCM283x
Message-ID: <axreuxCV17YU4GcL@apocalypse>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-28-andrea.porta@suse.com>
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
In-Reply-To: <20261127122236.4976-28-andrea.porta@suse.com>

Hi,

On 13:22 Fri 27 Nov     , Andrea della Porta wrote:
> The upper bits of the DMA specifier of the BCM2835 DMA controller carry
> per-channel flags, which nothing uses in the upstream device trees so
> far.
> 
> Request wide (128-bit) source reads and skip waiting for the AXI write
> responses on the HDMI audio channel of BCM283x, as done for years by the
> downstream Raspberry Pi device trees. This reduces the bus traffic
> needed to feed the MAI FIFO.
> 
> BCM2711 is left alone: the downstream device trees route its HDMI audio
> through the 40-bit channels, so there is no established set of flags for
> its legacy channels.
> 
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> ---
>  arch/arm/boot/dts/broadcom/bcm2835-common.dtsi | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/arm/boot/dts/broadcom/bcm2835-common.dtsi b/arch/arm/boot/dts/broadcom/bcm2835-common.dtsi
> index 39eea8ce1058..77c7c13014d2 100644
> --- a/arch/arm/boot/dts/broadcom/bcm2835-common.dtsi
> +++ b/arch/arm/boot/dts/broadcom/bcm2835-common.dtsi
> @@ -4,6 +4,8 @@
>   * bcm2835, bcm2836 and bcm2837 implementations.
>   */
>  
> +#include <dt-bindings/dma/brcm,bcm2835-dma.h>
> +
>  / {
>  	interrupt-parent = <&intc>;
>  
> @@ -130,7 +132,8 @@ hdmi: hdmi@7e902000 {
>  			clocks = <&clocks BCM2835_PLLH_PIX>,
>  				 <&clocks BCM2835_CLOCK_HSM>;
>  			clock-names = "pixel", "hdmi";
> -			dmas = <&dma 17>;
> +			dmas = <&dma (17 | BCM2835_DMA_FLAG_NO_WAIT_RESP |
> +				      BCM2835_DMA_FLAG_WIDE_SOURCE)>;

Please wait to accept this patch, ongoing discussion here:
https://lore.kernel.org/linux-arm-kernel/axqVdCya06yQCp6s@apocalypse/

Thanks,
Andrea

>  			dma-names = "audio-rx";
>  			status = "disabled";
>  		};
> -- 
> 2.51.0
> 
