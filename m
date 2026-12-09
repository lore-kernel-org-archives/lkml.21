Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841860;
	b=t7lcfYgZNT30GWMdeN9MAvnUIEidhi7eU32+jggDqJ1WLkAj5bXELqNIzKuvvyjzL3vd
	 w8k+CHkdVhfekIbGQazteLHZI7DT7e3UikYHEM9b8gGVs1510U70cgCUn7wZEmpOeFFFr
	 dfWGNV0nQazopcHU405c5QvGe6wfxegxfIeKfJW2AoFtg4FMLRjj4Um34zOT/AWU7AqG4
	 +YhgADi6+IneBWzBw9MiacbB4qeJO3vw0WAcVFCZFDEVIDS5OsJlwcfiHyD0/wmAw8yoH
	 7rkLtf7wSf0yh1l3zqQEKUkU7oV7bXR8uvTHt9eixqXFU9KZVxH7CEl/filerdy/bHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841860;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=S7ogoaktPditnShY6f2s7BZWM3ibGnttrmSo0oQPmVA=;
	b=d8CXtV9pY+aO/FCYOF1/NpfV6xCQEA1EnP5avuU3O48q/drnnPQ2mYQ2Mgh1xB6idYxo
	 EwMblTIf0E0wf9TLxFn91i+oNuY89LEuVXnZ8gD5c52Ix9BZLefR9XrFQGb8FcOWRAHbd
	 z9OoohwMEb4AjhIoiLvsNIGGpupDdJp4+2ZspWwVoAjqnX7tGFIy6odjq78ROWUKMK9xa
	 Wf794V2AGh5ruH9ErURhpkn3yc3akTxVofOyVY5wMT6WXF7s5zVGHB2FixjLbHsDuWqrc
	 VcflkLXfQ9dT90jSPvufxgpdbdn7DYhw8OaYUq9qveaF2Uwdxpv+Pz2XZa0vMo+z4kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbxGYKTw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C7F8606A686;
	Wed,  9 Dec 2026 18:44:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbxGYKTw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F075A1F00A14;
	Wed,  9 Dec 2026 18:44:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796841860;
	bh=S7ogoaktPditnShY6f2s7BZWM3ibGnttrmSo0oQPmVA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LbxGYKTwJgBAN58bjFI8z2hu2v5LQf81ybJv0T1+HdZyRzayVIqBz8o/rn5QtgWeF
	 ACrJkRIy3YD+3LIk3tYQ5bMTiUEGtc7DOM/Qs1VgEp6zxIDXmqoQK1HyWPmBUqOnSk
	 4NiTGC0nHv3JnWLwQ0GVatm/hymVCODwUCUjhIwdqj7ysgS79IAlFjVSEnCpajZqiD
	 tXXIvy4tco3MuDLUKixfkX66nmmXy4fkVuUvSvwSbjpGpZRKp2C26COAMEnQ1q8HCY
	 Kojub4ZEfeCXPqJr/qLc4hHQBXoWQJ304RsEM6QELglvKKQyLFCRG+uQx8uyjhGe/7
	 hb/E0U/tW65wA==
Subject: Re: [PATCH net-next 06/13] dt-bindings: net: mediatek,net: add
 ralink,rt3883-eth
From: netdev-bot+sashiko@kernel.org
To: hjf3108@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, nbd@nbd.name, lorenzo@kernel.org, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, linux@armlinux.org.uk,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, dormancygrace@gmail.com
Date: Wed, 09 Dec 2026 18:44:18 +0000
Message-ID: <179684185851.3148.5451884359914007059@kernel.org>
In-Reply-To: <20261205172152.3142989-7-hjf3108@gmail.com>
References: <20261205172152.3142989-7-hjf3108@gmail.com>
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

- [Low] The new `ralink,rt3883-eth` branch in
  Documentation/devicetree/bindings/net/mediatek,net.yaml only limits…
- [Low] The concern is that this patch documents `ralink,rt3883-eth` in
  the compatible enum of…

--

dt-bindings: net: mediatek,net: add ralink,rt3883-eth

This patch adds the ralink,rt3883-eth compatible to the mediatek,net
binding. It adds an rt3883-specific allOf branch that limits interrupts,
clocks and resets to one entry each. It also adds rt3883 to the shared
Ralink branch that forbids mediatek,ethsys and mediatek,wed.

> diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Documentation/devicetree/bindings/net/mediatek,net.yaml
> index a7291852bf65b..5c3ec3b3a4833 100644
> --- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
> +++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
> @@ -25,6 +25,7 @@ properties:
>        - mediatek,mt7981-eth
>        - mediatek,mt7986-eth
>        - mediatek,mt7988-eth
> +      - ralink,rt3883-eth
>        - ralink,rt5350-eth

[Severity: Low]
At this commit, of_mtk_match[] in drivers/net/ethernet/mediatek/mtk_eth_soc.c
has no entry for ralink,rt3883-eth. The enum also takes only one string, so
ralink,rt5350-eth can't be used as a fallback. Is that intended?

A later patch in the series, "net: ethernet: mtk_eth_soc: add RT3883
support", seems to resolve this by adding:

	{ .compatible = "ralink,rt3883-eth", .data = &rt3883_data },

That entry has its own RT2880-family register map and caps, so no fallback
compatible is needed. No in-tree DTS uses the string before the driver
entry is added, and adding the binding first is the usual order, so this is
probably fine as is.

[ ... ]

> @@ -440,11 +441,41 @@ allOf:
>          mediatek,wed:
>            minItems: 2
>  
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: ralink,rt3883-eth
> +    then:
> +      properties:
> +        interrupts:
> +          maxItems: 1
> +
> +        interrupt-names:
> +          maxItems: 1
> +
> +        clocks:
> +          maxItems: 1
> +
> +        clock-names:
> +          items:
> +            - const: fe
> +
> +        resets:
> +          maxItems: 1
> +
> +        reset-names:
> +          maxItems: 1
> +
> +      required:
> +        - resets

[Severity: Low]
Should this branch also forbid the properties that only the newer MediaTek
SoCs have?

For rt3883, neither this branch nor the shared Ralink branch below rules
out sram, mediatek,infracfg, mediatek,sgmiisys, mediatek,wed-pcie,
mediatek,hifsys or power-domains. The shared branch only has:

    then:
      properties:
        mediatek,ethsys: false

        mediatek,wed: false

(The else branches of the mt2701/mt7623 and mt7622 blocks already rule out
mediatek,pctl and mediatek,pcie-mirror.)

The mediatek,mt7621-eth branch is the closest single-interrupt variant, and
it does forbid them:

        sram: false

        mediatek,infracfg: false

        mediatek,wed: false

        mediatek,wed-pcie: false

As written, an rt3883 node containing something like
mediatek,sgmiisys = <&x>; or sram = <&y>; would pass dt_binding_check. The
driver would ignore it, because RT3883_CAPS is (MTK_RGMII | MTK_SHARED_INT |
MTK_SOC_RT2880) and has no MTK_SGMII, MTK_INFRA or MTK_SRAM.

The gap is still there at the end of the series. It also affects
ralink,rt2880-eth and ralink,rt3050-eth, which "dt-bindings: net:
mediatek,net: add ralink,rt2880-eth" and "dt-bindings: net: mediatek,net:
add ralink,rt3050-eth" add to the same two branches. ralink,rt5350-eth
already had the same gap before this patch.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205172152.3142989-1-hjf3108%40gmail.com
