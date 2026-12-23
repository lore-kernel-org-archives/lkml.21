Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022070;
	b=O4s4i//vlzAybswUZ4EVZcYBPp/NHZQMAEqMqG2Y+8hWcouiV0Zz7Y4bZKFYMRnx3lmW
	 FOcYX45T77ojUvW9Sjw2EzrFnjatytVzvcb5fWFKTL7NHMOUOoAfhlpBTG3GeGBlDH7FP
	 VYJjIsC5nlcZAEULY8VsmV2P5nI+krNy6PaKxK3h7cMAu69RO76c7znvLGuM4qFyVsd31
	 Yi8h1VwspO46PeAaY/RmUWuELllEmceSn1Eh5p5sHWHi/FZz1WspruQTDvmbviXOB2TTC
	 nsCUGmmeq2/vovq79uSnWz93sGK21w/QUoMxNVQzEmlKqle0n/DCdh/yr8L9yTnsKZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022070;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=erUPD46ho4flBT7w4yFcele4eGqH0CwlRc9SZPsWtz0=;
	b=HC8B2A60wOvuSiq7yNgVIuIYJyvSYRh4Agks5rzJoGuyZswjYVrAFk5J9ODsNt45+LWJ
	 ZWDE0YzgTNO6pGRipGLJju4W+t/lrC6QygVIhjFW+D06ZCerwuXWAMVBv4MO4wbyVytIa
	 63GqVQ51dC41en1Ymw/3zTFBBS4X13th4JlLehAxI45fi5DRcgFvlQT7JGmTotENoWoXp
	 GYYPAaSfH7WDm3oIZ67j6gX9GsZ9oyVy6KE+yTHEqdNRR4BUZvjnheiRs5/KKJ1kryFIF
	 zh3trCyyKejwRSLGLpe2sm9Skg5FPGhMabnsflyvsC5BvfIHBjBfeFYgsD78CJNfTmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BgnfYQU6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34391606A31A;
	Wed, 23 Dec 2026 10:34:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BgnfYQU6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60ECA1F000DA;
	Wed, 23 Dec 2026 10:34:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798022070;
	bh=erUPD46ho4flBT7w4yFcele4eGqH0CwlRc9SZPsWtz0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BgnfYQU6abYnvS1IkcJnmFEJmIDdeMDhyqhgOBjgS4KmtIU48nMSgIfhTJjqkr2+C
	 RjVj1AO6Oy4h9GTdSyn34IoCluROoKQjPhZsSQifijnX88+8nWCCJjen713SRDN1E1
	 Nrj0gxEJS6tvZkrAdqV4AQp6PL1zi3KyfLrGwUBVXSP3tI3CscX3RR4UQ4VvkCXIzW
	 eCaHsDmp0WPB4px+2/mlRtZP1Ugc34WM41tLzZB9Sw6TxmfHLb2KQEvqPGD//Ea278
	 9gF0vXPhxkMaiUE5+PPq+DwFCQHRXpn2QZbPprFZfJsIH6TRyFblw59LweK70mF6Wc
	 A9FTiTWgNd8RA==
Date: Wed, 23 Dec 2026 16:04:17 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Emil Renner Berthing <kernel@esmil.dk>, 
	Hal Feng <hal.feng@starfivetech.com>, Dominique Belhachemi <db@domibel.de>, 
	Andy Yan <andyshrk@163.com>, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-riscv@lists.infradead.org, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Icenowy Zheng <zhengxingda@iscas.ac.cn>, 
	Chaoyi Chen <chaoyi.chen@rock-chips.com>, Joshua Peisach <jpeisach@ubuntu.com>, 
	Byron Stanoszek <gandalf@winds.org>, OOHehir <oo.hehir@gmail.com>
Subject: Re: [PATCH v8 2/5] phy: Add common Innosilicon HDMI PHY helpers
Message-ID: <ayujdMowd3Knmtrf@debian>
References: <20261124-jh7110-inno-hdmi-phy-v8-0-5e3008122cba@samsung.com>
 <CGME20261124095556eucas1p13d3736e03b086733d417c7f4eafc6953@eucas1p1.samsung.com>
 <20261124-jh7110-inno-hdmi-phy-v8-2-5e3008122cba@samsung.com>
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
In-Reply-To: <20261124-jh7110-inno-hdmi-phy-v8-2-5e3008122cba@samsung.com>

On Tue, Nov 24, 2026 at 10:53:59AM +0100, Michal Wilczynski wrote:
> The Innosilicon HDMI PHY IP is used by several SoCs. They differ in
> where the PHY register block sits in the register space and in which
> pixel clocks they support, but the pre-PLL programming sequence and the
> layout of its registers are the same.
> 
> Add a small library holding that shared part: the pre-PLL configuration
> table format, a lookup, clk_ops determine_rate and recalc_rate helpers,
> and the pre-PLL register programming. Callers pass a regmap, a register
> offset for the PHY block, and their own pixel clock table and its
> size.
> 
> No driver uses it yet; the users are converted separately.
> 
> Reviewed-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
> Reviewed-by: Joshua Peisach <jpeisach@ubuntu.com>
> Reviewed-by: Heiko Stuebner <heiko@sntech.de>
> Tested-by: Byron Stanoszek <gandalf@winds.org>
> Tested-by: OOHehir <oo.hehir@gmail.com>
> Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
