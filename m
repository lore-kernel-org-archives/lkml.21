Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153560;
	b=RdLxofl+krwIZxe2IRhJpluW/RUXpyXH61G5bR+wHFzSflSVVGiquYsT0FhgDd2hQcAz
	 IZUTKLUMijZoV/vGwZ6Ozcn9BgGwjToVJVyo3DB7otVIAhzQbMR9hNlSzNTSAf6LwnCwa
	 bqh6RrhsYn2nXxYqgo38apUmmfOz5z4lsENbgP+pIJadPuX1DfYbBCGnjdiSjgauS2m4t
	 0zAqns6L38fYkP8hxU+4p57GALJyZJGSEcbpM89tEDagjClpazxRKIQ/qyAlQjoS6nrxf
	 WVjdhDN3hBxi9gHv0ygg5rHfghIqiv/wfviqy8cjro9mypQwddNNJnosSTGAHpOZnNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153560;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7YFeg2+10fvd7F9C0hbo2gH0cg3tbBc0Fuu2xp6+nJk=;
	b=4hAZRmLqhKEHkLqKi9W4oefDQVDEWjWuacDyoRnh8jdlSNKUD5a0LOSi4T36GKfHMNUG
	 1FX2bio3wIXjnYA01Xk49/GOw/LgliVLGyXanN6A+1Zypeiu4Qon7TUKz8rx3I9+hA8TH
	 fR7bGyXpSL5SZrMjNxUPLjD0BsE8atNQS8AGzZV+4eGfxS5xTDq438MT6IDJ0G87nx3uF
	 7fhwDxE1CN1VOHcfGQ0WiOoPI2kN2QcQwz8cDvK2/9fn4x8d5D0pwiCq2WLtvGnpQoc67
	 YAufZUisf0u8B4CLh4OW5F9RPxshwoC9diyCrTXBeNpjFKX/hY+ipNDbAmExK6GtK+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cRGQR2yf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B46C6606A31D;
	Sun, 13 Dec 2026 09:19:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cRGQR2yf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E5F71F00936;
	Sun, 13 Dec 2026 09:19:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797153560;
	bh=7YFeg2+10fvd7F9C0hbo2gH0cg3tbBc0Fuu2xp6+nJk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=cRGQR2yfRUOvvzwJSFZHBletre1xLJ2Kf1KZgrKTMOgb2Ix+0t3nh3GD5VmOGu6eY
	 LvDkC2fSgLFOopJPb1n63f+GzyXO003G4IDL3dNvDY0W/Mw+ztZtU2sd1ytsw38C9e
	 vlTu3/4MZY8gol9oLtiSqf8K/CfMa1/UJlvxIv245q72646Ixl3R/HDRgxG4TomWAd
	 yscdu7Syod3n9ABDgNIxg2kFNpWPXaIbKxvlLfyLq+BMxYL7hr5KJxzH3S2VTj23+4
	 4PzP9zuGHnds6wCLwYxP0y6p75HEv4i3R0nm14A+YyYdWJYkjIOZfohFGqd08pIPan
	 vLFQphZTSRtBg==
Subject:
 Re: [PATCH net-next v3 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
From: netdev-bot+sashiko@kernel.org
To: wafgo01@gmail.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 florian.fainelli@broadcom.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, hjf3108@gmail.com, william.zhang@broadcom.com,
 anand.gore@broadcom.com, kursad.oney@broadcom.com, rafal@milecki.pl,
 linux@armlinux.org.uk, bcm-kernel-feedback-list@broadcom.com,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 09:19:18 +0000
Message-ID: <179715355895.3136.10388669317711800325@kernel.org>
In-Reply-To: <20261209080642.24787-2-wafgo01@gmail.com>
References: <20261209080642.24787-2-wafgo01@gmail.com>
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
- [Low] This finding is speculative.

--

dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT

This adds a new YAML binding for the SYSTEMPORT Ethernet controller in the
BCM47622 SoC, which the commit says is also used in BCM6755. The commit
says the block uses the same UniMAC as brcm,systemport. The DMA engine is
different, so the two are not compatible.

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
Should BCM6755 get its own SoC-specific compatible here?

The description says BCM6755 "uses the same compatible", and compatible is
a single const. Schema validation would then reject a BCM6755 node written
like this:

    compatible = "brcm,bcm6755-systemport", "brcm,bcm47622-systemport";

Documentation/devicetree/bindings/writing-bindings.rst says:

    DO use a SoC-specific compatible for all SoC devices, followed by a
    fallback if appropriate.

It also says to add new compatibles when there are new features or bugs.
If BCM6755 needs a quirk later, its DTs would look the same as BCM47622
DTs. Fixing that would mean changing the DT ABI.

Other BCM47622 blocks already use the per-SoC plus fallback form. For
example, the hsspi node in arch/arm/boot/dts/broadcom/bcm47622.dtsi:

    compatible = "brcm,bcm47622-hsspi", "brcm,bcmbca-hsspi-v1.0";

There are two possible fixes. One is a oneOf with a plain
brcm,bcm47622-systemport entry, plus an items list of
brcm,bcm6755-systemport followed by brcm,bcm47622-systemport. The other
is to drop the BCM6755 statement until BCM6755 support is submitted.
The later driver patch in this series ("net: ethernet: broadcom: Add
BCMBCA SYSTEMPORT driver") does not change the binding.

[ ... ]

> +      - description: Wake-on-LAN (magic packet) interrupt

[ ... ]

> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - interrupt-names
> +  - phy-mode
> +
> +unevaluatedProperties: false

[Severity: Low]
This one is speculative. Does this block have a clock, reset or power
domain that the binding should describe?

The binding defines no clocks, clock-names, resets or power-domains, and
it sets unevaluatedProperties to false. Any DT that describes those
resources for this node will fail dt_binding_check.

The commit message says this block uses the same UniMAC as
brcm,systemport. brcm,systemport.yaml documents a main clock (sw_sysport)
and a separate Wake-on-LAN clock (sw_sysportwol). This binding requires a
dedicated wol interrupt, but gives no way to describe a clock or power
resource that keeps the WoL logic running during suspend.

Some evidence suggests the hardware has none of these controls:

  - arch/arm/boot/dts/broadcom/bcm47622.dtsi only describes fixed clocks.
  - include/dt-bindings/soc/bcm-pmb.h has no PMB ID for Ethernet.
  - brcm,bcm4908-enet.yaml also has no clocks, resets or power-domains.
  - bcmbca_sysport.c in this series does not use clocks or resets.

Can you confirm that the clock, reset and power for this block are always
on or managed by firmware, including during WoL suspend? If they are not,
writing-bindings.rst asks for the binding to be complete even when the
driver does not use a resource. Optional properties could still be added
later without breaking existing DTs.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209080642.24787-1-wafgo01%40gmail.com
