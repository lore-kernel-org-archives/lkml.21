Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796117730;
	b=2gcyGYuFxj93fVXGbv6Ghyx8KNfD5XDBWdPRAwzLAGVYz7DYhOftM1vRw5YK24v2Minj
	 Br4RZtDSfYOT6kG/2Gqo0N4rtjDpN8pabCmewlht2htAuYv2JS07tT+4rnDuPgwJ1KPjj
	 4PcaQQekjQtKAhn3+WxKnwFpliicqi6MoS2BNJYZLJAOvzi2Z8ILn307kW4PFHcB6aOBy
	 eiodbNL09ODJlb7zt/2XhHTZMQ5CCzrnsLXgoFY/h/tu6XxYzuJQQ2utC39fx8NdtpIwt
	 rq4lY0nq0Pf3DZ8B0DGekRiejtc6/g7URJaGz4im8DYSGOLSejwQcM1/irCX++hboPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117730;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=WVFcmYGAAKOUD/GLx5oGIHt1sfn2T9eROV/ocu7eXuk=;
	b=jYq+dxzPaWXZ/rsd/DdZDuUiegoGccvKIZHeSP3otWIatJs0kWhwfoAPQWz0RxITGvTb
	 AXPeJUuFaOTJRN4SWKol7MULsZpcOSZ/Okb8wUHTX90q1t6Creh9IQQp0krr+fq5pacG6
	 HfyFsN1MUj8kTAcd3CWfj/OHngGY98PxIX6xYEElwq6+VnTiDT12yv5WZXhl9gO05zUpL
	 zg9gexjx7q4ijie7GtSrPFBVHyXw/WHUyjulc7FOA5BB40DnvAi7u8dbssJXv4hRKaB0x
	 K2P1pOPqEi1NUPFVO/18T4/7x2jz9M162XUn/+9zJAzGFjQOOl1eVlXfn1k1GV2OH8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="Mw4Rsa/w";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 762DE606A325;
	Tue,  1 Dec 2026 09:35:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 762DE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Mw4Rsa/w
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 6D4B9201B44;
	Tue, 01 Dec 2026 10:35:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796117727;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WVFcmYGAAKOUD/GLx5oGIHt1sfn2T9eROV/ocu7eXuk=;
	b=Mw4Rsa/wvzicmdTSyyO2UzKJQCjOPBTyv3cbFn41hVogEEwlg4tpIatqMS4pDDqxcadm0l
	QuovS+HUqLYKScKj7fLZb9QQ2LGKikS+gJ1/IyC/DtMufKcg4Jj4QFj0UCoFw7fP5ugG1X
	WmNcWvZAKgu4k+qBeXE8w6AUgOWFFFw43o1FMVnaWZa5Pg0asZm9FEoFsDg+RBj1TwIkup
	GK17RyOEjiexHQulNOdbDY8hZgLgkHNkFYv+EPqZFiqs6/wD2AFo3WzrLbUvlGupaUaGyH
	fGrgwCHMvhVmyIiUIeJ1qdqXZPhY8H4DnCNib8RBNxlr+EAGjjwYHuBFA73uUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796117727;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WVFcmYGAAKOUD/GLx5oGIHt1sfn2T9eROV/ocu7eXuk=;
	b=cI6l3LC43fN9ZQlmh4RHhpB6lOJjruskeIrXcRdHa8JPC6FwvLaa7DDspn8Rn47TMxbRHK
	5PERB2/dEVXh22eocCXiFPQ2FZhpFuJXZtDuP4mMqvSi4CrESdqFr3L6YMCfspdfkTXUB7
	wIff0cr4/ophO6otuntI/xM614w2EOjsYPQC4DUqfI3k+sAUdG2sNvoEnhY/J2IpfZtyAS
	lFlInJRNmCgaJCTTaQem3Rg09dGesefIfVbOfMyGa9kCH9ZAiDGelekB0sajbvEfVIWvg6
	vtTFso58swEsAspq44UfPlLt3AkSdDzcpBSpfKZHYJbspaaT4sQ4Gkks260c/g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796117727; a=rsa-sha256;
	cv=none;
	b=SqeVlprvAe95edQoPu58mpxIRBZj4K5Hm+nEFATZt2lwgSkDIypiXwmlVkH8etLRHgPBsf
	FOhiyNMYIGJx2Od6J8slNRPtHLw8dH9Nn1IP66vRkuQpK4oHaJxTiha7vSLNc1yPchNZBe
	K61dGeCVoZsXlD+Ikv9FTUcRkIK2o0KTWUAstaOip92an/wSaUQKVMemGNETsoFTSE5gfm
	lU/BDSnAe5zYW7IteubN0zv201z9yZRrtrb9Jv8U2lqntrHRnb8IHQQlqa5xUMzIcEvY2N
	RDbrSfsGoSFFQg3yKrfMlYjeG7fC6eR66+3qyb+qYGI7umAp3UfQrljTgBQnmg==
