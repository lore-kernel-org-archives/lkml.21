Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797703325;
	b=JDURAyUTi7/X9JqE1y5/9cQ1+isB/QsRRGyYEZkRV1Pz9H7UbdV6Q1zfxmBhBz3STXRu
	 K68Pd139tRPfyFJTH9XzUTAW6W988+iVIU1VBpxLUU/EOWMYI0g2e0VV/6+N7IdGfEt8h
	 3AzreBUtKRX6jXN3F60zI56Xo2nawl1mPPZsaoIpcJyL0nWl504lEAw+2IJOFAJQRq7ZY
	 a631Ms5DaJKwbfDr4Ms5AYNxVzWLYCjJ7RZs2bAf/IbjFDWmtPW+RuALC9kDT+cgDi8fV
	 34Z6+YIf5Ot5/unUSN0YmqrXI+bqPVkdibjNpFcrlGG/UeJIf1guS6avHpYa4c6ifdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797703325;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=wb8t8oGuRUx7TiCe2t5LVN3NSp+Kr372z/Y0RYT8IAc=;
	b=sTzLpntOog0RYsD2yZMiFoVwZpexpq1QdqKxeBvLJhlhApcG2PIpToFIkgJAKYkZ/JNY
	 +7ayzLEbxvulLGM74iWwicSdP3TE8yR7GpbzRglcQB55rMQimuf31UsSuVeSJHryPeK6r
	 v06SZRrS95fQWmPqXpY0CMg9MZlUIqHLnjjWcUuiCPgLUi2/56RBlDUY1ir6CFITOuTol
	 WwNfOwMwoMEa8mc5NF92GpANPnaOFe8r08+9dq4GWDK1doITLV2BMm8jun1YNgyMMbzwQ
	 B/zPhJvtGfEQjSpGb18Iw744V04nUasZxT8A41AVKD6EIoTHiA4L6WjjthYSEy9GhgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=D0MlACbO;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DEAA606A32F;
	Sat, 19 Dec 2026 18:02:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DEAA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=D0MlACbO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=wb8t8oGuRUx7TiCe2t5LVN3NSp+Kr372z/Y0RYT8IAc=; b=D0MlACbOFs8DIY//7QolZ61bG/
	0auD8T9kiAG7vQ7vGHZJ85i8VcqJnXBUttxA9ZjFYsBO9icTpOPRAHJ59ZFJNy6H2QLxCeDD2rpGn
	apu2/uprF+5y+dPQHt4BOfc0Ou4KNtbagxTv6h357zYk3qSlBHBNVbw5RQHnmRJyKmBY=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xeykm-0066g1-0O; Sat, 19 Dec 2026 19:01:56 +0100
Date: Sat, 19 Dec 2026 19:01:55 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Arthur Saylor <me@asailor.org>
Cc: heiko@sntech.de, devicetree@vger.kernel.org, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, shawn.lin@rock-chips.com,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/3] arm64: dts: rockchip: Add NLnet XiGuaPi V3
Message-ID: <f8cd393d-9b80-466d-a212-f0661751381f@lunn.ch>
References: <010001a27e0e3481-db7b50b1-4620-4934-834c-39d8da0356c8-000000@email.amazonses.com>
 <010001a27e0f390c-6c2dc9a7-4d95-4924-8070-9c7b5219e1f5-000000@email.amazonses.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <010001a27e0f390c-6c2dc9a7-4d95-4924-8070-9c7b5219e1f5-000000@email.amazonses.com>

> +&gmac0 {>
> +	assigned-clocks = <&cru SCLK_GMAC0_RX_TX>, <&cru SCLK_GMAC0>;
> +	assigned-clock-parents = <&cru SCLK_GMAC0_RGMII_SPEED>;
> +	assigned-clock-rates = <0>, <125000000>;
> +	clock_in_out = "output";
> +	phy-handle = <&rgmii_phy0>;
> +	phy-mode = "rgmii-id";
> +	pinctrl-names = "default";
> +	pinctrl-0 = <&gmac0_miim
> +		     &gmac0_tx_bus2
> +		     &gmac0_rx_bus2
> +		     &gmac0_rgmii_clk
> +		     &gmac0_rgmii_bus>;
> +	status = "okay";
> +};
> +
> +&gmac1 {
> +	assigned-clocks = <&cru SCLK_GMAC1_RX_TX>, <&cru SCLK_GMAC1>;
> +	assigned-clock-parents = <&cru SCLK_GMAC1_RGMII_SPEED>;
> +	assigned-clock-rates = <0>, <125000000>;
> +	clock_in_out = "output";
> +	phy-handle = <&rgmii_phy1>;
> +	phy-mode = "rgmii-id";
> +	pinctrl-names = "default";
> +	pinctrl-0 = <&gmac1m1_miim
> +		     &gmac1m1_tx_bus2
> +		     &gmac1m1_rx_bus2
> +		     &gmac1m1_rgmii_clk
> +		     &gmac1m1_rgmii_bus>;
> +	status = "okay";
> +};

Wow, a rockchip device which gets RGMII delays correct.

> +&mdio0 {
> +	rgmii_phy0: ethernet-phy@1 {
> +		compatible = "ethernet-phy-ieee802.3-c22";
> +		reg = <0x1>;
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&eth_phy0_reset_pin>;
> +		reset-assert-us = <20000>;
> +		reset-deassert-us = <100000>;
> +		reset-gpios = <&gpio3 RK_PB7 GPIO_ACTIVE_LOW>;
> +	};
> +};
> +
> +&mdio1 {
> +	rgmii_phy1: ethernet-phy@1 {
> +		compatible = "ethernet-phy-ieee802.3-c22";
> +		reg = <0x1>;
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&eth_phy1_reset_pin>;
> +		reset-assert-us = <20000>;
> +		reset-deassert-us = <100000>;
> +		reset-gpios = <&gpio3 RK_PB0 GPIO_ACTIVE_LOW>;
> +	};
> +};

For these nodes only

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew
