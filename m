Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908731;
	b=vlUzYerqeelIww4YFVrG5EHTCGG1NasOdKXO62yCSQPH7Q5ENlQsR6mbuN5GEJLyIyzS
	 MN45TbFNIiXDh9mMREgta17kVgnAI1TbDI0FeMVGL2MVv4X4Dkq+8njMXwAvv4Zx0GDew
	 Vox7qW9z4YJ7hLXDb6AT/Zg1AQf/RBigUaDvTROqYpFKuppJMqrw7cxpMQ20sN3p6wcas
	 C17PLfcnOTgqlqNH0s8WYndq32OQmlbQ3flnLjqc0TS0ncWLk987mt8GFS4LNNSKGDx7Q
	 ccgayCS8YKbFdgSQqDYPbA28Kow2Zp5nBOAfnNmDBql6g4P6fk5FNuvNV1d0X1Xia9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908731;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=lTAa3nI/3IXn1uZlH0jx/SKgItGyKvbkX8V20VXa0j8=;
	b=uWtpYSW4S6EOrBVEX3i9jQk26TvwXeKTvGovrEnzT3nqNuyTMKaiC/kOCK24HwOlHyeu
	 a+4VpBhtH7DYjxUj4YvuefEipDdXXvWNkmfOs7ZZzI65hCPI/demtx85VCttdp40WKK0I
	 PFXCgfRC62lYktxJFmiE5APfLTvNHci6TYaaR2ShySrJemr5qmHVPNa7XtHG+2f5//kA8
	 7i1xQFnqpv6s6IwYJLE+1qcfstpiPX8jOQKai8PS9aNwdsbqSsstzJYcyx4bosyf5TTbR
	 9kf9ale3KKgyjEO8VIw848OwNvUi4bRCVc1Up5UBqsvhvgYJ0gjGVXf0M5C1jJwxD+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gsZOVWEP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DBE4606A325;
	Thu, 10 Dec 2026 13:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gsZOVWEP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 637EA1F00A06;
	Thu, 10 Dec 2026 13:18:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908731;
	bh=lTAa3nI/3IXn1uZlH0jx/SKgItGyKvbkX8V20VXa0j8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gsZOVWEPdVXexwpCQd6iKOCfwqfx2xOW/bci9lnXew5AIYLQ6ppwestsE/3vTglAm
	 QiYElJ+n/Cqd46rA/+J77p7Oam9lCQ+UsnnhqIcUg8CPovfyyUjGw9hL/h5FLDk4QP
	 7o1dxb8SAaNOu2PNyVJtd3zljJecx0/ki+KWcwXzWPu/jUauBfSA2TnDuq4zxxVePN
	 jsnHGn11AN53seSwixqMU97SYWErRlnCVzCKmpKBNMvZaDCEorrxaleJxMpCgB8QGA
	 dnVMxq43d2U9YPDfl6JmZeBLMlDoZr3HcGNMetQP/P9Jy4RksLW61lCb5Lby2PEGVy
	 PVQjR8e0gjdbQ==
Subject:
 Re: [PATCH net-next 1/4] dt-bindings: net: dsa: brcm,b53: Add reset-gpios
From: netdev-bot+sashiko@kernel.org
To: wafgo01@gmail.com
Cc: netdev@vger.kernel.org, florian.fainelli@broadcom.com,
 jonas.gorski@gmail.com, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 linux@armlinux.org.uk, rafal@milecki.pl,
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 13:18:49 +0000
Message-ID: <179690872989.3148.9049230880662672274@kernel.org>
In-Reply-To: <20261207221352.64396-2-wafgo01@gmail.com>
References: <20261207221352.64396-2-wafgo01@gmail.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] This patch adds `reset-gpios` at the top level of
  Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml (lines 75-77)…

--

dt-bindings: net: dsa: brcm,b53: Add reset-gpios

This commit adds an optional reset-gpios property to the Broadcom B53 DSA
switch binding. Some boards, such as the ASUS RT-AX56U with a BCM53134,
connect the switch reset line to a SoC GPIO.

> diff --git a/Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml b/Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml
> index fbab3a1a8d3e1..4526c7e5bdca7 100644
> --- a/Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml
> +++ b/Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml
> @@ -72,6 +72,10 @@ properties:
>        which contains phy control registers
>      $ref: /schemas/types.yaml#/definitions/phandle
>
> +  reset-gpios:
> +    description: GPIO to reset the switch
> +    maxItems: 1
> +

[Severity: Low]
Should reset-gpios be limited to the discrete switch chips?

The property is added at the top level, so every compatible accepts it.
That includes the SoC-integrated SRAB/MMAP blocks:

  brcm,cygnus-srab
  brcm,bcm5301x-srab
  brcm,omega-srab
  brcm,nsp-srab
  brcm,bcm63xx-switch

These blocks sit inside the SoC and have no board-level reset pin. The
commit message only describes a discrete switch wired to a SoC GPIO.

The allOf section already separates the discrete parts (the
spi-peripheral-props block) from the integrated ones (the nsp-srab
block). Other DSA bindings use reset-gpios: false for their integrated
variants, for example mediatek,mt7530.yaml for mediatek,mcm, and
lantiq,gswip.yaml.

Without a similar if/then block here, a DT that puts reset-gpios on a
brcm,*-srab or brcm,bcm63xx-switch node will pass dt_binding_check. With
the driver changes later in the series,
b53_switch_get_reset_gpio()->devm_gpiod_get_optional() would then request
and toggle that GPIO for any bus type.

Could reset-gpios: false be added for the integrated compatibles?

>  required:
>    - compatible
>    - reg

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207221352.64396-1-wafgo01%40gmail.com
