Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797723476;
	b=GdBw3xkQ6FHKEjGWwgoH136TDFgF2GYCtwBLHYGW8PLkx1jsThLL3C6izxOoQ4Le70SL
	 ioOmDb0I+pNf5QumKjdk7ztHTu+pwcHVQCaj3wGgmfixEPvkn4kCcVvsYAv68vR8iq++p
	 4e2qrTgXJ/DJxFfJWzJHglpWlbFbXNB1gcvic24BwiGWOjdwpGC339Hc8t9Fya+z7e60M
	 QMyUQPD2wV6kBTEOCnTvCK1HMXKVZOcsBY3Y4Tg610or6ExB8iEBYHca+D+KlRjqVVfdl
	 ZUAWsvK6DxWZ8l+GdHIpywLuHFYrI5c746Mu6LI4t5zlVRXWOjxMchYcgrIe/OiAPjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797723476;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=tPDIGrGJgcs6mjeZlzyGg1wBaGHZYUNKcHi4xjgLJPM=;
	b=YqHs2bsczFi3QRa53VrwAu4tjXWFPZyf67HmyX138dWK4TBUTXzxA5g1qbGx9VBmZ8XW
	 sCkj68mKp3Aqt7IHWlXocHQYBB5ed5NUBnOM7xVG2YzgIxmOst8T/uoH/C4dpZkKCj8S9
	 8f/eQGBOm7pIhRBodJSytGUZsZoX48VpGDSKIVewcq3I/2vykQTVDhhwbvlRrySXjw3K5
	 IOKHYR0c5kz8PWBqf+DWEPL4vJy3QCPonb2jnvhre4SksAGxbG3XB5K7/y2CPRTGg+C2k
	 uPLeLL8TezJnTvlYJS4p7QjhjqpVcU7kgfUKVQOHHy+UWIWEqpF9zBA+dWkA40Na89A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NCASYIgW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22D43606A332;
	Sat, 19 Dec 2026 23:37:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NCASYIgW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D53031F000DA;
	Sat, 19 Dec 2026 23:37:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797723475;
	bh=tPDIGrGJgcs6mjeZlzyGg1wBaGHZYUNKcHi4xjgLJPM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NCASYIgWh6awIAv6RrFtAg0rF2ILAMUITsnWZnk0iox5u8ffNhU++DNSEdZg0ujZi
	 K6STaFJFIeua6FZeDXTCj5xNPr1UArsAgW1vU7heWHhRardOVmUL3jJNNrv6urvRBr
	 ZS7fzzHm5eNfLLhKV2NNJwUTi+ymxYZPr9Y6LNm1uKBs2HZPcKUz5xAFgKvIMKcGET
	 7QyYHO+zbHE5/Q7FIy0Fth44s/5GRahEsLPOAHM+WLbpwnWJy1ipw8jev/vKH8hAfI
	 jZ84LRG+l1hdK4GzzPkbJNwbTR4Uleifjrq34xGTME3hEbwRaPQxwccXeJI4gyhLMN
	 ppvElag/lw0Dg==
Subject:
 Re: [PATCH net-next v5 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
From: netdev-bot+sashiko@kernel.org
To: wafgo01@gmail.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 florian.fainelli@broadcom.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, hjf3108@gmail.com, rajashekar.hudumula@broadcom.com,
 william.zhang@broadcom.com, anand.gore@broadcom.com, kursad.oney@broadcom.com,
 rafal@milecki.pl, linux@armlinux.org.uk,
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Sat, 19 Dec 2026 23:37:54 +0000
Message-ID: <179772347445.3147.5448177477576820600@kernel.org>
In-Reply-To: <20261216214012.273316-2-wafgo01@gmail.com>
References: <20261216214012.273316-2-wafgo01@gmail.com>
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

- [Low] The new binding
  Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml…

--

dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT

This adds a new binding for the SYSTEMPORT Ethernet controller in the
BCM47622 SoC, which is also used in BCM6755. It shares the UniMAC with
brcm,systemport but has a different DMA engine, so it gets its own
compatible.

> diff --git a/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
> new file mode 100644
> index 0000000000000..e42f324454502
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml

[ ... ]

> +description:
> +  SYSTEMPORT Ethernet controller in the BCM47622 SoC. BCM6755 is a
> +  variant of BCM47622 with the same block and uses the same compatible.
> +  Not compatible with brcm,systemport, the DMA engine is different.
> +
> +allOf:
> +  - $ref: ethernet-controller.yaml#
> +
> +properties:
> +  compatible:
> +    const: brcm,bcm47622-systemport

[Severity: Low]
Should BCM6755 have its own SoC-specific compatible here, with
brcm,bcm47622-systemport as the fallback?

The description tells BCM6755 users to use the BCM47622 compatible. The
single const leaves no room for a pair like this:

    compatible = "brcm,bcm6755-systemport", "brcm,bcm47622-systemport";

Documentation/devicetree/bindings/writing-bindings.rst says:

    DO use a SoC-specific compatible for all SoC devices, followed by a
    fallback if appropriate.

Neither the commit message nor the binding says that BCM47622 and BCM6755
are the same die. That is the usual reason a shared compatible is accepted.

The binding also has no per-instance properties for queue counts,
interrupt-router wiring or WoL presence. That leaves the compatible as
the only way to tell the two integrations apart. The driver later in the
series matches only "brcm,bcm47622-systemport".

If the BCM6755 integration later turns out to differ, can the driver tell
the two SoCs apart without changing the DT ABI?

One option is to add "brcm,bcm6755-systemport" with the BCM47622 fallback.
Another is to state in the description that BCM6755 uses the same silicon.

> +
> +  reg:
> +    maxItems: 1

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216214012.273316-1-wafgo01%40gmail.com
