Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342919;
	b=mdL/TavnYEW85V2dX6LX6EsmVE2MzeizWFlP4abWUapjS5AiCn8At3CVmxyJiRygDz5E
	 66ecYK3BFst18Jzuew/AtQLcuvOPCV//W4uNZDuKok+G8s07EQvXfaPmATGJZi8hP5p3C
	 OE8ZUexZUmJSagzXhVHt3DxFXRD7TRYkshkW7miZwbr/Sdp4q6UMJFXeM5232JlrLKDQ8
	 XD8OzgQ3NJPk+BQoplHScB9+QVCnjS+hCiBrviC0MHhhxmeaeQNZaJ7dq0oG54F/Zi7NE
	 4SouYAhdXMDg9jlBjH7jFFCQnDIFbXemYiStlv8T4ZzDcHNkDPb12fkbQ056eScBvew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342919;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CZ9KjKGW880P/+8s29fmlk0bn+4uhIQOGp5LvYapt+4=;
	b=gAy/XbwMzrCLr+tQkITtMtbakU5oNQUWj4pK6AKgFlUhCC2iOIb2OknyOsz2AI66weYQ
	 S6EU9m2OJBinHfvNxcR0UdPQ0s74DoR1XyPIydaqrdQ+ulnDWx9swdhpD4ZbyIy7HzTEB
	 5R52AH2tYXWDbCP/32a9mGqXnBPWypdX0bfmNx3biV9MVQHbuoFCBQw+Y3h74AQ+jEvZP
	 xEFQVqq+E8/wsxJ0faHrkYW/ZfOdWAt+rdLJ8Z5XF8hHLiV833Kkpo893mxZx+3xsjnMa
	 jrdc8LylxXKoAj4diLt/LCuoUOH/oMoFOowofxgii8U3QQlilJaO6St+oL5DE1ZuVHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dj/5CWi0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3C69606A321;
	Tue, 15 Dec 2026 13:55:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dj/5CWi0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 851441F01564;
	Tue, 15 Dec 2026 13:55:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342918;
	bh=CZ9KjKGW880P/+8s29fmlk0bn+4uhIQOGp5LvYapt+4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dj/5CWi0O8jTGL3TD6zqE5CKK1l1kcCFZVq6pBTlcmS6HweXR/kbxVRHq+uplPppc
	 DLToAA/uXPMQo5jb6OL6I9fgkpwH1ekDiEk5wItFXbKMk1m4i8/vLfQY3mCJ8tcgFe
	 nRPk/wnOE1z9Nr63hy1CnaSLDaOKkADPFEJ0uts0MKVoF5jY78dW9Rn7XXlF2hsfyM
	 xgLEPn7JZWW91mjEhIZ3uSrv3C0nBNcILFUbyjLGk8VHPgoDmQJ2hYXeQuroKZ9Aav
	 dl87z4jQtAwmIS3vUcjBKyiQNFqffp+C03GcFw1OuoHslxZCDcyDRkO4C594/rmF5P
	 0GfH0yo2VNjWQ==
Subject: Re: [PATCH net-next v14 1/3] dt-bindings: net: Add Cortina CS7542
 network engine
From: netdev-bot+sashiko@kernel.org
To: filipp.dunsky@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, linusw@kernel.org, p.zabel@pengutronix.de,
 ulli.kroll@googlemail.com, linux@armlinux.org.uk, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, willemb@google.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 15 Dec 2026 13:55:17 +0000
Message-ID: <179734291706.3136.14285035369014399005@kernel.org>
In-Reply-To: <20261211-b4-cs7542-ethernet-v14-1-2952383cd640@gmail.com>
References: <20261211-b4-cs7542-ethernet-v14-1-2952383cd640@gmail.com>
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

- [Medium] The binding example in
  Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml…
- [Low] The binding makes the vendor phandle 'cortina,global-syscon'
  mandatory (properties line 87-89, required line 119), but the commit…
