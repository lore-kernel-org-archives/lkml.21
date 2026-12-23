Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043804;
	b=G7dzuYqHtHKygJIwrLbpE1UTCw2tYPrpv94Mv6ASwNwfqJ1MAbmtM4rCQ8Fajfjs0d2r
	 TfiKqCiQA592QG1+gpO7XU9X9NdFC7P9EF4g8OxNXkXO/J5WxfNW1rYHuBh1MaZK+BDQu
	 JnbRv+Vu1Bbm726naaXFO93zaawl/Cy0aIQgELrqaUDmVum7anUt1dw1v8QeWzT7N/2Jv
	 8TFS+R3rBT+Csu3+ukuJHxhTyRnXsp+gPm7i5jdrmKY3EfZSu1ulK9r4CquFBO/SmWyAr
	 lA0yUXRXNFB3PVyy2Kd95TzuHPdy6r2Pd7wgT970+D45Zn6Fky/ksOyzvy+UINzpo5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043804;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=F+HGP/mg5yhSqJpb/cEUmMEalrwmdwknel/3W9VRQIk=;
	b=ksiGIXmMmWD9Te0MDq25qRJlzQHAnm4kfApzVQ0tZ5PXzUahd5PIx7ucrwCtz/prRmbD
	 4h03Yhiy2QTMb1iYScJx6LtDFX1lhJsP6K5JXfQRczBGvjdSpC2bekznr5ZrRYTeER3yX
	 drrM/sXrQUJjeb+00lV5t+YzgilmThuCrtBNu2fv4rJz6+kVciMefVfc5qY8lpiwUWT4N
	 NeuNgzFGtBmvYWdfGKcp870OENeM8Fih4VKtsSFkpuqtrfBxxtjX/S9OXMNEk9yzKVORy
	 1V85h7Lmu8amaEAiPgAz+KANaYqNdFU7WBTGNnHTW7Y6IPw4ZsLMwubTmdEAanTBqTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HCjEJ5Et;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4972606A31F;
	Wed, 23 Dec 2026 16:36:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HCjEJ5Et
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85E781F000DA;
	Wed, 23 Dec 2026 16:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798043804;
	bh=F+HGP/mg5yhSqJpb/cEUmMEalrwmdwknel/3W9VRQIk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HCjEJ5EtWHiTOuLIJ/A+wadIlBv4M8/GhcKQiKY9X6DmL+QZrHLhgL9Tt1gBbCJzc
	 fqOF2NVt3tk9F6OsTUP8g24nxKghnhMhWLC+zkNKYKzFePyP9GJ+CqDnrbIS+V04nS
	 rP3MNdRhNcMY9uDPP/uxhLVU2YOX5s+/b7z64me4D7BqdiycuQGOPXcYZ2QcrL35up
	 x809iIo/e+DY0xOz40B+Co4JLC16cPcWouoa9oTP6CAJieycNOBqKkeWPnE2O+Bd0k
	 GfJ0by2zILZlE4PreOMaCCiJJLdlhqZOMxplq6WL2D9JIqTSEUMAnZ/7lvBmtFRrvz
	 WqPzcLXkyN9xQ==
Date: Wed, 23 Dec 2026 22:06:34 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Jason Yang <jason98166@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Guochun Huang <hero.huang@rock-chips.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Michael Riesch <michael.riesch@collabora.com>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
	Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 05/10] phy: rockchip-samsung-dcphy: Move block-level
 setup to runtime resume
Message-ID: <ayv4g5XAhaPwzdrt@debian>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-5-fad1cfe7f536@gmail.com>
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
In-Reply-To: <20261204-dcphy-rx-v1-v9-5-fad1cfe7f536@gmail.com>

On Fri, Dec 04, 2026 at 11:18:55AM +0800, Jason Yang wrote:
> The APB reset and the BIAS references have to be treated as block-level
> [1]: both the transmitter and the receiver need them, and they only have
> to be programmed once. They are programmed from the transmitter's
> power-on path today.
> 
> A later change registers one struct phy for each of them, and a second
> consumer coming up would then reset the block underneath a PHY that is
> already running.
> 
> Program them from runtime resume instead, where whichever of the two
> comes up first brings the block up and a second one no longer resets it.
> 
> This puts the BIAS writes ahead of the per-PHY reset assert, where the
> TRM's worked example has them after [1]. That is safe: neither M_RESETN
> nor S_RESETN covers the BIAS registers, and the values written are those
> registers' reset defaults.
> 
> [1] RK3588 TRM: sections 22.4.1 (address map), 22.4.2 (reset values),
>     22.6.1.2 (reset) and 22.6.4.1 (D-PHY transmitter start-up)
> 
> Signed-off-by: Jason Yang <jason98166@gmail.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
