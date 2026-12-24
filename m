Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148238;
	b=PLOsEctkskaUk47lBbpyk7+DkiTjqkkqcqLaaY1WkbGdVNt9ePFNSb8IwAFkEISNYvZu
	 eDncFLB4GinvgtGvrg0F7vq9mApXyDO3fCBqUFLBB67YjEt28ALoY5OGGwes93PwDUqWE
	 S3YoGwwCCziFwNwkO2BdwXCTSxnEPsSmoq2sEi7QST9vTkeKDCVvEZhDg57kl9Mho9/N+
	 8S5X0t5we+1/NBDCqcreVJRuR4MumQOyt6ikw3jfamja+qCsItBwc4J1DMuvNE0Jl4Jpi
	 t1M9wjE5asDWQU6sfkNkLljRpVydSXi6iLtQsWnoSsYIFkGjgyWNe3Jkgi38SIJQegw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148238;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=03JUoytEd4ZWp/+i3MlTeeDtxSWRvNmQIylH6QA1+A8=;
	b=uqJzW1Lt8iDx8ueCqO1x4opsiQ/w09Ujvu7SSQ2/OTBLzCsq1OXjFBC+bYDqJOh+tPVW
	 SEqi+2ZU2vAUKJZ2hW+KJ+dHSoyg879SOrkOkgh38N7TF6WukFg73J9cZQNVGTaSJyhhX
	 h0t7vyS8QmfmlrmMOtWk7iHpy/Vki9AZWsKDbDbTubTAhho+15f1/wztYwk3RVtFQP7Ba
	 sFwZYk5sgglFcW4ijmbmmDqT7Jpp/kA5ji4qXhmrGED/k8THEuwai0T+E2NT6zJeEV0oJ
	 /XQE3OuOx4DK8UttkoGIPruOctDFcUamoTF1vtSqe4xfvOhiD/nldRq9aEmJAFy/txA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WNsU8INY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E984606A31A;
	Thu, 24 Dec 2026 21:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WNsU8INY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 802781F000DD;
	Thu, 24 Dec 2026 21:37:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798148238;
	bh=03JUoytEd4ZWp/+i3MlTeeDtxSWRvNmQIylH6QA1+A8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WNsU8INY0r9QOG21e2lJZdXJAulPNnyAy6Dj3gR5Jrd4AGDkcfx2ZuepdSqfrPOkQ
	 srQMUjyP9eowyqzAsFqhM0F8hTckNRg8N6IC7CSEH8xoMpt95EPZuw9nmdVU9z4zC6
	 hijbmYHhgnTP1mOuYrHpzS0qldMSANf6luMMLVW3sG/M1xwPIJzRSkP1HkJtRTOfGf
	 Xz1bSAMHeHwQ45QrtCoXFmxBYflX21a7c2hJ5YjVg0t379QEt6145E3U7Ek0q1k5Y2
	 76AoZAQwpyWctnQ2pel5cr4xt80js4gBEv/6a73996VGlERelkLtB2+ALEiG9xScdb
	 07jqJwhmGtRBw==
Subject: Re: [PATCH net-next v3 1/2] dt-bindings: net: airoha: npu: add clock
 and OPP property
From: netdev-bot+sashiko@kernel.org
To: ansuelsmth@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, lorenzo@kernel.org, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Date: Thu, 24 Dec 2026 21:37:17 +0000
Message-ID: <179814823706.179043.5059959421086090985@kernel.org>
In-Reply-To: <20261222153711.369425-2-ansuelsmth@gmail.com>
References: <20261222153711.369425-2-ansuelsmth@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The binding (and the series) promise NPU frequency scaling
  between idle/nominal/turbo through `clocks = <&scuclk EN7523_CLK_NPU>`…
- [Low] In Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml,
  `dependentRequired: clocks: [operating-points-v2]` (line 80) makes it…
- [Low] Concern: the binding documents `clocks` and `operating-points-v2`
  for airoha,en7581-npu, but drivers/net/ethernet/airoha/airoha_npu.c…

--

dt-bindings: net: airoha: npu: add clock and OPP property

This commit adds optional clocks and operating-points-v2 properties to the
Airoha EN7581 NPU binding. It makes the two properties depend on each other
through dependentRequired. It also extends the example with a three-entry
OPP table (400/600/720 MHz) and the EN7523_CLK_NPU clock.

