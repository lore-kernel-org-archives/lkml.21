Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814134;
	b=uJ1amVtL4qT9ZYXGU6jWEG7Eo6NeR4iTXFYqVEfOWzNw9wbJvO7lS9NaAziD3DH+xrSz
	 YdISPVdl3Yd/TvuYohAQp7+O91oqMPCDQXOMS0KHrspujOel/3Ma4XOlF4zhccszTck4C
	 mGA8RKYK5lnZ5qKITfnpwnK+m9EWoslxWD4m8A8VG1Jo1Cuhuvz/LZBYphdEdL8Zbco4X
	 Tf0PUFt7u/A232df3TYc/xaGzNReKElIUlzCQONLFjxrwSb4Suh/r6SG7jGnbcRf/oDmc
	 2KQKfL40uKG6vMrx9W716RPAWxLDHNumfWVYSbboInquOIzoiUnYE8rEOEubrlFFDWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814134;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VE4fplxezRsvjCPuTN/GYl7AJmVj1MwEc18ViRR3HdA=;
	b=HkuzFhrzF2mRTXowBw3yIsRZ/V1GAcArKR6VC53zCcRnfaiBG85FaLJxd/lJWKx3CNvh
	 trbkCnq3IL8guzPnT6IEoQi6syR/f+TZmtJOtdRBDcylxVbE4l/QPQ+b98oQA5yVvtvkJ
	 rdhmXD1U2CoGoJQezqnrFDLbXYbIb3jep5eNDABEWziuWv5CJERBW359VO4ccOeaOgnWb
	 odDtcDgtDtaj4h46rx3zYHsPbPxvxve/WDYXWfjE8wbtkrWoLuXJu0v4aflxxWpSoX9pa
	 LOXw/9tFC+J2Kwm7bldiHpda5GHncUG33KRVXOhR1eAuUHJiRP8qmVndQryj/6SHZpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24930606A32D;
	Wed,  9 Dec 2026 11:02:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24930606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xbDq5-000000000KA-35cf;
	Wed, 09 Dec 2026 11:02:09 +0000
Date: Wed, 9 Dec 2026 11:01:56 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/3] arm64: dts: allwinner:
 sun60i-a733-orangepi-4-pro: Enable SPI0 NOR flash
Message-ID: <axk1JHtU1-m1AoXf@makrotopia.org>
References: <20261130031840.3709230-1-alastair@d-silva.org>
 <20261130031840.3709230-3-alastair@d-silva.org>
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
In-Reply-To: <20261130031840.3709230-3-alastair@d-silva.org>

Hi Alastair,

On Mon, Nov 30, 2026 at 02:18:39PM +1100, Alastair D'Silva wrote:
> +&pio {
> +	vcc-pc-supply = <&reg_bldo1>;
> +};
[...]
> +			reg_bldo1: bldo1 {
> +				regulator-name = "vcc-1v8-io";
[...]
> +		vcc-supply = <&reg_bldo1>;

as far as I can tell port C is not on BLDO1 on this board. The V1.3.2
schematic has BLDO1 (1.8 V) on the PE, PK and MCSI banks, and the
1.8 V rail of ports C and F on CLDO5. The vendor device tree agrees:
it uses BLDO1 for the camera pins (vind0, commented "vcc-pe",
"vcc-pk", "vcc-mcsi") and for PCIe 1.8 V and the I2C buses, and CLDO5
as the 1.8 V signalling supply of the SD card on port F
(vqmmc18sw-supply of sdc0).

Both rails are 1.8 V and always on, so the flash works either way
today, but the pin controller and the flash should name the rail that
actually feeds them:

	&pio {
		vcc-pc-supply = <&reg_cldo5>;
	};

	reg_cldo5: cldo5 {
		regulator-name = "vcc-1v8-pc-pf";
		regulator-min-microvolt = <1800000>;
		regulator-max-microvolt = <1800000>;
		regulator-always-on;
	};

with vcc-supply = <&reg_cldo5> on the flash node. The flash's own VCC
pin I have not traced; if your schematic shows it on another rail,
that one should go there instead.

Once the A733 DMA controller has a node, the SPI0 node can take
dmas = <&dma 23>, <&dma 23> (request line 23 in the vendor DMA map);
that is what our tree carries.

Thanks,
Daniel
