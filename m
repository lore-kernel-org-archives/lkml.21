Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897328;
	b=i4GkdqPE5szldmjS86rncI3CQ31wS/GFkzqsCzpy4i4wbmjpUeY4xdJ16ryEUdjmkjoG
	 C+lh47W+tGPxfZQYMxJhmTPtA6307+lRqmrNzeGeVKeHkhGM5d674L+L+EYpzn6ARhn4A
	 AaiIBnGF3gKtpaZyzYpC2BKxBuf+XvTzMfRljjlijqhVdE3YMC8lf42PLdquLF581f6Bi
	 vxQLmjRo4vN0fCdtrJ2AtREPTSE3h439mc5rMKmIgm49/Y2fKNytnSyVTHq9NTmgPCJY3
	 7apGr8wkXuKwDjaGmoM5jUMLToBPwfvfqFXjQifgXxAgqjp/fS5CAsSI6BzOHVo85Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897328;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+WoYYZGEgLROoKKMxurbkvYMv3RzfEei0RzI/pk+LaQ=;
	b=BnyeZ8Wf0q7UwncjB4wxow44eafMeCw7KD5/HT6q7KWUFbEHTgi+iAjRiHkjFNV0iEN7
	 FlexpLY/Yn7nUxVt1G9VbfK0WfcGiGrGlCMBNWOmSiIr6wreoml4MqgG/7xgPLdOIEBEM
	 8U57lH5N0KS7AIGNY7Mqt9tyXLWjfE7e/RWE8tA1fstWF+N5g81R25hvnlzYkPEZi1R0+
	 ZMBG/7jkezcNuMMx5Colib5MblOmfb7rtD9d9tADl6ZO3im8wAn4hNlzhTWbc6L63QXWy
	 gq/PFKQfvfjD9izIL1hPJrpe6edlumdyEmqSH4v+1kJz8YNjHezxPif039/nnn9QLwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXl2bv+U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C308A606A6A6;
	Thu, 10 Dec 2026 10:08:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXl2bv+U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C1461F0092B;
	Thu, 10 Dec 2026 10:08:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796897328;
	bh=+WoYYZGEgLROoKKMxurbkvYMv3RzfEei0RzI/pk+LaQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hXl2bv+UO+bLjph4bQBM6Ob45gLAa+F9EbrfMEutigNsWsil05hBIOZGVEhPkENPY
	 NriBByki1jhNNAVyEVDrCJD1G8qSPhnNI085fe69SFEMJtvRRFDB9Bz6l3BNEE6D0H
	 gHl+r17PscW/Ge2qxFMCx/3Y+2+k+nLY3rK9zDA2lLoMr6ZFMWJ+9lDoOVC0xWqZ0B
	 YbqHGcklvuTEoPH2nMJjucwwl0BuvDMeK03PLXY3SMvAKbZQq6zwFhvUYnRn62nOXg
	 UGdPjNPhn3XuRHFpTp4PizmjCINQIUmMIR2LwVIY3IUByn14sOUDTBRRr0DeErW3nH
	 3+tZAW3t+ovPg==
Subject: Re: [PATCH net-next v11 1/3] dt-bindings: net: Add Cortina CS7542
 network engine
From: netdev-bot+sashiko@kernel.org
To: filipp.dunsky@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, linusw@kernel.org, p.zabel@pengutronix.de,
 ulli.kroll@googlemail.com, linux@armlinux.org.uk, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, willemb@google.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 10:08:47 +0000
Message-ID: <179689732708.3148.2299114981460369238@kernel.org>
In-Reply-To: <20261207-b4-cs7542-ethernet-v11-1-caef8eda49a3@gmail.com>
References: <20261207-b4-cs7542-ethernet-v11-1-caef8eda49a3@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The binding example in
  Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml…
- [Low] The binding mixes driver and board policy into the hardware ABI,
  and the commit message claims more than the schema enforces.

--

dt-bindings: net: Add Cortina CS7542 network engine

This commit adds a YAML binding for the Cortina CS7542 network engine. It
describes seven register windows, three GMAC receive interrupts, seven reset
lines from a global reset provider, a global syscon phandle, a reserved
queue-manager memory region, and up to three ethernet-port child nodes.

> diff --git a/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml b/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml
> new file mode 100644
> index 0000000000000..c5ba9b30e2154
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml
> @@ -0,0 +1,162 @@

[ ... ]

> +  memory-region:
> +    maxItems: 1
> +    description: |
> +      Reserved no-map DDR region used by the packet queue manager. Initial
> +      support uses the upper 64 MiB of the 512 MiB DDR layout at 0x1c000000.

[Severity: Low]
Should this text be in the binding? The sentence "Initial support uses the
upper 64 MiB of the 512 MiB DDR layout at 0x1c000000" describes what the
driver supports today and the DDR layout of one board. It does not describe
the hardware.

Documentation/devicetree/bindings/writing-bindings.rst says:

  - DON'T refer to Linux or "device driver" in bindings. Bindings should be
    based on what the hardware has, not what an OS and driver currently support.

The top-level description has similar notes about software usage:

  a separate SSP DMA consumer cannot operate concurrently. A NAND controller
  using PIO does not consume that DMA block.

Separately, the commit message says:

  Require exclusive ownership of the
  seven NI/FE/TM/SCH/QM/DMA/NI-XRAM reset controls from the global provider.

The schema only constrains the properties of this node. A DT where another
node also uses CS7542_RESET_DMA, or overlaps the "dma" reg window, still
passes dt_binding_check. The exclusivity is stated only in prose.

Could the commit message be reworded so it does not imply that the schema
enforces this?

[ ... ]

> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/reset/cortina,cs7542-reset.h>

[ ... ]

> +        cortina,global-syscon = <&global>;
> +        resets = <&global CS7542_RESET_NI>,
> +                 <&global CS7542_RESET_FE>,
> +                 <&global CS7542_RESET_TM>,
> +                 <&global CS7542_RESET_SCH>,
> +                 <&global CS7542_RESET_QM>,
> +                 <&global CS7542_RESET_DMA>,
> +                 <&global CS7542_RESET_NI_XRAM>;

[Severity: Medium]
Where does dt-bindings/reset/cortina,cs7542-reset.h come from? It is not in
the tree at this commit. The only Cortina header in include/dt-bindings/reset/
is cortina,gemini-reset.h. A tree-wide grep for CS7542_RESET or cs7542-reset
matches only this YAML file, and no later patch in the series adds the
header.

Without the header, cpp stops at the missing include when dt_binding_check
preprocesses the example, so make dt_binding_check fails for this schema.
Even if the include line were removed, the undefined CS7542_RESET_* tokens
would still reach dtc and fail to parse.

There is a related gap. The binding requires cortina,global-syscon and seven
resets, all pointing at a CS7542 global syscon/reset provider. No binding for
that provider exists in the series. That leaves its #reset-cells and the
meaning of the reset index values used here undefined.

The commit message says the resets come "from the global provider" but does
not name a prerequisite. The MAINTAINERS patch in the series says only "The
shared global reset provider is maintained separately".

The driver added later in the series, "net: cortina: Add CS7542 CPU network
datapath", uses reg, reset and interrupt names that match this binding. The
missing header and the missing provider binding are what remain.

Could the reset header and provider binding be added to this series, or the
dependency be named, so this binding can be applied and checked on its own?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-b4-cs7542-ethernet-v11-0-caef8eda49a3%40gmail.com
