Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797175277;
	b=mNgyJ5vFzCY5FVkv/OhlBaFJb3SVFsseaeKEP7ndJSr5cDwo/Nplg1j/LQPHB3DlchMM
	 R3FsCjBgVlWietIILnTf3l02w2tbleUpNYI7hLSNYRGTqXbniEntE11NGT5xLst+uAvOY
	 8XpZMoANd0QK5VlRN89fbefIiiew2a4aLFczbftuYX+jlFr28VZ1oeXcfp9L6SYH4QBjk
	 PEkQwZCk2+Kop2Py82tD82a3sMDIxdR4/KZWJZsDO5h7ljX0JkIn9v/VCts4Xi/FDv3sJ
	 /7qbXbgAXgprX9sswBT4NYTIWcAyP9R1PQ4Zshw/ZpV1E7aTDBnBb8U0H9K7D1r1o4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175277;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=DfTt1+8pgrDtJKm3dy1qo0Oe/H0wC/exsOnWnvkZzwk=;
	b=WAGGWx0yyqGC+6ryC2R02agDRi7RbIC+z1lPFfs2gBLK0sUjIeASAeHZWd+LpZAqR2mm
	 Xqx3WdMcGxRRqouOJxWfm1GM6NztAD/TsOQQhuPNeQKEvFALyddVzZf3lehQ8S1BsTtDX
	 R3xIzuzQPZPGOSlco7ehGUaMniOmyRQwNNQE+QFkZVCz486XPxQFJ/iJHJDhvcjiTGWvm
	 dwcVKm81KW1d2xb7FWtYv0s9K9q/bVVsjdX24z741e58hqwfLaYL8MNOZFB9uVsS1mXdw
	 VSg4EKIa5DwFogud3FHwU6Vd0T17/jb7piNwxtKh/CtgWeVSXi7S+P3cW7v6lLW0oPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OlOC3CGK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B595A606A31D;
	Sun, 13 Dec 2026 15:21:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OlOC3CGK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55E121F01562;
	Sun, 13 Dec 2026 15:21:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797175277;
	bh=DfTt1+8pgrDtJKm3dy1qo0Oe/H0wC/exsOnWnvkZzwk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OlOC3CGKVeJngzJfPeSPseWUX29HV/v23OI96F6fUpXndtPMLN/xpZKLxD8+XzSr4
	 bBpLfEdh71Qv3FBugfqH6klCJtqC2LmQQu/9hBgY2XNJU/FKGeO73IlxYJScBoQbsv
	 CwQ4DC5NtNCSaMqq1Coe3Bto4tx8x4oCVoZc/2qUm0H/rjL/FwWs6olRVmOf/R9Ozy
	 TXbEbkkCz+ukmuXTHRMHpwN14H3YGpLA+RfK4jxETTaEgc2Qq2KVaBvQippr0cZqBQ
	 v8+TgLUcDCbEi0gIBaiIfeuEnJT+LSKAsxlo2oGVQKkZIIq1zzeTMzPOsmiBh/zlGX
	 vZLo3ZtLOgMSw==
Subject: Re: [PATCH net-next v15 1/3] dt-bindings: net: Add Cortina CS7542
 network engine
From: netdev-bot+sashiko@kernel.org
To: filipp.dunsky@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, linusw@kernel.org, p.zabel@pengutronix.de,
 ulli.kroll@googlemail.com, linux@armlinux.org.uk, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, willemb@google.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 15:21:15 +0000
Message-ID: <179717527587.3136.4918588885641847150@kernel.org>
In-Reply-To: <20261212-b4-cs7542-ethernet-v15-1-97afd80ff2b3@gmail.com>
References: <20261212-b4-cs7542-ethernet-v15-1-97afd80ff2b3@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The binding example in
  Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml…
- [Low] The binding requires the vendor phandle 'cortina,global-syscon',
  described as 'Global control syscon for network drive strength and…
- [Low] In the ethernet-port child schema, 'reg' has only 'maxItems: 1'
  (lines 98-99) and no value range.
- [Low] The DMA reset entry (line 64) is described as 'Shared DMA-LSO/SSP
  reset, exclusively owned by this consumer.' That is software ownership…
- [Low] The binding lists only three interrupts, eth0-eth2, all described
  as 'GMACn CPU receive queue interrupt' (lines 45-49).

--

dt-bindings: net: Add Cortina CS7542 network engine

This adds a new YAML binding for the Cortina CS7542 network engine. It
describes seven register windows, three per-GMAC receive interrupts,
seven resets, a reserved queue manager memory region, a global control
syscon phandle and up to three ethernet-port child nodes.

