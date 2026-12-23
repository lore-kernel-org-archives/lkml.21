Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044542;
	b=5UzRmEBSQ/6x9mAfIaPEDhnYp4Acl+J28uSR1Nw93xhlDkKRCBQOE1Vcwff2kZbX45b1
	 naN3AJT5fdrxLJct20R9KqsSKcd58SQNBDfdD1XtN3dms++NOK/bRGcnvPMihL9ZEVzVq
	 iVLLuBR79sbs+GcFLgjTPPR0zgDBfP8agiLbDIe3hbxU2BE52WoqsG7rv0OsCJlKs3iKQ
	 fOhGyjni8WdeYDjbvdcoxjdgECZ6PAialVHAeqcRtUREUAb7Ww5Z65d8PZPLGM2zlVqFY
	 tPncYkavmfOUNAPGGeUK5vJxeAagINFBjeroAKSPr5bmTcRaTf0MQx82XmrFQ3cDdUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044542;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=oD7BOkfihRWTHvYwo2u4Nnkjegj/Gjlvjvz1cFm/o2I=;
	b=jPTZmtfJzfCI9uR0Zt21mL6wV2ZDio4lsiT2N7GJAKTjgF2JO6RrqsGP1JliFMhKiJeA
	 JSG5jqKuA06HmzHwhowK5HKwJdFleY2QAKF5QsmeqYChoKWK39yfGaUm/g5936DrGt4cZ
	 qVsw5GUt7j+I6kQLUVONxKBZQih2U5PX+Pgl0qhcRyLke/gqAACPIoLPHW8MPtM2Eh/Ux
	 yTf4ApEuaEd9Dt6dRjHhhPGaY5gtQzimTSzhJrVqdTwyVyUYG1Tu/SQYtRAieJ2nLlK/W
	 qoWIQ1Mlmd+bwZx/uGZW+8pjW5CVzFWWjMHNfMLPYgk81AsDg6r+0gxg3iLcDU4HMsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="g/hTduJn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3BB3606A31A;
	Wed, 23 Dec 2026 16:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g/hTduJn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 114591F000D9;
	Wed, 23 Dec 2026 16:48:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044542;
	bh=oD7BOkfihRWTHvYwo2u4Nnkjegj/Gjlvjvz1cFm/o2I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=g/hTduJnfFonwfSn+m7bJK2jYCASVB6l/oybH6N5udIf4lf4QYwxoFZmENIcTo32i
	 dLbyAEAEldJVb6k2uSRrRdIi/jjI7wK1x7DcpkwdLqj6JPoSsZcsrIFZ43gbldJ0OK
	 jAN2dh9Cmw7uOXzG/QlZiGDUpkAe2ynR6MotybX9B4nCRtmbOGE3L7bcWvkZwlsMvJ
	 nhT1KTPLrLMgYv+q7hx9b+9opakbfWtuxBpW5QnDzz3Rr6igPoBDt8ymRcVvZFydMa
	 pE476aS/q4XcQUeCbSvMUORneEPHh/u1Z/6Ns+m/dp9SWr8Y0uvNC3Ks/eIKq2dUef
	 hVWJKiIq2l1+g==
Date: Wed, 23 Dec 2026 22:18:52 +0530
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
Subject: Re: [PATCH v9 08/10] phy: rockchip-samsung-dcphy: Support the new
 phy-type and direction binding
Message-ID: <ayv7V6zJ4fMbToWq@debian>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-8-fad1cfe7f536@gmail.com>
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
In-Reply-To: <20261204-dcphy-rx-v1-v9-8-fad1cfe7f536@gmail.com>

On Fri, Dec 04, 2026 at 11:18:58AM +0800, Jason Yang wrote:
> The binding now selects the PHY with the cell and the mode of the block
> with the phy-type property of the provider. Read phy-type in probe,
> D-PHY by default.
> 
> of_xlate() returns the transmitter for PHY_DIRECTION_TX. The deprecated
> PHY_TYPE_DPHY and PHY_TYPE_CPHY select the transmitter as today, so
> existing DTs are unaffected.
> 
> A phy-type other than D-PHY or C-PHY fails probe. A deprecated cell
> value that does not match phy-type gets a warning, and the transmitter
> then refuses to power on, as in C-PHY mode today.
> 
> Signed-off-by: Jason Yang <jason98166@gmail.com>
> Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
> Tested-by: Quentin Schulz <quentin.schulz@cherry.de> # RK3588 Tiger CSI1 2-lane IMX219, CSI0 2-lane OV5675+DSI
> ---
>  drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c | 32 ++++++++++++++++++-----
>  1 file changed, 25 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
> index 7517cf4d4068..ee1c8f5219ae 100644
> --- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
> +++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
> @@ -309,6 +309,7 @@ struct samsung_mipi_dcphy {
>  	struct reset_control *grf_apb_rst;
>  	struct samsung_mipi_phy tx;
>  	u8 type;
> +	bool legacy_mismatch;

How about 'type_mismatch' or something more descriptive?

- Mani

-- 
மணிவண்ணன் சதாசிவம்
