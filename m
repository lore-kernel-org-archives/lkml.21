Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797200788;
	b=MxQO2459ycmFymkpbvZXeOC8R6po1UyZwn8WInpPowQg8OLpS2CPHN/mIv60A6HsXIl9
	 PPF/bW375R318MkvfcB+DwCMWb419myyc9NubTecTCN+4gPpBRxoHR5Q7Rl+XfoEO24/3
	 oLz8SW5H9VT85gDB7sUBpxse8yRJ4tRvvz3KXwamcIa1fG0WBONgR18ZP9Z/c1ARC3QPh
	 AiqwY2RmXdN7UrXfmwjdrUj28MWAopSoiC2jkjjfFPuNpy9CV1rjBPtgDmBkCkKZh8Xrw
	 CJeF1Dp4J6y1C1GtIOhfoxDTcSpqRv06OCNrx7kz0AfVVf15gAL3ClRSS98Y7IOatkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797200788;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=bD8c5ujY+Gf10/Ah/xYBLLZVzinRWHqOL+CrFwx2uBQ=;
	b=Vkl1i1Rs8KtYZZ9eCjrAvecquXvVCX6gvjvdTzQ5StCZql7wKXHjGpjT65dX7wZgQ6a2
	 xv2gugpeIzzTsVhT3RAAvGjFczsXcz/V8sxKWUKfXHYzRFvZadJkALOM+KifsrRo5CaTe
	 gkxNDop4fAFgqP9aCm8Lz7lCrW1YrV+lFxce8NznuA70TzU3U1mZKaCU/mJ9qYXPLoYUJ
	 47fwAcoVDRdA8q10PKgG4Jod1RxPAtYesNdJFPQe6dg2xjHcnc4h7O1CEYYerW7Qd3G9W
	 vXwU/gM6pspPiP4QEH05wAk4o3121GQqn0WJBBz/mLCS+bl87+Kjxd8zVIIJy1aH/Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dNhKG1pw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1AB8606A31D;
	Sun, 13 Dec 2026 22:26:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dNhKG1pw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B93A1F00936;
	Sun, 13 Dec 2026 22:26:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797200788;
	bh=bD8c5ujY+Gf10/Ah/xYBLLZVzinRWHqOL+CrFwx2uBQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dNhKG1pwF4WQ8bCieBZxFbmpWhqgBRePND9ADdSSj+hd70FOcvA6C0RhYtn5yJKX6
	 wpTa/z37fC+1YWIdJDJ+HTt+MrJEeLCtYfqQ3OJAppaUaBoZeuGq6XQq5829IWaYJh
	 m6aEBTHW9GPTZMi4wZg6p1FF16yxX3XHSfkRGUQE2fpbTAWZftd9IrizWpuWYa5+lL
	 Ou3/wADxzsVH8pPHeeA6aJNbylO+jm8rrzisINBueuL2Rmbv8RdydA4qmbNoz3UHJv
	 OM6HkF0lvBePe7QKx9VFEsfQH8E4FSHjTGxPyOeMlTo4EpjQGXFCLeBM3+Ur+H1UWI
	 m+/XA4in2h4rg==
Subject:
 Re: [PATCH net-next v2 1/4] dt-bindings: net: dsa: brcm,b53: Add reset-gpios
From: netdev-bot+sashiko@kernel.org
To: wafgo01@gmail.com
Cc: netdev@vger.kernel.org, florian.fainelli@broadcom.com,
 jonas.gorski@gmail.com, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 linux@armlinux.org.uk, rafal@milecki.pl,
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 22:26:26 +0000
Message-ID: <179720078693.3136.7516706132346859876@kernel.org>
In-Reply-To: <20261209213540.409737-2-wafgo01@gmail.com>
References: <20261209213540.409737-2-wafgo01@gmail.com>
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

- [Low] Claimed problem: the commit "dt-bindings: net: dsa: brcm,b53: Add
  reset-gpios" adds `reset-gpios` to…

--

dt-bindings: net: dsa: brcm,b53: Add reset-gpios

This commit adds an optional reset-gpios property to the brcm,b53 DSA
switch binding. The motivating case is the BCM53134 on the ASUS RT-AX56U,
where the switch reset is wired to a SoC GPIO.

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
At this commit, does any b53 driver code read reset-gpios?

b53_switch_get_reset_gpio() in drivers/net/dsa/b53/b53_priv.h only does
the BCM47xx NVRAM/board lookup. The non-BCM47XX stub returns
ERR_PTR(-ENODEV). So a DT that sets reset-gpios would pass schema
validation, and the property would then be ignored.

The next patch in the series, "net: dsa: b53: Get reset GPIO from device
tree", appears to fix this. It changes the non-BCM47XX helper to:

    return devm_gpiod_get_optional(dev->dev, "reset", GPIOD_OUT_LOW);

and b53_switch_init() now passes lookup errors, including -EPROBE_DEFER,
to dev_err_probe(). The mismatch only exists between these two patches
of the series, so it looks like normal binding-first ordering. I'm
mentioning it only for completeness.

>  required:
>    - compatible
>    - reg

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209213540.409737-1-wafgo01%40gmail.com