- [Low] Rejected (baseline false).
- [Low] In the '^ethernet-port@[0-2]$' subnode schema, 'reg' is
  constrained only by 'maxItems: 1' (lines 98-99).

--

dt-bindings: net: Add Cortina CS7542 network engine

This adds a YAML binding for the Cortina CS7542 network engine. It covers
the seven register windows, three per-GMAC receive interrupts, seven
resets, the reserved queue manager memory region, up to three
ethernet-port subnodes and a required cortina,global-syscon phandle.

Link: https://patch.msgid.link/20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com

> diff --git a/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml b/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml
> new file mode 100644
> index 0000000000000..6389f8bd5ca5c
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml
> @@ -0,0 +1,162 @@

[ ... ]

> +  cortina,global-syscon:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description: Global control syscon for network drive strength and status.

[Severity: Low]
The commit message says the binding describes "the register windows,
interrupts, resets, GMACs and reserved queue-manager memory". It doesn't
mention this vendor property, but the property is also in the top-level
required list. Could the commit message mention it and explain why it is
needed?

In the driver added later in this series, cs_ne_ni_init() in
drivers/net/ethernet/cortina/cs752x_ne.c uses the syscon like this:

    ret = regmap_update_bits(ne->global, GLOBAL_IO_DRIVE_STRENGTH,
                             GMAC_DS_MASK, GMAC_DS_MASK);

The driver also writes 0 to GLOBAL_NETWORK_ENGINE_INTENABLE_0 through the
same regmap. That is an interrupt-enable write, not a status read, so
"drive strength and status" doesn't seem to match how the property is used.

Pad drive strength is pin configuration, and bindings usually describe it
through pinctrl. Is there a reason pinctrl can't be used here? Once the
property is required, it and its tie to the global control register
layout become ABI.

> +
> +patternProperties:
> +  "^ethernet-port@[0-2]$":
> +    type: object
> +    $ref: ethernet-controller.yaml#
> +    unevaluatedProperties: false
> +
> +    properties:
> +      reg:
> +        maxItems: 1

[Severity: Low]
Should reg also be limited to the three GMAC indices, for example with
"maximum: 2"? As written, a node such as:

    ethernet-port@1 {
        reg = <7>;
        ...
    };

passes schema validation. The bad index only shows up as -EINVAL at probe
time, from the id >= CS_NE_PORTS checks in cs_ne_cache_addresses() and
cs_ne_probe_port() in the driver later in this series.

[ ... ]

> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/reset/cortina,cs7542-reset.h>

[ ... ]

> +        resets = <&global CS7542_RESET_NI>,
> +                 <&global CS7542_RESET_FE>,
> +                 <&global CS7542_RESET_TM>,
> +                 <&global CS7542_RESET_SCH>,
> +                 <&global CS7542_RESET_QM>,
> +                 <&global CS7542_RESET_DMA>,
> +                 <&global CS7542_RESET_NI_XRAM>;

[Severity: Medium]
Can this example build under make dt_binding_check?
include/dt-bindings/reset/cortina,cs7542-reset.h is not in the tree at
this commit or at the end of this series. The only Cortina reset header
there is cortina,gemini-reset.h, so cpp would fail on the missing include.

Even with the include removed, none of the CS7542_RESET_* macros used in
resets is defined anywhere, so dtc would reject the property.

The &global provider used by resets and cortina,global-syscon also has no
binding in the tree. Nothing documents its #reset-cells, the reset ID
values or its register layout.

The dependency on the "Cortina CS7542 global-controls series v7" is only
noted below the --- line, so git am drops it. Could this patch be applied
only after that series lands in the same tree, or could the dependency be
recorded in the commit message?

> +        reset-names = "ni", "fe", "tm", "sch", "qm", "dma", "xram";
> +        memory-region = <&qm_reserved>;
> +        #address-cells = <1>;
> +        #size-cells = <0>;
> +        cortina,global-syscon = <&global>;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211-b4-cs7542-ethernet-v14-0-2952383cd640%40gmail.com