> diff --git a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
> index aefa19c5b4246..105ef76efacd3 100644
> --- a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
> +++ b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml

[ ... ]

> @@ -64,18 +67,43 @@ properties:
>        - description: Firmware name of RiscV core
>        - description: Firmware name of Data section
>  
> +  operating-points-v2:
> +    maxItems: 1
> +
>  required:
>    - compatible
>    - reg
>    - interrupts
>    - memory-region
>  
> +dependentRequired:
> +  clocks: [operating-points-v2]
> +  operating-points-v2: [clocks]

[Severity: Low]
Is the forward direction of this dependency (clocks: [operating-points-v2])
needed?

The NPU clock is an input to the block whether or not the OS scales it.
With this rule, a node that describes only the clock, for enabling and
gating without DVFS, fails dt_binding_check. The same applies to
airoha,an7583-npu, which uses this schema.

Later in the series, "net: airoha: npu: attach passive devfreq scaling"
handles exactly that case.

airoha_npu_probe():
    clk = devm_clk_get_optional_enabled(dev, NULL);

airoha_npu_devfreq_probe():
    ret = dev_pm_opp_of_add_table(dev);
    if (ret) {
        devres_free(ctx);
        if (ret == -ENODEV)
            return 0;

So the driver accepts a clock with no OPP table, but the schema rejects it.

The reverse direction (operating-points-v2: [clocks]) makes sense, since a
clock-scaled OPP table needs the clock. Would keeping only that direction be
enough? The commit message also doesn't mention the two-way requirement.

> +
>  additionalProperties: false
>  
>  examples:
>    - |
> +    #include <dt-bindings/clock/en7523-clk.h>
>      #include <dt-bindings/interrupt-controller/arm-gic.h>
>      #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    npu_opp_table: opp-table-npu {
> +      compatible = "operating-points-v2";
> +
> +      opp-400000000 {
> +        opp-hz = /bits/ 64 <400000000>;
> +      };
> +
> +      opp-600000000 {
> +        opp-hz = /bits/ 64 <600000000>;
> +      };
> +
> +      opp-720000000 {
> +        opp-hz = /bits/ 64 <720000000>;
> +      };
> +    };
> +
>      soc {
>        #address-cells = <2>;
>        #size-cells = <2>;
> @@ -83,6 +111,7 @@ examples:
>        npu@1e900000 {
>          compatible = "airoha,en7581-npu";
>          reg = <0 0x1e900000 0 0x313000>;
> +        clocks = <&scuclk EN7523_CLK_NPU>;

[Severity: Medium]
Can this clock actually switch between the OPPs in the example table?

In drivers/clk/clk-en7523.c, en7581_register_clocks() reads
REG_NPU_CLK_DIV_SEL once at probe. It then registers EN7523_CLK_NPU as a
fixed-rate clock:

drivers/clk/clk-en7523.c:en7581_register_clocks() {
    ...
		rate /= en7523_get_div(desc, val);

		hw = clk_hw_register_fixed_rate(dev, desc->name, NULL, 0, rate);
    ...
}

The clock has no rate ops and no CLK_SET_RATE_PARENT, so clk_round_rate()
always returns the rate set at boot.

The later patch "net: airoha: npu: attach passive devfreq scaling" adds
this to airoha_npu_devfreq_target():

    rounded_rate = clk_round_rate(ctx->clk, rate);
    if (rounded_rate < 0)
        return rounded_rate;
    if (rounded_rate != rate)
        return -EINVAL;

So every OPP except the rate the bootloader programmed fails. The passive
governor sets an initial target when it starts. If that target is a
different OPP, governor start fails and so does probe:

airoha_npu_probe()
  airoha_npu_devfreq_probe()
    devm_devfreq_add_device()
      passive governor DEVFREQ_GOV_START
        devfreq_update_target()
          airoha_npu_devfreq_target()
            -> -EINVAL

When that happens, the NPU is not available. If the initial OPP does match
the boot rate, each later CPU frequency change that maps to another NPU OPP
logs "failed to update the frequency" and the NPU frequency stays the same.

The binding requires clocks and operating-points-v2 together. Does
clk-en7523 first need rate-setting support for the NPU mux/divider? The
commit message doesn't mention that dependency.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222153711.369425-1-ansuelsmth%40gmail.com
