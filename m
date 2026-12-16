Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412653;
	b=Z7DH/B4xIi3XLzML4xhqDUfRsTmwGIjL1srkD3PwWRNv9BD1xWsKMl3E8RIKe6rX2JuG
	 rNPPG+xCSLtoZVwxTj2mHItSuEx8QSzTGKqdwJqPugzb1kDIvVCmHz4eH8Nz5AGiLurMd
	 absMdAkIWqopmOjyrK6BJnVny6p+WjtQ0JjX9jgsrte9e8hUYN13rOIIoDPEmqSbYOV3+
	 6FHBlxFPiPnubOAzh5bvuU4XYBQqyQ3KnDIgcChz4uu6DEHHMrLnOc/Reg+wcKaVEI4Ic
	 ljcxHWk3sF0D3xaTcP4lnaRZMyRLXS5sOv2ScjdPrPr+MdtECu6DenkQXevcHr68tBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412653;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=O3hy2n6l3mFFMGno6LRLiUjzaMUrWl4Vsnme0oTFuy0=;
	b=FisN8nrBYrFTB1u0vq/e1KjBN4YpXo11ub56rPPBb5BYJySTtqQ7wzb2Ry4v9zPfaxcm
	 LE+/fXu0ozTllhsmnKN2HdoxDqtl/9K0IT38jvpnx7Vum5TotYaEic/VlV01Z51vuCRk3
	 mhM5HTnKeEp9PwKjzczOkplBIi9s5eBmdEMmJA5KA1R5MocF9c/Tbm1oE/IHeF8vHYRJ0
	 Kf+2QN9rYdB4EpbuLxbuhn3a9lEw5Kk94m37fmGC7DN3qsywcFm046iNg6/EHH7fESqdi
	 lAE7xZVcHh7eZKfLlHb9CRCPONYJsLiqJneR2Hul8763McFpTk8fIegcrguX2JbKKrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hBvdYm9X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD529606A31F;
	Wed, 16 Dec 2026 09:17:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hBvdYm9X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88D131F00936;
	Wed, 16 Dec 2026 09:17:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797412653;
	bh=O3hy2n6l3mFFMGno6LRLiUjzaMUrWl4Vsnme0oTFuy0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hBvdYm9Xlxl0Hv8RlXsEZihdljOo5707eWEo0z4+ZtN6ja7/MxkgOPS8Cl2YDRyKV
	 GH8CRoKZM9YQsS9Tz/hhooQsMQgtzH7nVZMjUrrDzwYIAiTYPFG3JjghvXJYesRyga
	 YcPfeeAmA4M5IrBp7oKKoWoZnW/qJL1qXk+XJ3NlzpaYYZNelOW+UPTzRI8ay0dBti
	 P3+tc95whrOss7mRrzUs3kX2nt7t9lfPFcv9xCHnOc61DeEWefdoUCVoQR62ebnDyj
	 3I9M6SAeAf6lML09lowcBjFfORWgiC7psSbosYInEJP7EF+SPDVCLj4z7j+LrtD0dG
	 V8v1TvOdlAhLA==
Date: Wed, 16 Dec 2026 10:17:30 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Moteen Shah <m-shah@ti.com>
Cc: conor+dt@kernel.org, robh@kernel.org, krzk+dt@kernel.org, nm@ti.com, 
	ssantosh@kernel.org, u-kumar1@ti.com, gehariprasath@ti.com, vigneshr@ti.com, 
	afd@ti.com, a-limaye@ti.com, y-abhilashchandra@ti.com, johan@kernel.org, 
	kees@kernel.org, jm@ti.com, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v5 4/4] soc: ti: Add TDA54 SCM configuration syscon
 support
Message-ID: <20261216-olivine-grebe-of-symmetry-4c841f@quoll>
References: <20261215135147.1094419-1-m-shah@ti.com>
 <20261215135147.1094419-5-m-shah@ti.com>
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
In-Reply-To: <20261215135147.1094419-5-m-shah@ti.com>

On Tue, Dec 15, 2026 at 07:21:47PM +0530, Moteen Shah wrote:
> Add the TDA54 SCM configuration driver providing access to the SCM register
> space through regmap/syscon.
> 
> The driver handles proxy-based register access and SCM unlock/claim
> handling, and registers TDA54 SoC information using the common K3 SoC
> info helper exported by k3-socinfo, for which the TDA54 part number is
> added to the SoC ID table.
> 
> Default the option to m on ARCH_K3, so that the driver gets built for TDA54
> boards without requiring a defconfig change.

Where is the DTS patch?

Best regards,
Krzysztof

