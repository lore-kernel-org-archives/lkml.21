Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031464;
	b=wIUwQvYnbDxsrx4EDj98H7xzs1MX13RQutIaHVbwhwQNbQ+HXL2eRKIiLQfp8h4l3Ibq
	 tr48ZvEVg45z4vbdlZP2t8+GUn7c80Ms0ABLdo+kRfAmVinb3G2TLyHsL9Lu6OkYRrU3v
	 ke+sgmIh6kO8Ijg5ejuYD1k20LGICJnPHTMHzTxkpT94Wmb5N3TZOqlP3+VR/6imOflWx
	 WYN+S8QeFNH6CpNA6o+pLeGWJNEUD8D83SYSdqErDGuKX1mKpjJnNa/3z2sObFu4tx5ka
	 ufhjdCr5RViDyFNZxBx1UVLfifflaFzGPRzUdkAfxK0cJbqxKgtIVXU5PZD2aczZyYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031464;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=ViySeN8pk6G+BSMYR2lT3t295/00ItD2+HRSaA064Fk=;
	b=kGujE+8e3BX3aAqY2eZPI7WMlBPe+YvUgxa4UlllqtYAsfFyzCNhPjxSuB1eGMmDxAfs
	 SEp4gBfn+vEgamKYlax73SKXeox0xvII0UdG95xUU0111Z8T/veJlCGht8YHAa/ju6EFL
	 qXaQieusTcMSyS+CmwUW8p0niL8uDK79PjIj691m1Q20WVQWpWsK4a5pC7ABvdg/idL/z
	 wB8lhi98cH+kKtQ6rc3JIOQBhv2up51qvfjqpH/ei0GznJt4nYYvFECZq39PrlZXRkRWu
	 mb1B7ookV2Cf5Q3mrB+KYy8eGkcPvFdcWf1tPD69V9HKTIXCfV2p38gE/JfKtcjF+1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XGBuwoVt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E45A606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:11:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XGBuwoVt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 561421F000D9;
	Wed, 23 Dec 2026 13:10:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798031464;
	bh=ViySeN8pk6G+BSMYR2lT3t295/00ItD2+HRSaA064Fk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XGBuwoVteRYHlBu8XmKr3bbadqvZ5Q1zTL1t7EPPwa30NNvDHQYmPzZsepN2ucZMU
	 78pA7Syv6dLhIBi0TlvCswOlM1i0m89q6MaR29PsVe2QZ2MVEg0qiLoNCIalo9yIyQ
	 GxzGmQFXFv9DWixHxA2urt+URoFLOlMqy1X+AfRd27DVlvKMURVPr5W7nS4TVg7ZOw
	 +k7Z4iUT1svZhTKFMqVtCMVt3+7pJp2hizwQmMx4iyay/GYOZJ1zb8a57VCeInOulL
	 PHEYXFFCmzx97QSCobp1uPDXXK25mul5y/VUroAKCz6+W/Y78/+Ar10bewWarjKmmE
	 tbO64O/pCAQww==
Date: Wed, 23 Dec 2026 18:40:55 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Hank Liou <hank.liou@mediatek.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Chunfeng Yun <chunfeng.yun@mediatek.com>, 
	Chun-Kuang Hu <chunkuang.hu@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Markus Schneider-Pargmann <msp@baylibre.com>, 
	CK Hu <ck.hu@mediatek.com>, linux-phy@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] phy: phy-mtk-dp: Suppress sysfs bind/unbind
Message-ID: <ayvINtKHfSm1n5IM@debian>
References: <20261127-phy-mtk-dp-suppress-bind-v1-1-eb64c6e39240@mediatek.com>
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
In-Reply-To: <20261127-phy-mtk-dp-suppress-bind-v1-1-eb64c6e39240@mediatek.com>

On Fri, Nov 27, 2026 at 02:12:56PM +0800, Hank Liou wrote:
> mtk_dp_register_phy() registers the "mediatek-dp-phy" platform device
> as a child of mtk_dp and caches the struct phy returned by
> devm_phy_get() in mtk_dp->phy. The PHY driver still exposes the sysfs
> unbind attribute, so root can unbind the child while mediatek-drm-dp
> stays bound. devres then frees the struct phy, and the next
> phy_configure(), phy_reset() or phy_init() call from mtk_dp uses freed
> memory.
> 
> This was observed on a MT8188 Chromebook running a ChromeOS 6.1 kernel:
> after unbinding the PHY device from sysfs, plugging in a DP monitor
> panics in phy_reset() from the HPD IRQ thread.
> 
> The legacy PHY device is only created and destroyed by its parent, so
> set suppress_bind_attrs to drop the bind/unbind attributes and let the
> PHY go away only together with mtk_dp.
>

Sigh! Someone needs to fix the mtk_dp to use OF based PHY lookup.
 
> Fixes: f70ac097a2cf ("drm/mediatek: Add MT8195 Embedded DisplayPort driver")
> Signed-off-by: Hank Liou <hank.liou@mediatek.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
