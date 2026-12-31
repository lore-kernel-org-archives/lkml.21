Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712593;
	b=o9cm9o5Vo7lGYvqFurfUX+YuiE0X/HU1WgowyG/DVSZs9lUSnLWuniHypZFqw4Y3Ben4
	 HH+b+Vj7mZpxPFflkZFK3rPaKvKa4YHrB4lZebl/5LyIH8UMnCqWROCHxiEfekTgiYmx/
	 +oFgUUEuQECheZW9xnnbVogvfmvAlUIJQpbQCHLi84FA/Rs/TiS/wUHbDawEj4TceEkby
	 kDLXcntgkOzjCNYX9KKM7urLXF3YGCT6cZS7/A60Bat02OOddW7CwSajDCIAV4grn4qhP
	 zuX/KaeQYqxCoTZG8Rrqq5/aDbfNH1Wy7cTWOB21oasEmpN8TCXzLPHrirRFIbfT5DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712593;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/B6v1BmGJUQgIzIDR+YaJiLAM9iJJ5aDLXG/iSjKDrU=;
	b=B9Jxx3WnN213+B2E+eOfkTy9jPFiOfSjAdWaUvuFVQpfe5zXSa1dqos0d9Ho0joo9N4J
	 ym5dVP5cNj4Rvq/lDTSh0JHlxEIoR7dQSgNIbIbTB5yYctg6IT11Z3ss/JRr6w2SviZqC
	 /rCkjWMa0wZX2B0llJxLbuCTZ2Nf11rvrGLIy4FIOTokpiWgOLH90zsocUOk33o3kphur
	 jByf0kBXnnLP+gSvLfAOAx8N5NS1JL+5O3ZDZbYGEdnjecSAZJHLUnid3tNpNWtv5wVET
	 pKxSKW18rkfqz7I8SH3NmQtGiIs3CVuBg+LnnqPS6eqz/p9ZrtBzUylw6r2MT3+e0Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aG07srGs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 958E9606A31F;
	Thu, 31 Dec 2026 10:23:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aG07srGs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80CC71F000DA;
	Thu, 31 Dec 2026 10:23:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798712593;
	bh=/B6v1BmGJUQgIzIDR+YaJiLAM9iJJ5aDLXG/iSjKDrU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aG07srGswGi5h3EvFllyul8owLTH8ZFOODb98O4OtYzHPMpcxGgDV0g26Mxdc1wSo
	 y2TEaM1sG0WvSPPOx+SlCLUS5u83np0VgiYzwaOPj2xy+nufXtUEYg/tcJKlJdrbqY
	 2P615/gjoAANvCdIvyNCBQwC1nYKYbH2CVKn5TtDruYPaXa+PWRkewtU4Dw2161vIn
	 M8RH2E45fstXr4ITaHDmJ3VaaKrjTvO745Rt03QurV6f9KpgqdULkj4+e2vqF+S6qp
	 7IEuR9ruP7YTfbFHDi0Svve2CerpsIY2zQmftB5kIsgWX8GhodCosrshHRnwikimx1
	 fZWv+cvLgz+pA==
Date: Thu, 31 Dec 2026 11:23:09 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, ChiYuan Huang <cy_huang@richtek.com>, 
	Andy Shevchenko <andy.shevchenko@gmail.com>, ChiaEn Wu <chiaen_wu@richtek.com>, mfd@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 2/2] mfd: mt6370: Register the indicator only when
 described
Message-ID: <20261231-fanatic-chowchow-of-perfection-de5ded@quoll>
References: <cover.1798619643.git.erik.inkinen@erikinkinen.fi>
 <ac4f5ac471bff33a6f91b9b4ac86dd1ff454a8a9.1798619643.git.erik.inkinen@erikinkinen.fi>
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
In-Reply-To: <ac4f5ac471bff33a6f91b9b4ac86dd1ff454a8a9.1798619643.git.erik.inkinen@erikinkinen.fi>

On Wed, Dec 30, 2026 at 10:44:39AM +0200, Erik Inkinen wrote:
> The MFD core still creates a platform device when it cannot find a
> matching child node. On the Volla Phone and Volla Phone X, which have
> no indicator LEDs, this causes the MT6370 RGB driver to probe with
> zero LED outputs and fail with -EINVAL at boot.
> 
> Register the indicator separately when an available child matches
> "mediatek,mt6370-indicator". Keep the independent flashlight in the
> common cell array so the camera flash remains available on both phones.
> 
> Fixes: b2adf788e603 ("mfd: mt6370: Add MediaTek MT6370 support")
> Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
> ---
>  drivers/mfd/mt6370.c | 25 +++++++++++++++++++------
>  1 file changed, 19 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/mfd/mt6370.c b/drivers/mfd/mt6370.c
> index a7e5808b98ab..1f14d29d6323 100644
> --- a/drivers/mfd/mt6370.c
> +++ b/drivers/mfd/mt6370.c
> @@ -12,6 +12,7 @@
>  #include <linux/kernel.h>
>  #include <linux/mfd/core.h>
>  #include <linux/module.h>
> +#include <linux/of.h>
>  #include <linux/regmap.h>
>  
>  #include "mt6370.h"
> @@ -137,13 +138,14 @@ static const struct mfd_cell mt6370_devices[] = {
>  		    NULL, NULL, 0, 0, "mediatek,mt6370-charger"),
>  	MFD_CELL_OF("mt6370-flashlight",
>  		    NULL, NULL, 0, 0, "mediatek,mt6370-flashlight"),
> -	MFD_CELL_OF("mt6370-indicator",
> -		    NULL, NULL, 0, 0, "mediatek,mt6370-indicator"),

This looks wrong, you should create all platform devices for entire
device. If your LED driver fails for some reason, that needs fixing, not
MFD.

Best regards,
Krzysztof

