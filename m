Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021555;
	b=Ofeo6bcEbCNlE0i2M7nwasPi4BgbIteUw5QkBAAkddsUjzQkpD6BiCTJByJBMHXo9WFn
	 aIsx9bvXlsWmnlnR/3I3fxQi7jMwNoegrBZDtfaNmNCyk1A4spZBHstUzvBabmB30qYwN
	 Dr8r7FIGg4WtL6+6UdCG7nKIh7dmTU/id2c5lAlfMNBDghfD57xHJeUEYctLvKm1RCT/e
	 kvjTLDsJJgXIhhEs77E64/e8BR+ATad5G3ls8weo9VkmwoVs0PpRDtvtHYPj6gBf/ZW0l
	 ReaD0ksLvg2U1ncKVOSL33834mHTB57N8HkBwu37iu+2yAluDjzm9+Hi+9PlGPjD7Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021555;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=z6J8NHkvGG9Zi7sDXTddJwwh+BM52w4nvD6bpeg9s9Y=;
	b=noGxzaxntCIsWEMGuw2UyTYqnqPzmqd+yV9VPx1vE7yYgSAioHc3DzmqnzZiHxkhBykY
	 bOr9o/BJ714dcu3TqmnqM1JVN9GhX/Kk10oCN+shuU0vaOHf1Uxl6MBkEpa4cdht0LKYL
	 KnlJIbRJmJWvVf1nQnGE6jNgizYUmxj3lv/pwfsVbdrCukd1YPYA6tgu8HfPi6qrlTKh9
	 unNLOPFoLTdMpK6UBrHEWaGBf0GOoQugJWbnt9ZXE2XlSQSLVPoc6/C70weEZayDQukfe
	 UjTKDu2EVMaIWOt9MNrTMH7UXIZ0WTGXSt8ZCTfcnFh7IfBLdQkDpZXMO6eqi4Xq0Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2IcKddG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 418A4606A31A;
	Wed, 23 Dec 2026 10:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2IcKddG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA3711F000D9;
	Wed, 23 Dec 2026 10:25:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798021555;
	bh=z6J8NHkvGG9Zi7sDXTddJwwh+BM52w4nvD6bpeg9s9Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=N2IcKddGdox6F0k1R4b2SZCo/pfemIbgX6XaI4D7G52VTLbMD3YQHkTjRleVaJY15
	 tVWb0oUPQX5ZiPl1BnC+cPVEO4XIryaX6lfOXTzb6LtdvDrnQVpYoewOgpSM6mYVe9
	 RUmQ7G9tBCCDpE6Z0v6uH81Kdaqe7Krp8tt/EAwVmQTvJdT98A+Y+8fFSiYLonOy9a
	 3N5zfdd9JtPWyCPPWZ1oElyuW3/Z+KUiQhUauuRX+US8+OyhzPy23P+hfcuRz1OT+y
	 oJxJgJGtg95F1/QS7I1vbR+T6ph1da1vEvlWKbgylYDjM8Okmt2ihbCXt5atdpIoG1
	 9gtxLrmqKkpqg==
Date: Wed, 23 Dec 2026 15:55:43 +0530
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
	Chaoyi Chen <chaoyi.chen@rock-chips.com>, Joshua Peisach <jpeisach@ubuntu.com>
Subject: Re: [PATCH v8 1/5] dt-bindings: phy: Add
 starfive,jh7110-inno-hdmi-phy
Message-ID: <ayuhkQ47LoynVR7D@debian>
References: <20261124-jh7110-inno-hdmi-phy-v8-0-5e3008122cba@samsung.com>
 <CGME20261124095555eucas1p1bf8a1e59f2197aafda6bc4f048384eec@eucas1p1.samsung.com>
 <20261124-jh7110-inno-hdmi-phy-v8-1-5e3008122cba@samsung.com>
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
In-Reply-To: <20261124-jh7110-inno-hdmi-phy-v8-1-5e3008122cba@samsung.com>

On Tue, Nov 24, 2026 at 10:53:58AM +0100, Michal Wilczynski wrote:
> Add the dt-binding for the StarFive JH7110 Innosilicon HDMI PHY.
> 
> This device is a child of the starfive,jh7110-hdmi-subsystem node. It
> functions as both a PHY provider for the controller and as a clock
> provider for the variable pixel clock (hdmi_pclk), which it generates
> from its refoclk.
> 

nit: s/refoclk/refclk

Acked-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
