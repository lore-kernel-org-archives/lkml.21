Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043677;
	b=4YoRokeXngokD4tVotzi3J4cZgtFReoEiniP5KksVSch77F0V23kNadL4sO4DSHWFjyK
	 5j7Bp5qf1N5YFFtA/HzVsSLNFgJwJF6vqMC75dGibNTMUNCROyrxYpeTTKEzkZoyfrhkh
	 OfyKUrF8lmy8oILzOLVbZrHnD8EwiVzC1dzdTebivAYhSWG3SdeFgdP90VvAITOX2A9Ez
	 wkKVnTtuYyL0ZIbojmjBb+F7iu/eYBDik8rt0GGdsIeTCHnHpitoWSzOJSyLg+0aRqC2I
	 9eDNcuN+kKzC4kGT46Sy37dCtWIVxLrKHuGDeHY/21JyCFwHVo98SRWoizRGnxMdyBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043677;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=QS7ZGWxpCkM8UIgYQxDlUIhnVnaER17IkVVMqFJ2rzc=;
	b=GbemIXDQeYVjBN1miUliq5kUIReFHNvE9Glif9t877K3k4od2aGgTlAcXvRQzjNgmo3P
	 WGYcQUrp7I4aKVqzP4VrWIRQb6QmINbKyVbRen8ZcwTW2d1BmXbN6JsYsH9JJixtHAr1J
	 taF53gxHeheKVsAorjJL8langXG2m1VTkyuurt7+L9UvdBFCAXx3dvwEBgZqXeOtss4S5
	 XhEZxDJowu/A59YDXx0QhUyDpFc9E3XrS0SN4Yk/Q90TBuzA1lWZo8FMT0dWTxJVptF7d
	 M2izKRmDLbiMEsH8mhVVWJiiy+6miSb2REI0Q39kUuJU0VV1BnUv2UxF9N5SSDQ8dug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=am79lMMf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D6DA606A31F;
	Wed, 23 Dec 2026 16:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=am79lMMf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E40C1F000D9;
	Wed, 23 Dec 2026 16:34:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798043677;
	bh=QS7ZGWxpCkM8UIgYQxDlUIhnVnaER17IkVVMqFJ2rzc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=am79lMMfN3jlrsSh+07Z4zqKIeC4lO6Gr7RnFxvN8JlIcaA5/X/vzpfKuo0rgfDXd
	 4nMXetVkHx8ap/y9tqzSKflbUH6Ed0FRzxZOSpRp++bGLdv944rti3yTpw5uQZlfal
	 QSjIztcP8ORoGItryO8dvEeBUGBSRdPlSimkbeiZONvFJsK2JiJiCnXOl3m/VTr7VN
	 YGbhnSlBzIVDKu09ncwgSWcu4NgVKJW+RbNkrBBOlZfT+OH2AfsS3f/DfRtbUasPof
	 jbjhrm3CSoDQjnfheONzJdkMSZdba0VavgnsgAsU1MSCSVPW7w+9SeleS1plCxV0qy
	 hDRuvS7hQ19ag==
Date: Wed, 23 Dec 2026 22:04:26 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Jason Yang <jason98166@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Guochun Huang <hero.huang@rock-chips.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Michael Riesch <michael.riesch@collabora.com>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
	Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v9 03/10] phy: rockchip-samsung-dcphy: Unwind power-on on
 PLL lock failure
Message-ID: <ayv3-EyqIq9V9c3s@debian>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-3-fad1cfe7f536@gmail.com>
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
In-Reply-To: <20261204-dcphy-rx-v1-v9-3-fad1cfe7f536@gmail.com>

On Fri, Dec 04, 2026 at 11:18:53AM +0800, Jason Yang wrote:
> samsung_mipi_dphy_power_on() returns on a PLL lock timeout with PLL_EN
> set and m_phy_rst still asserted, and the PHY core does not call
> power_off after a failed power_on.
> 
> Today the APB reset at the start of the next power_on cleans this up.
> 
> A later change moves that reset to runtime resume, so the leftover
> PLL_EN would stay set, and regmap_update_bits() would not even write
> it again.
> 
> Unwind the power-on before returning the error.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/linux-phy/sashiko-outbox-174059@kernel.org/
> Signed-off-by: Jason Yang <jason98166@gmail.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
