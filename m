Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727400;
	b=xIQAjgL1sIxXtHXDsmwIV+p+nftdKrwwRgIqMAzrUVID+XtAAZEIt9oCV9RU6BzMr2HM
	 Vj3QKlLLKCsQgZQfnBL75gV4vvUkR2Bnmgje6jXh4mDWXoKvSIjanimwhFrvENpgN7w9G
	 EXTg6t4hXIMa/m7ttg80WylZQqtqSFBq+s1iJ+wH5MLD2m7HYwB6pM8wPklpeQrV0x7+0
	 4KpjHLIaRO/MudDn2WMwtBuyiaAzu0Lbp8ossE+yB8bzr78tJGDDeXF2NSOY220HKe93Y
	 NxaoPrhkwyOIwCex2ZSFnk1dx7xEDsMkSCp37Vd654C8tgnVj7HsdKgISjj817fuDIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727400;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=YqpqbU40hM4LKiw6ep+DjonCC9CECLFWiQxZE8BDou4=;
	b=CpGKAZNDAbK/+PfeyeXzlfUmjA02iWPXg9OQlko/7GE9z7fGzpxigCDYGFUsUDUqoPN2
	 DYAsT9hqYW9Th02netEsyGc11XT4Mqt+aMRu/WE3sPc3016p3OAUYJFRHaizmHT9HrLgB
	 4uh3Mi4SEflLCg94rQ8/OQrd7jDc+Ci4Z2peMEzYhN6zsK2McmYpr5qM9tYeECkgJtkDT
	 lPGQqbGWUNUHTUIYfgjEMQRN6ijLUOuqL8xNbTXG5vdvgjxFPfESMih07kNuGw4ITf1rM
	 7lB0MEcRK/inLhrB1u+cpnC5aGTg1Z/Z9A/sqMeYqYHb2JQzXjIkvWd3kTTjvhBt9PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G2ac9xBY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C91FC606A32F;
	Sun, 20 Dec 2026 00:43:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G2ac9xBY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B67371F000D9;
	Sun, 20 Dec 2026 00:43:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727400;
	bh=YqpqbU40hM4LKiw6ep+DjonCC9CECLFWiQxZE8BDou4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=G2ac9xBYddFKCJaqWSoe5IE9UzLZA9tEgGsRp7zJUm3QDA4YT+cV6bJ/Mr6vdOtmp
	 rmLxukKp6sq/46OBYmo9qqBvTYkwbLwUM+Fh2wcy/nWU7j8G2XIFS9cnhZKCT4jvjO
	 sPQ96Ba9gr38PA672z2weDsYXBw0H5/eWn21GwD5SbIG/YqVarmTNYq+P8lnWcdtKd
	 7/dgAZSxZt2P9dBzd+oPywi75KPJDqrnWVe5GqFtEEk1NIX4+Az5qrop+oc6zqyWX/
	 fFgTEwyxfCQFdGdi4Fvc0io9wR1n2rojcGKVJ7ZRYI8NCmigXIfEM4c2KisfiZi0C7
	 ATxLEbgTl2CBA==
Subject: Re: [PATCH net-next v31 1/4] dt-bindings: net: Document Motorcomm
 YT8824 PHY package
From: netdev-bot+sashiko@kernel.org
To: kyle.switch@motor-comm.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, Frank.Sae@motor-comm.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 ming.xu@motor-comm.com, xiaolin.xu@motor-comm.com,
 jianmin.wang@motor-comm.com
Date: Sun, 20 Dec 2026 00:43:19 +0000
Message-ID: <179772739931.3147.8245775445368841572@kernel.org>
In-Reply-To: <20261217084954.2475807-2-kyle.switch@motor-comm.com>
References: <20261217084954.2475807-2-kyle.switch@motor-comm.com>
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

- [Low] In Documentation/devicetree/bindings/net/motorcomm,yt8824.yaml,
  the `10g-qxgmii` branch of `allOf` does not check the address layout…

--

dt-bindings: net: Document Motorcomm YT8824 PHY package

This adds a YAML binding for the Motorcomm YT8824 four-PHY package,
built on ethernet-phy-package.yaml. It adds a new vendor property,
motorcomm,package-mode, and defines the package reg as the address of
the shared top extended register block. It also adds a maintainer and
the new file to the MOTORCOMM PHY DRIVER section in MAINTAINERS.

> diff --git a/Documentation/devicetree/bindings/net/motorcomm,yt8824.yaml b/Documentation/devicetree/bindings/net/motorcomm,yt8824.yaml
> new file mode 100644
> index 0000000000000..688cc945b1986
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/motorcomm,yt8824.yaml

[ ... ]

> +  motorcomm,package-mode:
> +    description: |
> +      PHY package can be configured in 2 modes:
> +      - internal: YT8824 is embedded in the switch, using
> +        an internal interface to the MAC. The member PHYs are
> +        fixed at MDIO addresses 4..7 and the shared top
> +        extended register block is at address 9.
> +      - 10g-qxgmii: YT8824 is a standalone external PHY,
> +        connected via 10G QXGMII. The member PHYs start at
> +        the base MDIO address and the shared top extended
> +        register block is at base + 4.
> +    $ref: /schemas/types.yaml#/definitions/string
> +    enum: [ internal, 10g-qxgmii ]

[ ... ]

> +  - if:
> +      properties:
> +        motorcomm,package-mode:
> +          const: 10g-qxgmii
> +    then:
> +      properties:
> +        reg:
> +          minimum: 4
> +          maximum: 31
> +      patternProperties:
> +        "^ethernet-phy@[0-9a-f]+$":
> +          properties:
> +            reg:
> +              maximum: 30

[Severity: Low]
Does this branch check the layout given in the motorcomm,package-mode
description above? The description says the member PHYs are at
base..base+3 and the top block is at base + 4. This block only applies
absolute bounds: package reg 4..31, and each child reg at most 30.

Nothing ties the children to the package reg, so these layouts all
seem to pass dt_binding_check:

  reg = <4> with ethernet-phy@4 (a member PHY on the top-block address)
  reg = <4> with member PHYs at 20..23
  reg = <5> with member PHYs at 0..3

The internal branch is fully pinned (package reg const 9, PHYs 4..7).
The 10g-qxgmii branch looks like it validates the layout, but it does
not.

Later in the series, the driver in "net: phy: Add driver for Motorcomm
Quad 2.5GbE phy" depends on this layout. Shared top-block accesses use
__phy_package_read()/__phy_package_write() at offset 0, so they go to
the package reg address. yt8824_utp_shared_group() in
drivers/net/phy/motorcomm.c computes:

	base_addr = phy_package_get_base_addr(phydev);
	if (priv->package_mode == PHY_INTERFACE_MODE_INTERNAL)
		base_addr = 4;
	else
		base_addr = base_addr - 4;

	if (addr < base_addr || addr >= base_addr + YT8824_UTP_SHARED_GROUPS * 2)
		return -EINVAL;

So a wrong package reg is only partly caught at runtime. For example,
reg = <5> with PHYs at 0..3 rejects PHY 0, puts PHYs 1..3 in the wrong
groups, and sends top-block accesses to MDIO address 5.

JSON schema cannot express a constraint relative to another property's
value. Would it be better to state this limitation in the binding? If
base really is "typically 0x0", another option is to pin or enumerate
the supported combinations, for example package reg const 4 with
member PHYs 0..3.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217084954.2475807-1-kyle.switch%40motor-comm.com
