Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798884485;
	b=Zyfj++hm+7mLNZVzu0lcqcVGtxmhzleY4Q/v0WT5hivY4qj1ZuSuxNP6ytBPq45bWRJS
	 rnXVQlDIhCldiu8MeQ8IbQzWoRmsmowdDwx8tvV0MTGHGY3TCrQEPs8Q0Of0P/DpMDFna
	 AUAVo2R/26442ESmI1JXArvvTqFh9j9fi20PmwTvaD1aWMEsZLnthfNvQecqbpg0gGYkT
	 YXTGNkn2UU5lcfsdpU38w2w34yHthMmuwLw6SgVoSWn/S0cH/AitTTGX7NQzalz80dROQ
	 5oN9V3NSgXy47ja4EvTmw8RS3uLCsoGA5awFE5LV9S21HaVD+847gH2KTdDUI58GqGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798884485;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=X0BWPst6UcP3nxbyM4lciNmR/fu//RwLcwQrWoGZjrA=;
	b=X05qWrXbNQTYIsNwGngBsJ7JBGlzwMFMREIBnzduPJ3tV2wI8LRNctR4Tu2o6aPo8py7
	 l1J3u3ll5zMmCmHBE1FYEeV40pE6sTEdAoYaHolZePpTlfLnKuYfV2Ult62r2I9TnX5Il
	 sPdPhKWqNfIKxn0W3uzGU98yTWxjucVK1gFWWFJhhx6U3mjO3FmkUrKZJDA7oyYs5ZzpO
	 Ns3Fkh8T7F1XGO//EJAY7hnAQnD3RMTvT1XsD7yjt8SxsIOETodCA6F2nCBNM6v+lEYCT
	 7a3ELaYVYFFPlaK4fTuK9vgFxl6i8+7TL63wUZQcZrwwEBMT/6oid2mv7nNK3/apisA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZL2gCeGy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 601E9606A31F;
	Sat,  2 Jan 2027 10:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZL2gCeGy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E6B41F000C4;
	Sat,  2 Jan 2027 10:08:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798884485;
	bh=X0BWPst6UcP3nxbyM4lciNmR/fu//RwLcwQrWoGZjrA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZL2gCeGy8blly6mYG4RMJ9T4OMMe7cxKbZo+nR+VkC8sAVszQhTcl3cyWh+R1gkix
	 IV98Ef7LCfXbXAOkHA9w2ziF8gC+MINPlbtDh8iYpnA1uCk2mheBuTqyJ6ZivT/W1L
	 H8XKGfPxuyc1H3N6LDPFf087/Jc4AABDhPNFqt3q0DR8vyMVR49WJA8xnYvrBYNsux
	 S7630XyOxkBOp4SY/0D3SFA9ZCfn95c5XZudIcW/DYSDlllLfSwasUGMSKqOAYQj1C
	 ad0YfRWRXt4j/db3YgTg8oWcBlFzGL2f5qc/k/csbV+LdlM3czqo7v+IWmRHfORY+I
	 0ISvLCWngTgbg==
Date: Sat, 2 Jan 2027 11:08:00 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Sean Wang <sean.wang@mediatek.com>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 1/6] dt-bindings: arm: mediatek: Add Volla Phone Plinius
Message-ID: <20270102-gentle-vivacious-bobcat-e4ef16@quoll>
References: <20261231-mt6878-initial-v1-0-6f23e4566dd1@erikinkinen.fi>
 <20261231-mt6878-initial-v1-1-6f23e4566dd1@erikinkinen.fi>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261231-mt6878-initial-v1-1-6f23e4566dd1@erikinkinen.fi>

On Fri, Jan 01, 2027 at 01:55:44AM +0200, Erik Inkinen wrote:
> The Volla Phone Plinius and the Gigaset GS6 share the same ODM design.
> List both models before the MT6878 SoC compatible.
> 
> Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
> ---
>  Documentation/devicetree/bindings/arm/mediatek.yaml | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/arm/mediatek.yaml b/Documentation/devicetree/bindings/arm/mediatek.yaml
> index 26f096587631..0c9735b092b7 100644
> --- a/Documentation/devicetree/bindings/arm/mediatek.yaml
> +++ b/Documentation/devicetree/bindings/arm/mediatek.yaml
> @@ -72,6 +72,10 @@ properties:
>                - archermind,mt6797-x20-dev
>                - mediatek,mt6797-evb
>            - const: mediatek,mt6797
> +      - items:
> +          - const: volla,ansuz

Why is this sent separately from the other gigaset work from the same
time?

Best regards,
Krzysztof

