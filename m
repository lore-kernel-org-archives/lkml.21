Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447280;
	b=CDDHgH/5jeiDe/tE300rPIjy2JJ/jxKZqfvXlwiuqevtWp+su7sqalrDB43vm2cDIhRr
	 IY5mlh21YiWx5nRJ8eevG3kWQg4cYlKmKTUZoFxrYom/1FwBdIEaPP+yTZbd8h9VB2W8L
	 UyYKBlofWX5/dJDstXl7ExbHToVAJPt/rvTDSRkSJ1zpw/P+MRtMTpujyRFVVeoZnm+eS
	 Z9JkKwGiki80UAPW7Mz9TVBLw4FV0RIF1/zdKNgS5C4fAvflTL1rLtnS/ByyrcXnfSFp0
	 WmzdnTwD5YVYSH5h2barMKpYN6eMqS5WxsBkSXQZDg6B5Woz/cIkJEm4wt0j9/4SulA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447280;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ljXeRBsXW13iOt+7EYQL+eg+/hxoMwEzxTShKHNzF/k=;
	b=k29vgMXjb6IOLEGtngb7BRLkvg+FK25Hu8x1h+VC45QW2Ve8GTJ7ZWK4lYOWyiDRtg1C
	 3LPnka46ydbYZpDnRkYZsKaboAoBJkbDqg1UHm+DSSL8Rt1hsEa7POPZz7m6CSCbCbGWB
	 5orqcQfAUGLXFUPviyMMcibZdLn0V3L7rwixJ6u4yD0ZF8YLumpc6f90HJh8TgyWj/f/q
	 RJIoMYwAY4MqJaPE+YAsmdv3CMvn9dv98P+sApaacRxomBtxFAbbV8/mvy4y2wZeB7Qan
	 CjHFFniYCkaZhPC1nduZ5x2up9y02uv6yVDi7CsFMgnQfejX+b+CDjYjQ1H0Aory92g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ESoqHeVs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1550606A320;
	Wed, 16 Dec 2026 18:54:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ESoqHeVs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55F731F01562;
	Wed, 16 Dec 2026 18:54:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447280;
	bh=ljXeRBsXW13iOt+7EYQL+eg+/hxoMwEzxTShKHNzF/k=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ESoqHeVspR6LvOCrFPkBsuCe2vLh10e/Uc5fvB9tBji9ogy5hTBCuPrTK6beJxa9z
	 uZDurj3yeVfHUhDKbxyS+vlkrGTBlnzcHtWJMwGqtyWGuwBg6AvPcPEKCMpYsSFm/t
	 +XwIy1e0w6gcZolql/cF5z9FHJ+dTz3KnZOenWvrbu7bgBbFCYTu1+AaMU5gcF62yG
	 eOqfURBwgS6td36AilRb4Mc0qJg5vXI+b+Wrj6Qy2VGG4aEFC0sCHnwpue+ILrBKkY
	 bZmJkoeeALcsvC/l42uiQdEv0KHXnPzk6GRFnF+m++Cb654a/GAiD2F9COj/IJ/9I0
	 rgjGA7118tYaw==
Subject: Re: [PATCH net-next v16 1/3] dt-bindings: net: Add Cortina CS7542
 network engine
From: netdev-bot+sashiko@kernel.org
To: filipp.dunsky@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, linusw@kernel.org, p.zabel@pengutronix.de,
 ulli.kroll@googlemail.com, linux@armlinux.org.uk, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, willemb@google.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 16 Dec 2026 18:54:38 +0000
Message-ID: <179744727884.3136.18156986134418819983@kernel.org>
In-Reply-To: <20261213-b4-cs7542-ethernet-v16-1-0cf059deb94b@gmail.com>
References: <20261213-b4-cs7542-ethernet-v16-1-0cf059deb94b@gmail.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new binding
  `Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml`…
- [Low] The binding example includes `<dt-
  bindings/reset/cortina,cs7542-reset.h>` (line 163) and uses…
- [Low] The binding documents three GMAC Wake-on-LAN interrupts
  (`wol0`/`wol1`/`wol2`, interrupt-names lines 77-79), but a board…
- [Low] This one is speculative and should be put to the author as a
  question.

--

dt-bindings: net: Add Cortina CS7542 network engine

This patch adds a new YAML binding for the Cortina CS7542 network engine. It
describes seven register windows, up to fourteen interrupts, seven resets, a
reserved queue-manager memory region, a global syscon phandle and up to three
ethernet-port child nodes. A oneOf also accepts a reduced three-interrupt
layout, which the commit message describes as already in use on Almond+.