Message-ID: <2207b7c56435ea79eef57fb2b2152cd5cbbabf3e.camel@pengutronix.de>
Subject: Re: [PATCH v8 6/9] phy: rockchip-samsung-dcphy: Name the
 transmitter helpers and ops
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Jason Yang <jason98166@gmail.com>, Vinod Koul <vkoul@kernel.org>, Neil
 Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam
 <mani@kernel.org>, Rob Herring	 <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley	 <conor+dt@kernel.org>, Heiko Stuebner
 <heiko@sntech.de>, Guochun Huang	 <hero.huang@rock-chips.com>
Cc: Michael Riesch <michael.riesch@collabora.com>, Sebastian Reichel	
 <sebastian.reichel@collabora.com>, Bryan O'Donoghue
 <bryan.odonoghue@linaro.org>,  Quentin Schulz <quentin.schulz@cherry.de>,
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Date: Tue, 01 Dec 2026 10:35:27 +0100
In-Reply-To: <20261127-dcphy-rx-v1-v8-6-9ddfef99221d@gmail.com>
References: <20261127-dcphy-rx-v1-v8-0-9ddfef99221d@gmail.com>
	 <20261127-dcphy-rx-v1-v8-6-9ddfef99221d@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fr, 2026-11-27 at 15:47 +0800, Jason Yang wrote:
> The block is a combo PHY: it exposes a transmitter and a receiver, and a
> later change registers one struct phy for each. Prepare for that. Give
> every helper that programs the master lanes a tx_ prefix, and move the
> phy pointer, the lane count, the master reset and the PLL state, which
> only the transmitter uses, into a struct samsung_mipi_phy that the
> receiver can have one of too.
>=20
> Name the phy_ops and its callbacks after the transmitter as well, so
> that the receiver can bring its own rather than share these.
>=20
> No functional change intended.
>=20
> Signed-off-by: Jason Yang <jason98166@gmail.com>
> Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
> Tested-by: Quentin Schulz <quentin.schulz@cherry.de> # RK3588 Tiger CSI1 =
2-lane IMX219, CSI0 2-lane OV5675+DSI
> ---
>  drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c | 193 ++++++++++++----=
------
>  1 file changed, 103 insertions(+), 90 deletions(-)
>=20
> diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/=
phy/rockchip/phy-rockchip-samsung-dcphy.c
> index d6acc3e2d448..7a62db810d4b 100644
> --- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
> +++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
[...]
> @@ -1596,9 +1608,9 @@ static int samsung_mipi_dcphy_probe(struct platform=
_device *pdev)
>  	if (IS_ERR(samsung->pclk))
>  		return dev_err_probe(dev, PTR_ERR(samsung->pclk), "Failed to get pclk\=
n");
> =20
> -	samsung->m_phy_rst =3D devm_reset_control_get(dev, "m_phy");
> -	if (IS_ERR(samsung->m_phy_rst))
> -		return dev_err_probe(dev, PTR_ERR(samsung->m_phy_rst),
> +	samsung->tx.phy_rst =3D devm_reset_control_get(dev, "m_phy");

Please don't use devm_reset_control_get() anymore. Use
devm_reset_control_get_exclusive() directly.

regards
Philipp
