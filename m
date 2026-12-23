Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035913;
	b=dcuF/8mR/IuUUwZn3iWOgFvDdF5tx39X4ASsG891IB3hbam99ZJKNiL3X8YrBN+/moOU
	 /EnT34lwnTfPx133D3AkN7DQSl6zc1rx1kA2tvwDOQFUU2t6bCfPocS2L8ulO11nKk7Hc
	 Kz+iXRyJCd1FeZKj8Mqf/EtmwzjSYs0WMYd5QYFvzlx0dE8y/iEikPnbxUBKLislfpsy9
	 HqM5ISwKLw5ZDpVZN+Bj9YG8e28Q8Z66+vA2KGS62ax+H2mdpqJS61kkUgztNEQzGZHUx
	 529iuIWwFdRr1l+nUMiZ2MshZS+WEiwiY/TFibS42SjoFMqiAedA+PTLSvuycf7yGqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035913;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=sqiNHaSaIVfhRSaQl/pS9IAxXgl+T3R8RGr045TP9IE=;
	b=Cyd/fOneT/7xZKolFRBXcQlwlYZcFV4PaB7YuYTiQPpsoML5zY97OyWJVD1GnZCI0q0+
	 LRgBEUTrfG8PbiqO7HsEfcxISBKErpbco0GO7jIH1WnIXlLV8VurqksYhqVgJ6yHZb0vX
	 FUboD6T8sr4MH8gew9SKsargJCU7HQsaAEF/nOnHVL7OIHYNFkiO0M4qNeOwVWtCrg/3B
	 Hs7ML/UEFSNsVkNX1CmWjjy9qhNXkVIVzfEIpskjmznlBoOsWTQ0lOPxCCEjijBvhy/e/
	 isDYbZuGOTmXE25xGWR1WWQ75HNcS4xVAbtM1/Zm5Kq0a6R8qvUqDHcKqsRG2hOq2QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KUWFmgi+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BA69606A339;
	Wed, 23 Dec 2026 14:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KUWFmgi+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E04E1F000D9;
	Wed, 23 Dec 2026 14:25:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798035912;
	bh=sqiNHaSaIVfhRSaQl/pS9IAxXgl+T3R8RGr045TP9IE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KUWFmgi+3fePEL39uJkMfGbYw1Kdlko9BFr6nN4WgYAtVQM+PYQ2o2tGSZjKZoCFb
	 9qJ4C3cxeJPKWZaJCqpP3l8I2oFqf7iv9jWYXmw+6O3Vhbs2h8AtL5jOTBFaIEAPx+
	 TIWGPDDoYVz9/TqZMcAOzm1p+EDDCjVOwEgJq7EiKXTE5aVKC4dlDPgWLucL25P55r
	 3rKUR8+b9oKh+wn41+3gA+h1CEm3DC1Xywemiy7/3cxHI3hBt9BW2pgkrEKMTyoNY0
	 4QDEQ3hVq91VGXD0ansTsZrsxZJwX9+PVq7J3aew37NI3DH2wRoSPL3hagKKM0ekFM
	 wy7wXSIK6DdjQ==
Date: Wed, 23 Dec 2026 19:55:03 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Joey Lu <a0987203069@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Arnd Bergmann <arnd@arndb.de>, Catalin Marinas <catalin.marinas@arm.com>, 
	Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
	Hui-Ping Chen <hpchen0nvt@gmail.com>, Joey Lu <yclu4@nuvoton.com>, linux-phy@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v10 3/4] phy: nuvoton: phy-ma35d1-usb2: remove unused
 linux/io.h include
Message-ID: <ayvZuE3HN2d_2sqZ@debian>
References: <20261202014001.424366-1-a0987203069@gmail.com>
 <20261202014001.424366-4-a0987203069@gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261202014001.424366-4-a0987203069@gmail.com>

On Wed, Dec 02, 2026 at 09:40:00AM +0800, Joey Lu wrote:
> This driver never performs direct MMIO access (no readl()/writel()/
> ioremap()/__iomem); all register access goes through regmap via
> syscon_regmap_lookup_by_phandle(). linux/io.h has therefore been
> unused since the driver was first added.
> 
> Signed-off-by: Joey Lu <a0987203069@gmail.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
