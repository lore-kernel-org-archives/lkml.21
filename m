Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798731937;
	b=bzKrFUUuLvK7gRoBTNBjgAEw5zAfTobJzZIz6/a0Uolf1G6N8WrnNYz9qfyvXt54KjQi
	 WHAGTAgxp66//eHqKtK3+9NBKKxvWV/3m/6oUb22t3Ts76AiPr7Plr8Z7yZ7rjOp0UXnV
	 v+0FFWqIRXVbhaqI3xsRvZFxc5oisJ+zzN+py2NRF8EK4X57v/YD6rqYIKNjHLxPWo/L/
	 BW8NmYK1MbyZR/xGklP47raaGGqcJxtek2Vx/kUkYXIccgwbDOzuOYMauELxlfkaRqYOX
	 pjAtwO4c86D6t7rLK+Dsne9ZWh91m5kt63df8oM5+5JSjgjecFZv2r+L8Djjdi56qew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798731937;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=ZwCiSqgqlxptiCFXbTR2sPsvQzBPH5BIWJIpANlSnxg=;
	b=q3SGJK7WC8mcpreYCJFHj6gUEZ/D/VbilCMkyG0Qwq7Hs4kx9MfTD6vJAaSqtLFO/A6B
	 e0n56feraSXnDV73STXlH+qtX+wDkiy9tv8YS0k2ZVctincos9lk0SiajUHB1GMVSdrVQ
	 zNywkribwMonw9civV+mTNUIZvzuuNhBp+OeY/731ujnKTpRgmw/2piEcjbbopjB5gET1
	 defhGTxLLzfCz2EIj6v3OthzQoE7X5r4BL1xmF9ibFbzQjjUG+VxfR89Vs3hQEPyYp3gP
	 1N0hhKe4hLy8Cp+q9gAGrW0TXdrbBE2wm3dTwCfas0aGdzhLltV3OpCPoSXc8qtTmnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=CzuX6nBc;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7912F606A31F;
	Thu, 31 Dec 2026 15:45:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7912F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=CzuX6nBc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=ZwCiSqgqlxptiCFXbTR2sPsvQzBPH5BIWJIpANlSnxg=; b=CzuX6nBcw2I5YSDPbfzOPqUqin
	NmJMAsG3W/xsWiDe3HtqnTZrZqDZhDJMPa0SiAp4Gj1PwVl0lKzH8vGBweSbuVNIHxf6HChV3YMCu
	TG3rLCyuxesBttuzplUydKmjs2QM9Kog1BOYMNbR4axmvVH5zYxLmhczfuEXllM67cyU=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xjIKu-007k1B-Pf; Thu, 31 Dec 2026 16:45:04 +0100
Date: Thu, 31 Dec 2026 16:45:04 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Peter Yin <peteryin.openbmc@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Tan Siewert <tan.siewert@9elements.com>,
	Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] ARM: dts: aspeed: baliisland: add Facebook
 Baliisland BMC
Message-ID: <c650bef6-7eb7-452e-bf89-4ddcc40de6b5@lunn.ch>
References: <20261231141254.3381544-1-peteryin.openbmc@gmail.com>
 <20261231141254.3381544-3-peteryin.openbmc@gmail.com>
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
In-Reply-To: <20261231141254.3381544-3-peteryin.openbmc@gmail.com>

On Thu, Dec 31, 2026 at 10:12:54PM +0800, Peter Yin wrote:
> Add initial device tree for Meta (Facebook) Baliisland BMC based on
> ASPEED AST2600, including I2C topology, GPIO expanders, IPMI SSIF,
> MCTP over I2C, fan board, PDB, and linking board devices.
> 
> mac0 uses phy-mode = "rgmii-rxid" because U-Boot configures the
> AST2600 MAC1 TX clock delay in SCU340 and ftgmac100 does not override
> it, so only the RX internal delay is enabled on the RTL8211F PHY to
> avoid double TX delay.

It does not matter what the bootloader does. DT describes
hardware. Does the PCB have delays?

https://elixir.bootlin.com/linux/v6.15/source/Documentation/devicetree/bindings/net/ethernet-controller.yaml#L287

From what i understand, OpenBMC have sorted out this mess if you use
their version of uboot.

	Andrew
