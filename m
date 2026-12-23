Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035290;
	b=VbPt47ZZzzhkUFFE1kAqhEPWEaXs1n+ZbSTHJCbsDV7nvyvchCLPaG0Cs/bvVt8qqA8Z
	 xmxiAZorQWTohMlgIXia7t2pUohX2ef+DBH1sxJzjslIS1l5rO/Fy7v71D9zH9zBSEvrk
	 cHZ/8zMn0tz/LtwAqLmjdXVxAinjXjiYYwFCaVkhJ6DzfzwAcVCNFWq/XC0zoP3RCZSS5
	 5iEezAO2kuDz9rF9GNBHaf11hmwCiBe4Hvkcu3mACTBKSVovKI2cXu87J9TZii6x/LllP
	 hdZkRUotwkG4mDNSKmtXRis52CB06U++4oQDSlbRDMIXaVZ3W9RfN/cNXV2tDIsiQmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035290;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=LXm2xswHonivIQuR7VJE32CZUoABP/vsueApD5dtJnw=;
	b=FIy+Hs9eJwjwuiTN6U8oA27K7MMTajkrvTZBZQlZBP1hfnC7lkKFpp2kzSnZ2rOOuvdU
	 JQHbGXN8SUb2VvBZoAVJOnCY2aWRubltcUF0PQP/K1V+3KxjV4PAabFrqjEiwoqrisu5U
	 pXCPpTcKQeZF61DvOT2gwJS+nrSup9CwCvWwfbVIEUfDg+Nm6BzQZy9W7PF4b3vq8yqNJ
	 YwBRuV22CXTriVTP4XIG9DqnlLpLQ5aPCGd5gl2M5KOjm/uaZ/KmDn2+O9QgKi+PNr1OH
	 eE3uE89fXp1FEcpxy/jMajGie12vgNu7T4+GUsm3MkrZEK6+sYVcIUbiTnGPQ9qNt8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBqUsUgO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98128606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:14:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBqUsUgO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A9AA1F000DA;
	Wed, 23 Dec 2026 14:14:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798035289;
	bh=LXm2xswHonivIQuR7VJE32CZUoABP/vsueApD5dtJnw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oBqUsUgOtBd+6Np+L/ypDAtGpgjTU68mryPnyXMRu1/3Hpkt7HZAY1onEdQyOVYaG
	 majxVZHiM+TqLEELuS4B1NkFYAHYXWFFcel9J2HzD0VML5TsIh2UyIXeiRett9vTL7
	 6AsqYxSOF6W2GFO7GiMCNXt+jNrL8t4pdjKlOlSxDjcOnPZ7HUULESIg81VSl3FVEO
	 Ac+pEztM7d74vY6AyXvwTCA870YYzACLp+WfjUtnV66CgSBv4TuUsB0tUmkiESSjvl
	 HdnjRDZ8jHlTyyi1f+ufiRQRXoOlAxHgYTumJMl/KYyS79BanyehZ1WGQA+0ithxT8
	 z+p7aPUKnqJvg==
Date: Wed, 23 Dec 2026 19:44:40 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: chunfeng.yun@mediatek.com, vkoul@kernel.org, neil.armstrong@linaro.org, 
	chunkuang.hu@kernel.org, p.zabel@pengutronix.de, matthias.bgg@gmail.com, 
	angelogioacchino.delregno@collabora.com, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] phy: mediatek: dp: select REGMAP_MMIO
Message-ID: <ayvXAk3qpo7eAMG0@debian>
References: <20261130133459.85739-1-hppiscas@163.com>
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
In-Reply-To: <20261130133459.85739-1-hppiscas@163.com>

On Mon, Nov 30, 2026 at 09:34:59PM +0800, Pengpeng Hou wrote:
> The device-tree probe path creates its own register map with
> devm_regmap_init_mmio(), but PHY_MTK_DP does not select REGMAP_MMIO.
> The legacy platform-data path receives a regmap from its parent, but
> that runtime alternative does not remove the MMIO initialization
> reference from the driver object.
> 
> Select REGMAP_MMIO so the PHY driver has the backend required by its
> device-tree probe path without relying on another driver to enable
> it.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 5cba2e8177fa ("phy: phy-mtk-dp: Allow probing with devicetree match")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