> diff --git a/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml b/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml
> new file mode 100644
> index 0000000000000..6389f8bd5ca5c
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml
> @@ -0,0 +1,162 @@

[ ... ]

> +  interrupts:
> +    items:
> +      - description: GMAC0 CPU receive queue interrupt
> +      - description: GMAC1 CPU receive queue interrupt
> +      - description: GMAC2 CPU receive queue interrupt

[Severity: Low]
Only the three GMAC receive queue interrupts are described here. The
top-level description also lists packet DMA, QM, TM, FE and the scheduler
as parts of the engine. Does this block route TX completion, DMA or error
interrupt lines to the GIC?

The driver added later in the series ("net: cortina: Add CS7542 CPU
network datapath") reaps TX completions from NAPI and an hrtimer. In
cs_ne_ni_init() in drivers/net/ethernet/cortina/cs752x_ne.c it also clears
an engine interrupt enable register through the syscon:

    ret = regmap_write(ne->global, GLOBAL_NETWORK_ENGINE_INTENABLE_0, 0);

If more lines exist, should they be described now? Adding them later means
appending entries to keep the interrupts order compatible. If the hardware
really has only these three lines, could the description say so?

[ ... ]

> +  resets:
> +    items:
> +      - description: Network interface reset.
> +      - description: Forwarding engine reset.
> +      - description: Traffic manager reset.
> +      - description: Scheduler reset.
> +      - description: Queue manager reset.
> +      - description: Shared DMA-LSO/SSP reset, exclusively owned by this consumer.

[Severity: Low]
This isn't a bug, but "exclusively owned by this consumer" reads like a
software ownership policy, not a hardware description. It matches the
driver's choice in cs_ne_probe():

    ret = devm_reset_control_bulk_get_exclusive(dev, CS_NE_NUM_RESETS, ne->resets);

The reg entry "Complete DMA-LSO and DMA-SSP registers" also gives the
whole window to this node. Would it be better to state the hardware fact
instead? For example, the binding could say that the SSP function is part
of the network engine and cannot be used on its own.

If an SSP function is ever described as a separate node, this wording and
the exclusive reset model would conflict with it.

> +      - description: Network interface XRAM reset.

[ ... ]

> +  cortina,global-syscon:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description: Global control syscon for network drive strength and status.

[Severity: Low]
This vendor phandle is listed in required, but the commit message doesn't
mention it. The message says only:

  "Describe the register windows, interrupts, resets, GMACs and reserved
  queue-manager memory."

Could the commit message describe this dependency and explain why it is
needed?

The driver later in the series uses the syscon to set GMAC pad drive
strength directly in cs_ne_ni_init():

    ret = regmap_update_bits(ne->global, GLOBAL_IO_DRIVE_STRENGTH,
                             GMAC_DS_MASK, GMAC_DS_MASK);

Pad drive strength is normally pin configuration, described with pinctrl-*
properties. Here the maximum strength is hard-coded, so board DTs cannot
tune it. Would pinctrl be a better fit for the drive strength part of this
syscon dependency?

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
The port reg has only an item count constraint, no value range. The node
name pattern checks only the text of the unit address. Something like this
would pass dt_binding_check and dtbs_check, even though only GMAC0-2
exist:

    ethernet-port@1 {
        reg = <7>;
        ...
    };

The driver rejects this at probe in cs_ne_cache_addresses():

    if (ret || id >= CS_NE_PORTS || (present & BIT(id)))
        return -EINVAL;

So there is no out-of-range access. Should reg still get "maximum: 2" or
"enum: [0, 1, 2]" so that schema validation catches this?

[ ... ]

> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/reset/cortina,cs7542-reset.h>

[Severity: Medium]
Does this header exist anywhere in the tree? The only cortina headers under
include/dt-bindings are reset/cortina,gemini-reset.h and
clock/cortina,gemini-clock.h. Nothing in this series adds
include/dt-bindings/reset/cortina,cs7542-reset.h.

dt_binding_check runs each example through cpp. The missing include is a
fatal error, so the tree-wide dt_binding_check run fails once this patch is
applied. Without the header, the CS7542_RESET_* macros in the example
resets property are also undefined.

No binding in the tree describes the global control/reset/syscon node that
&global and cortina,global-syscon point to either. So the reset index ABI
is not defined anywhere in the tree.

This commit message doesn't mention a dependency. Only the later driver
commit "net: cortina: Add CS7542 CPU network datapath" says it needs "the
CS7542 global reset provider from global-controls v7", which is an
external series. Could this patch state that dependency explicitly, or be
sent together with the global control binding and header?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212-b4-cs7542-ethernet-v15-0-97afd80ff2b3%40gmail.com
