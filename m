Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100956;
	b=TMu/1DB+i1XtQyR3x6axLAOZv+tS/X5yvaqRF2Yd0vLW4MfgHkdjdJtWyCvan6kKOPUC
	 hdwtkhcCEAFZjXP97tGai1NNQxFFl544YBwM2kKRVByBW2DRMwjG2EW9pv6nyPGegP/PO
	 zOkCVCym69Na5ucOkM7e8gHk44xtG/FHkNYfULSdC26coyzaPpcA3fpU7Hei46KlH8OTf
	 tZi+taQ+YsyMpWo3QwoWJjR+XCu48I+WviDyr+3ZYBSvnA+i7+MM2PMyTT86QbUkBKKIX
	 fIRdY1xe2UiAnUFvzF2tLt1ILNaoMrfWXZFLYvU8oLDupt81J/ecp+l2B8Lbe9m8gIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100956;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=SvmFomuUNs5cZE1yvlWskDvVkmxKIDPFqbsTgEL4PHU=;
	b=eokxissfW94GUmb9ej8+0q5r0z6SF082BtTTLsUSGl1GVlD9JZAg3YrOMBp56npCtAi6
	 u5A9ef1xrOToPTdbbxO6ypufQi8zfEhmCRAeBj8g6OUu3j6rjElUijfjv9OChDxD6cXkM
	 yd8Wl7/js0iKotUtbvI2qYXj00LpT+1/YiKaoADDIKJdUXLGPm7mAFLXz9GDQLo7nqJVn
	 Gx21trYsl9mN+gWHvILSCbaQlbzVP8YjjJdSMEdruMro2c4cc3BevYyT0vkw9VKJdEvjV
	 0pK4YclABvWqpjHnROmAW/wfy0ZXUvCIQXIaV7O+6pvcgQjez7dW6IvzSBLBlO3qjfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BaypxDx0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ECFD606A33C;
	Thu, 24 Dec 2026 08:29:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BaypxDx0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D3B31F000D9;
	Thu, 24 Dec 2026 08:29:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798100956;
	bh=SvmFomuUNs5cZE1yvlWskDvVkmxKIDPFqbsTgEL4PHU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BaypxDx0I0nhjTijnItH5bFcSygLz7YElp49sbV+kZLPyBLhTYDSJbguJO+9PX5DU
	 KICbHpF8483tP8zRcgtM/g0cEfNWwZUeDlPG/1PDbp9OTRw7mJ29JMzCGRmD2XBs4a
	 ePUVY1w6P82AbRgL3V+qnDUgaK7x71YRGE8x6NcF3EK/qH0+K/ubktyoKN9W06aunx
	 nxCza7jEcg48Vu5YI6XvAUdErRA1VgbZEZwBxWEIiVueCgF+OvtJJ2RzknNvmE/Prl
	 Y0hZULNerJoNndkHK5rN5PCyhyXGwm1RuHKFH8lftsQJo4Zsb9Ysi+f4Xs9lsW2eBP
	 mID77cRLDQv3Q==
Date: Thu, 24 Dec 2026 13:59:05 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: =?utf-8?B?5qWK5pm65oiQ?= <jason98166@gmail.com>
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
Message-ID: <ayzXPgvd-Vvy4P5V@debian>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-8-fad1cfe7f536@gmail.com>
 <ayv7V6zJ4fMbToWq@debian>
 <CAPwA33+ejvFMgDmzwk3+4hZELTry6SxqTePT=4GWQeYn_if15g@mail.gmail.com>
 <ayzJz1ROTuDeNhDG@debian>
 <CAPwA33Lvf=1S_5r6J0fa5XBi6oZDsbcxmUd8REcJnMk_2Wt12w@mail.gmail.com>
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
In-Reply-To: <CAPwA33Lvf=1S_5r6J0fa5XBi6oZDsbcxmUd8REcJnMk_2Wt12w@mail.gmail.com>

On Thu, Dec 24, 2026 at 04:02:23PM +0800, 楊智成 wrote:
> Hi Mani,
> 
> On Thu, Dec 24, 2026 at 01:00:44PM +0530, Manivannan Sadhasivam wrote:
> > 'legacy' doesn't give context about 'legacy DT'. So use 'legacy_dt_phy_type'
> > maybe?
> 
> But the flag is only set when the legacy cell does not match phy-type.

Ah, I read it otherwise.

> The existing DTs with the legacy cell PHY_TYPE_DPHY do not set it, so
> "mismatch" seems worth keeping?
> 

But 'mismatch' doesn't convey why the mismatch has occured. How about
'legacy_phys_mismatch' or 'legacy_dt_phys_mismatch'? Here, 'phys' represents the
DT 'phys' property.

- Mani

-- 
மணிவண்ணன் சதாசிவம்
