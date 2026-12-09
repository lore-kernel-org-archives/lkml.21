Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841869;
	b=vgiu7zbO7rgI2mzqj5PeaRNEnmA6ln3PGxfqZCKtTBdT3VNVIbpQNvmoGJ/LZWi4qrBF
	 we8ufPa4kZuDqXmFVkBoczKYhfnvar9ia/FjKUKeG9aADlHE2j6mKGmq44/c/4In/DhBG
	 hnClQhIFP8gau8gZpAnIYoz+OB2WJSOonHsn/Xorb88IXB4/V9CEWlyoJr99grfgA/26Y
	 k8czg+XC9CX2d2xquMqExBjrEBnhhhPjuSIRL18ZIsUZquR4RUszQLYZbJqVIWig4je6G
	 SAu+Gp8Zy/A9v76/oXRH83rHtJfJfWJAZO9VzNUYZtrrjDq13a7ovRHeZoEHIWK4GBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841869;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=S9xN1L7xwEJnfyBoc6uOQwNiDUIumjzUWQOxDKR3zWE=;
	b=jorsJbtS+MzvYielrnY80pet8pwbazRx4gFjRVkRP2dOh2dKg3uG4SlCwNDmXDx44FNg
	 qUbbmDPiXkfiB3pe4Rzgg+OqsrQdmTBP//qgQ16miOVgyqKDMXsmKfRJsK1UCAlKXYRfs
	 FLADZEya7Ga05QMivY9gJmajxr4DvxxG9f1//mSwkfxv5SbM7Mlodt/eZFyhimgA8RzBg
	 LLyxQYLrLeqemzj70oeF5VpcZgZ1L3YrK/O65FBVS6bgdCemts3rJLTkCquiOUJdb/o2Q
	 +cv9o3NIRPNFT4I8pp+ahBdNapIyHYmC6AyWc+qGJmFQnF0FwaAiteaojxqKGO61OFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LatHelMn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E7D606A6AE;
	Wed,  9 Dec 2026 18:44:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LatHelMn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACE631F00A04;
	Wed,  9 Dec 2026 18:44:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796841868;
	bh=S9xN1L7xwEJnfyBoc6uOQwNiDUIumjzUWQOxDKR3zWE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LatHelMnpMnl7mQ09wddRtt1Oys7Ca/sQ+Ab/DSbZ9putq8OU044YDix1gkbgtjUj
	 Vc4Z3cmstDKvvky0/Opbo5ImY+F1A0DR+U+Pv5q7TqpMeKgq4lQW25szgKS1lqcYJT
	 lpN6l2S3jhoueWGCSYLntidU+1ymWhozikAFZRvp+vDA1b3oQ0nve12PSCwCH778+E
	 lZc7DBchQT2Rl0Eeg3dy2Kg9MAqBgmFBhfBPxOKsYzznSjELY/VOAYdRa8IqSIp/DZ
	 oZR2xWTXcHkPtpjp9FwhOfc2px4JBbzNOBc+iYVI11PGPJ22xDlfxkvbeA2t99Ns1S
	 aQXP0MDYsOhLQ==
Subject: Re: [PATCH net-next 12/13] dt-bindings: net: mediatek,net: add
 ralink,rt3050-eth
From: netdev-bot+sashiko@kernel.org
To: hjf3108@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, nbd@nbd.name, lorenzo@kernel.org, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, linux@armlinux.org.uk,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, dormancygrace@gmail.com
Date: Wed, 09 Dec 2026 18:44:27 +0000
Message-ID: <179684186722.3148.6943207178851248924@kernel.org>
In-Reply-To: <20261205172152.3142989-13-hjf3108@gmail.com>
References: <20261205172152.3142989-13-hjf3108@gmail.com>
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

- [Low] dt-bindings: net: mediatek,net: ralink block allows sram,
  infracfg, wed-pcie

--

> diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Documentation/devicetree/bindings/net/mediatek,net.yaml
> --- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
> +++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
> @@ -448,6 +449,7 @@ allOf:
>            contains:
>              enum:
>                - ralink,rt2880-eth
> +              - ralink,rt3050-eth
>                - ralink,rt3883-eth
>      then:
>        properties:

[Severity: Low]
With ralink,rt3050-eth added to this block, the then: branch only
forbids mediatek,ethsys and mediatek,wed. Nothing here, and none of
the else: branches elsewhere in mediatek,net.yaml, rejects sram,
mediatek,infracfg or mediatek,wed-pcie. A ralink,rt3050-eth node
that wrongly carries any of them will therefore pass dtbs_check.

The MediaTek blocks for SoCs without that hardware (mt2701, mt7623,
mt7621, mt7622 and so on) set these properties to false explicitly.
Your commit message says RT305x has no WED. The rt3050_data added
later in the series uses RT305X_CAPS, which has no MTK_SRAM and no
MTK_INFRA, and offload_version is 0.

Should this block also have sram: false, mediatek,infracfg: false
and mediatek,wed-pcie: false, to match the rest of the binding?
That would also tighten rt2880, rt3883 and rt5350. Would it fit
better in the earlier rt5350 constraints fix than in this patch?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205172152.3142989-1-hjf3108%40gmail.com
