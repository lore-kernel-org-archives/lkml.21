Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820009;
	b=kwAuLNBGsVa2SduP36atkvKhqwFSAJoxRKY50XIgHtSxexwRnrGWV7BKX4EyhSZZZf/3
	 d1HnNMMzoDmp37codoDuN6Rlqe0IKnEH7srfyBk7jpjHfQIPntn7EI/kGy4VFsACLDA+C
	 Z1dLLpIc7MxIwfJsVmpgH7IvBST+sf4+qvNfAItjT1igHKbThLNwnuumheIG5frCT4IRq
	 NsLMwgE8XHANbLfRKZT7S2S1UNuwC/YdcqQWhQOxMD0L5J7wdbVG7CCIAM0WrSdSdX1xh
	 v6f+w386B8eoR19IRSzILlm/FMKXtsYgFxzpWt0tCErj7wLA6dk32V5SmFnXc00CwsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820009;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=RqzApqepI8BaR1Qf67M/TRoQfzq5tr6aHQmcevy7oPU=;
	b=wovNFYGqJjyR5JuKJUf4JcNpfdHyzOyWWg4lE+fAS1AbXJKjrpD7jWw7QpZTkkWk0uIW
	 CsxVqOPiS97+w83OW2giul8/uID08V23o88EKRm83K2H1aUiZ5gp+skCaNz9GcFyx91o+
	 opBkKVnekpAUvYbcbn9Gn2rBs1WOW9BRe0hSkcrJx/xifIWg0pr/eYG/G8NMtLrE6kD8+
	 JM20eCFzvHdjZ/SVPvmhimvzYJ2FJQicdfZ/R3DRvTVIJQG0qD+lPymSkhJeAwUAeh7FK
	 xCKVd4M1n5R5+VdIcCMIoZjRojONOPm9YwOEKfY4OTkVoboGVdCTRvymfSkOBLQEQAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nfYIjBYB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6D3B606A31D;
	Wed,  9 Dec 2026 12:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nfYIjBYB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CB871F0092B;
	Wed,  9 Dec 2026 12:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796820009;
	bh=RqzApqepI8BaR1Qf67M/TRoQfzq5tr6aHQmcevy7oPU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nfYIjBYBBbwtuf43ZEy/ukJuTDf7AvbjgOHicFHlesFkQEiAdDF90NNKPIEdfWuBo
	 0ECiMaDipYZOeTpzfub/UHqPKLuJ0BE04ZWnlW13f7mWbJPHhvvRzoZTnC86ndDve7
	 KhtlZTC21tToMDDpvJMElS9dAKmjTKeW/0/cVOr79aKuuumtJ6Xw+iTKDDUQlCHbBQ
	 UcDbY4Om02acRg+BeQfnyKu+FjHXMAhSkdd9Hu4f1zgzcq56qD3mfLvxMEferTFtBd
	 Wtox17an9wJnbHhKRYisfAO46SmBrpXkOz1hCcVtbnFnpdjs4+uZtlwWPox/lHFHFv
	 ipl6oKGlnx9ww==
Subject: Re: [PATCH net-next v6 1/3] dt-bindings: net: Add Cortina CS7542 MDIO
 controller
From: netdev-bot+sashiko@kernel.org
To: filipp.dunsky@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 andrew+netdev@lunn.ch, willemb@google.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 12:40:07 +0000
Message-ID: <179682000795.3148.5114052390939589702@kernel.org>
In-Reply-To: <20261205-b4-cs7542-mdio-v6-1-228e312ff14b@gmail.com>
References: <20261205-b4-cs7542-mdio-v6-1-228e312ff14b@gmail.com>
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

- [Medium] Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml
  forbids `clock-frequency` (line 30: `clock-frequency: false`) because…
- [Low] Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml
  also forbids the common MDIO property `suppress-preamble` (line 32:…
- [Low] The commit adds a brand-new binding file but carries `Reported-
  by: Sashiko <sashiko-bot@kernel.org>` followed by a `Link:` to a bot…

--

dt-bindings: net: Add Cortina CS7542 MDIO controller

This adds a YAML binding for the Cortina CS7542 Clause 22 MDIO controller.
The binding builds on mdio.yaml and requires reg, clocks and the address
and size cells. It forbids the common clock-frequency and
suppress-preamble properties.

Link: https://lore.kernel.org/all/179644615714.3146.7992850630581806957@kernel.org/

> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Link: https://lore.kernel.org/all/179644615714.3146.7992850630581806957@kernel.org/

[Severity: Low]
This isn't a bug, but is Reported-by the right tag here? The patch adds a
new binding file and does not fix a bug in merged code.

Documentation/process/submitting-patches.rst says:

  The tag is intended for bugs

Would credit for review feedback on an earlier version fit better in the
changelog below the --- line? The driver patch in this series uses the
same trailers.

> diff --git a/Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml b/Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml
> new file mode 100644
> index 0000000000000..a20d10a5c2c7d
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml
> @@ -0,0 +1,55 @@

[ ... ]

> +description:
> +  Clause 22 MDIO controller with a programmable 16-bit MDC prescaler.
> +  Firmware configures the prescaler before the operating system starts.
> +
> +allOf:
> +  - $ref: mdio.yaml#
> +

[ ... ]

> +  clocks:
> +    maxItems: 1
> +    description: APB input clock
> +
> +  clock-frequency: false

[Severity: Medium]
Should clock-frequency be forbidden because of what the driver does? The
commit message gives driver behaviour as the reason:

  "The driver preserves firmware-assigned MDC, so exclude the common
  clock-frequency property."

The description above says the controller has "a programmable 16-bit MDC
prescaler". The required APB clock is the prescaler's reference.

mdio.yaml defines clock-frequency as the "Desired MDIO bus clock frequency
in Hz", and this hardware looks able to produce that rate.

Documentation/devicetree/bindings/writing-bindings.rst says:

  DO attempt to make bindings complete even if a driver doesn't support
  some features.

It also says bindings should be based on what the hardware has, not on
what an OS and driver currently support.

Because the binding also sets unevaluatedProperties: false, a board DT
that gives its MDC rate will fail dt_binding_check.

In the driver patch later in this series, cs75xx_mdio_probe() only sets
MDIO_CFG_MANUAL. It leaves the prescaler in bits 31:16 as firmware set it:

  cfg = readl(priv->base + PER_MDIO_CFG);
  cfg |= MDIO_CFG_MANUAL;
  writel(cfg, priv->base + PER_MDIO_CFG);

Suppose the bootloader never programs the MDIO block, or leaves a divisor
that doesn't suit the attached PHYs. Is there any way left to fix the MDC
rate from the DT?

The description line "Firmware configures the prescaler before the
operating system starts" also seems to describe software policy rather
than hardware.

Could clock-frequency be an optional property instead? The driver could
keep the firmware value when the property is absent.

> +
> +  suppress-preamble: false

[Severity: Low]
The commit message only mentions excluding clock-frequency, but this also
forbids suppress-preamble from mdio.yaml. Is that because the CS7542
hardware cannot suppress the 32 bit preamble, or because the driver
doesn't implement it?

If it is a driver limitation, wouldn't the same concern as for
clock-frequency apply? In either case, could the commit message say why
this property is excluded?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205-b4-cs7542-mdio-v6-0-228e312ff14b%40gmail.com
