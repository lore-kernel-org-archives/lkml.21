Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796093359;
	b=t+0ecdAUHTFP2TkmoNEtS/8XzzD41UO6My5pBBVOCq4HP4GBu46uAFEvVN8miZcqgItV
	 /mFlLeuOErfdVClqdGXiZHw6UbvtUJWmrDX6xgUV84oaKs3CI1rHZXIwyWjYETxe6Bjxk
	 bfctutAo+NluXDT9m2Nt45dVH/BsQfEK51c9998BBJJvvrUcJznhx3sjSc0JDdrYU0GuX
	 urGl+gnpGv7xKHq/EbeblnhOuT8nA+GGo+62qABlDA+jtn4ppD21CFDc+ixfPvHgbjChw
	 DpsAmi7VYPtUB7mA8dsIbvzPpror+LzqFg6whUv1BFh9tXZSt7UPoy7HK6wZMc6xJLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093359;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1MGzofE/0ysCvk7/A9KGKE4AQyPvBz7IhbDVo8EfXpw=;
	b=XzLEECFC+qhquI1vv90IiWPfsEoIXG66b5GtxqsliiU6xRpvH/7NSQYGoyDoFkSfvmwu
	 h4MLkwW/BBbEuk1UcrLpuYJ9RQi4twNJUX5IykEL3NCpUhHPzK6GExVZIk3Zjr25JzB/K
	 WPXf1yt3D7IEuMniTIL8WuA4ZQDso1oERbavpt8s3jDGBPLAAPndU62Mm1UltbLB9vcXx
	 gBibGMJto8boRRhKCKT8jIl5T29YLfSLCW4f0bt+zi6bWqoZtA/MGaAaE7l035jUpbFts
	 aYFj8gKjQ/WqIl5jvrTvUwUdDLzid78t6zsC8H9DG6mxeFTtN5f/0ldJYaE4j/FdV1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i1D++0La;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5751E606A31A;
	Tue,  1 Dec 2026 02:49:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i1D++0La
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9C1F1F000C1;
	Tue,  1 Dec 2026 02:49:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796093359;
	bh=1MGzofE/0ysCvk7/A9KGKE4AQyPvBz7IhbDVo8EfXpw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=i1D++0LaSux74797XQu9cFWBvf63TSJokOWdX9yzimMVbmFJ8D6sncUdA+XCN54Ag
	 ldsGOK0+Bsrk3LCTqq9eiHY5glPh+ZwvgoT6TsxJr4q2HqVYjYHbTD6gfzzT71V2a2
	 z9qCLMrPVF6PHildtGqmsGt/LUMNguHfAmV7WwwEegehmHin3m+DHX8jfSKndcC1+k
	 Bo1LUyQ0EMnS7akIAge+78hlJhM/nJ2/VY05pLrUx17iC68zvqILGQ4KXH8hWwKJRP
	 YMx65QLQsmu4reTBowCiqcBe1/Wnx5LvS0mTOa/fZcwo58UH/RblKQxtYhIkE9o3+K
	 B2j7WM3gkjL1g==
Date: Mon, 30 Nov 2026 20:49:16 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Ben Grisdale <bengris32@protonmail.ch>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Alexandre Mergnat <amergnat@baylibre.com>,
	linux-mediatek@lists.infradead.org,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Flora Fu <flora.fu@mediatek.com>, devicetree@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: soc: mediatek: pwrap: Add MT8163
Message-ID: <179609335612.4008337.16758014854920159111.robh@kernel.org>
References: <20261117-mt8163-pwrap-support-v1-0-b00fa10035a5@protonmail.ch>
 <20261117-mt8163-pwrap-support-v1-1-b00fa10035a5@protonmail.ch>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261117-mt8163-pwrap-support-v1-1-b00fa10035a5@protonmail.ch>


On Tue, 17 Nov 2026 13:28:08 +0000, Ben Grisdale wrote:
> Add a compatible for the PMIC wrapper found on the MediaTek MT8163 SoC.
> 
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> ---
>  Documentation/devicetree/bindings/soc/mediatek/mediatek,pwrap.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

