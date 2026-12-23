Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026747;
	b=XnGLKdNfPwqpDNFu/tnY+tNb01sGtMu2cOnFa5Dk1aHyTvB5okVy7eRFSnhOrwTmK3+U
	 wsdXB3HnOFck9uubZ0YaVPP71Oa4ZqItUFdMZe/zYF378aWjp2Tm6TCWeKWcDh0Li4vEy
	 Z1zMUjqyQfjUADzs9QlKQevZk7lxb1XL6QZdxRw5l8sGzdBPnKt0x45enji2+2rJkayA8
	 TG7+JK0MviSUQAQaIQPN7mu8lRjV9PsY3XWqlxQM2jDf0M3N5OcPjAnNH2L0+WgqSHryp
	 hy5gpsQ5W3qF5SCRiayF3RiUIU6OKiQ2tRVQJikYIn2hEP0i5FQdIGQoScHCx5274Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026747;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=OtdaxQX9QSnVAkUzMs5uH2EFqepDw+nZpnct+mtvobo=;
	b=epZ881uQpfkf/f1eF/WZbQZ8+jYBRdr98LlljpCW0pEwp+y5naMRljK1FzB78e48A5KJ
	 wo+zI8nvSENRM1mn0JisFszUw6wnDA8Kfe0sGP/zA39tXYJAqHsobcPBqCRiks5Ae2fQm
	 B//V2IbDUjl6aUFQPOsEjaenSDWFc65kw+s3O4wc8mjelt3IG9fnJJqOrReZahmZTdg9o
	 pSWgrkt8qasNyWQvpfosPUaHyGFC/Ufi0SaIjvj0P+1uxrvq+z6NsuwVcBvG4m5Y8zuSY
	 m0UgJ9XRt/PYLnLCW7+qde1yeJE4Wf50O2qYyiqW4InatGCBghbALwHIQlTlQPgrXjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AWfzO8TX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 293AF606A31A;
	Wed, 23 Dec 2026 11:52:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AWfzO8TX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8B2A1F000D9;
	Wed, 23 Dec 2026 11:52:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798026747;
	bh=OtdaxQX9QSnVAkUzMs5uH2EFqepDw+nZpnct+mtvobo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AWfzO8TXKCukmppXAs2REuOHKhVBarebj/cQXNpb/k8h58N4Gvdl521AVean1kZM8
	 iT80kNVFv4wwyqGVZVkH5lSaabIXMqIXko9MjR0kNmu7FAtCM4N3qig3CSn2ibkq8N
	 xxO6S6Qn2b0R64LHD7RZFQbtCDk894s9ShNZYkfu64AketNb5MTthNI8CBqzZFhg33
	 lmtckrZTXienWy62DeN1B1ElBcyH22VV17KQD2sakT6Xk5dI5BTonKOGFe9ElB18g4
	 KjfVhrSVA+1/b1Z7RQtGXjZYTvW3zk9kQ1pkwA56csyRH1/U9pWrANstNMZrH2zRaV
	 evDZ+yFOMHc2g==
Date: Wed, 23 Dec 2026 17:22:15 +0530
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
Subject: Re: [PATCH v8 5/5] MAINTAINERS: Add entries for the Innosilicon and
 JH7110 HDMI PHYs
Message-ID: <ayu1m6i3u7trLgmg@debian>
References: <20261124-jh7110-inno-hdmi-phy-v8-0-5e3008122cba@samsung.com>
 <CGME20261124095559eucas1p2b14a7a7741e5a14d56ac9262ab8a919d@eucas1p2.samsung.com>
 <20261124-jh7110-inno-hdmi-phy-v8-5-5e3008122cba@samsung.com>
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
In-Reply-To: <20261124-jh7110-inno-hdmi-phy-v8-5-5e3008122cba@samsung.com>

On Tue, Nov 24, 2026 at 10:54:02AM +0100, Michal Wilczynski wrote:

nit: Add 'PHY driver' at the end of the subject

> Add an entry for the common Innosilicon HDMI PHY library, which the
> Rockchip and StarFive Innosilicon HDMI PHY drivers share, so that
> changes to it reach the people who can test it.
> 
> Add an entry for the StarFive JH7110 HDMI PHY binding and driver, next
> to the other JH7110 PHY drivers.
> 
> Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