Link: https://patch.msgid.link/20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com

> diff --git a/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml b/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml
> new file mode 100644
> index 0000000000000..d7f78cfeb84cd
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml
> @@ -0,0 +1,212 @@

[ ... ]

> +  interrupt-names:
> +    minItems: 3
> +    items:
> +      - const: eth0

[ ... ]

> +      - const: wol0
> +      - const: wol1
> +      - const: wol2

[Severity: Low]
The binding documents three Wake-on-LAN interrupts. Can a board mark the
engine as wake-capable, though?

wakeup-source is not listed under properties, so additionalProperties: false
on the parent node rejects it. The ethernet-port nodes use
unevaluatedProperties: false with ethernet-controller.yaml, and that schema
does not define wakeup-source either.

Other net bindings with wake support list wakeup-source explicitly, for
example can/bosch,m_can.yaml, can/fsl,flexcan.yaml, dsa/microchip,ksz.yaml
and realtek,rtl82xx.yaml.

Should it be added here as an optional property?

[ ... ]

> +# Earlier descriptions list only the three GMAC receive interrupts.
> +oneOf:
> +  - properties:
> +      interrupts:
> +        maxItems: 3
> +      interrupt-names:
> +        maxItems: 3
> +  - properties:
> +      interrupts:
> +        minItems: 14
> +      interrupt-names:
> +        minItems: 14

[Severity: Medium]
Is there an existing Almond+ device tree that needs this three-interrupt
form? The commit message says:

  Also accept the existing three-interrupt layout used on Almond+.

There is no CS7542 or Almond+ .dts/.dtsi in the tree, either at this commit
or at the end of the series, so there is no in-tree DTB ABI to preserve. The
comment above the oneOf also refers to "earlier descriptions" that do not
exist upstream.

This branch works together with minItems: 3 on interrupts and
interrupt-names. A node can then leave out 11 of the 14 interrupts the
binding documents (xram3-8, global, dma, wol0-2) and still pass
dt_binding_check.

The three-interrupt branch matches what the driver later in the series
uses. cs_ne_probe_port() in drivers/net/ethernet/cortina/cs752x_ne.c only
requests the "eth%u" interrupts:

    port->irq = platform_get_irq_byname(to_platform_device(dev), irqname);

Shouldn't the binding describe the hardware, rather than the subset one
driver uses today?

Would an out-of-tree Almond+ DT actually match the rest of this schema? The
three-interrupt branch still requires seven reg-names, seven resets and
reset-names using IDs from a separate global-controls series, plus
memory-region and cortina,global-syscon.

After merge, this form has to stay valid indefinitely. Could the commit
message name the DT it refers to and explain why it must stay valid? If no
such DT exists, could the three-interrupt branch be dropped and the full set
of interrupts required?

> +
> +additionalProperties: false

[Severity: Low]
This is a question, not a known problem. The network engine is a DMA bus
master: the packet DMA and queue manager write to DDR, including the
memory-region. However, the binding has no clocks, power-domains,
dma-coherent or iommus properties, and additionalProperties: false rejects
all of them.

Does the CS7542 global-controls block, or anything else, gate the NI, FE,
QM, TM or DMA clocks? Does the engine sit behind a coherent port? If either
is true, the DT cannot describe it, and the driver depends on firmware
leaving the clocks enabled. Adding required clocks later would break the
ABI.

The driver later in the series (cs752x_ne.c) does not use any clock APIs.
There is also no CS7542 SoC DT or clock binding in the tree to check
against, so I could not confirm whether the hardware has these inputs.

> +
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/reset/cortina,cs7542-reset.h>

[Severity: Low]
Will this example build under dt_binding_check?
dt-bindings/reset/cortina,cs7542-reset.h is not in the tree at this commit
or at the end of the series. The only Cortina dt-bindings headers are
cortina,gemini-reset.h and cortina,gemini-clock.h.

The CS7542_RESET_NI, _FE, _TM, _SCH, _QM, _DMA and _NI_XRAM identifiers
used in the example's resets property are not defined anywhere either.

The dependency on the global-controls series v7 is only mentioned below the
--- separator, which git am drops. The two series would also normally go
through different trees.

Could both series go through one tree? Alternatively, could the example use
raw reset numbers, or could the dependency be stated clearly for the
applying maintainer?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213-b4-cs7542-ethernet-v16-0-0cf059deb94b%40gmail.com
