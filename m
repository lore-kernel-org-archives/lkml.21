Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034821;
	b=NaEnTyPqW+tKbaW0IA7fXyQxeAWI87K2r4XUQlNOcg+goK62cQiLxbRRUc1hrnsi8XTA
	 jIgrxBfKL97JVs4S5kYsyQ5IC9LgQfgIFO/rrJkQvBBtvXhx08KMAWNSkyqOFBGjTX1fq
	 T+dzKitR1N+2Jz0O5v1JDGEa1KZroZTFIg5eRaPIE/oGMIFaMCdN4Ng5vFm2x9RJ8XbY+
	 zrfqfXozET6T+shsKwN4lMgxrkORYfZ4kKeoH1hM5P1ArM2L6D6tACfw7bWHHUHxbBfbv
	 Ieko/fXPCePLh1mxXpho+8Zhxt7/ndVAZjlgyNy7uNjQE6g7CAFZiRH+qzh4yx+BX3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034821;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=BWkYKC037fCUgosoGsg4lgjDQwgY17GJaaQmjABBOMo=;
	b=0OeuHQbwX2pnh+9RGwbPF83lTzgQE0akUg8GjlP2iXZPuAcBrTBFig2pcLs+6lEwgrq2
	 TPQg3T1eO0+/F/hTOz8NL+3U3biLdCidnBMxsptrwevUBCtGUpdPqgDZSjS75cS3J9JAZ
	 3cvEQRUKF1KD61ezo0uxWAAHY0t7yDyX7YDt4lETA4uDuSp1WphkoDeTArOuJ8m5WcT1H
	 gpV0FCsyPt5tlEUXtlL7jVtnsrKKwxy//rIXawVSFJTZ2Tf43oxAFsNcTJY7COI3HNae+
	 Y2BEkf3gtfYQWU7IxMMjPQBL2higatqb6Cs28dhFEy6wzkIwBJuMvX+c/Qi68Kr6PRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l5959Nf7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43836606A337;
	Wed, 23 Dec 2026 14:07:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l5959Nf7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D6A71F000D9;
	Wed, 23 Dec 2026 14:06:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798034821;
	bh=BWkYKC037fCUgosoGsg4lgjDQwgY17GJaaQmjABBOMo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=l5959Nf7QnMWn8GKkg3OHrDEvnCYoasPS4bwtJiDvcQZezh7WzyW/48SOMolXAPur
	 K4Q1Bz9b0UqxA27vgxBMDkGEH4E7KjbNz4KDoLPCW6Ruoh8DVXeR8PlNhHfcFgdc4V
	 ZuKZ5ToTTwmL7f8qMmsHLcp644FCdl48P7eQVJCyrZmh5ox3Itnl+BqFO8edXDsEZJ
	 Q/hFKjGtuhwFddgX9qJvNXy7thkAwjPVUijqPDYxeKMsGkYCIQGAsce1e5lLQyqOSW
	 j7Jy7aaCZ2GSiOXp6M5iKqtzLcGfl16Dzhp47jFqOhhYzWtPKlHL70V1NEOxwAq+Dk
	 b7e75BH/tLdbw==
Date: Wed, 23 Dec 2026 19:36:51 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Hongliang Yang <hongliang.yang@cixtech.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Gary Yang <Gary.Yang@cixtech.com>, 
	Fugang Duan <fugang.duan@cixtech.com>, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	cix-kernel-upstream@cixtech.com
Subject: Re: [PATCH v9 2/2] phy: cix: Add CIX Sky1 USB3 PHY driver
Message-ID: <ayvT_HXqKt7A2wDk@debian>
References: <20261130013200.2967788-1-hongliang.yang@cixtech.com>
 <20261130013200.2967788-3-hongliang.yang@cixtech.com>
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
In-Reply-To: <20261130013200.2967788-3-hongliang.yang@cixtech.com>

On Mon, Nov 30, 2026 at 09:32:00AM +0800, Hongliang Yang wrote:
> Add a driver for the Cadence SD0803 USB3 PHY integrated in the CIX
> Sky1 SoC. The driver enables the APB and reference clocks, releases the
> resets, programs the register sequence of the PHY, and exports a single
> PHY instance for the two lanes of the block. The PHY core reference
> counts phy_init() and phy_exit(), so the sequence is programmed once and
> the block stays powered while any of its consumers is active.
> 

When you place the clk,reset handling in the init/deinit callbacks, you cannot
control them from PHY consumer's PM callbacks. PHY consumers are supposed to
call only power_on/off callbacks from their PM callbacks, not init/deinit.
Latter is only called once during consumer probe/remove.

If that is not your concern, then leave it as-is.

> Signed-off-by: Hongliang Yang <hongliang.yang@cixtech.com>

Driver looks mostly good to me (just one comment inline). But you need to get
the binding reviewed first.

[...]

> +static int cix_u3phy_probe(struct platform_device *pdev)
> +{
> +	struct cix_u3phy *u3phy;
> +	struct device *dev = &pdev->dev;
> +	struct phy_provider *phy_provider;
> +	struct phy *phy;
> +
> +	u3phy = devm_kzalloc(dev, sizeof(*u3phy), GFP_KERNEL);
> +	if (!u3phy)
> +		return -ENOMEM;
> +	u3phy->dev = dev;
> +	u3phy->reset = devm_reset_control_get_exclusive(dev, "core");
> +	if (IS_ERR(u3phy->reset))
> +		return dev_err_probe(dev, PTR_ERR(u3phy->reset),
> +				     "failed to get core reset\n");
> +	u3phy->preset = devm_reset_control_get_exclusive(dev, "apb");
> +	if (IS_ERR(u3phy->preset))
> +		return dev_err_probe(dev, PTR_ERR(u3phy->preset),
> +				     "failed to get APB reset\n");
> +	u3phy->num_clks = devm_clk_bulk_get_all(dev, &u3phy->clks);
> +	if (u3phy->num_clks < 0)
> +		return dev_err_probe(dev, u3phy->num_clks,
> +				     "failed to get the PHY clocks\n");
> +	if (u3phy->num_clks != 2)
> +		return dev_err_probe(dev, -EINVAL, "expected 2 PHY clocks, got %d\n",
> +				     u3phy->num_clks);

Driver is not a DT validator, so please drop the 'u3phy->num_clks != 2)' check.

- Mani

-- 
மணிவண்ணன் சதாசிவம்
