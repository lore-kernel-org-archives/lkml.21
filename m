Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404840;
	b=DTXywXzM4/LXBSk7uq4s0LMAKTpHenZOIl6ESsNl1E1ObKjJl+jcaWWB2hKmEOQ70lH/
	 hCzam/5nGyhkNLU9J0w7i1Pe4mMllHuPWVb+oCiQvNZeJVGeLHwlSbpei330sVenEqHcP
	 rjEtlIJp5A/U9G1sykAvAi2VD1WbPnZ+2IIPKb+duMainKbnO4ytFWPYCzQXqEvUnt3y0
	 zQOOBtaevGTg1evgiisphgVTapkBF5tkjgAixBha+iYXHVy+KkqAB65ZUdjK6HOF6DmpL
	 poZO83Byrtulr4Qn1Evb+8qpiiWHXCgqx06TSFCeaLNDIGpPxnNPugdE4Cmw2PgeAUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404840;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Pyh1Av0xfmEJo6DPyPWxSjeOo5ExxRZMHpQ/B9iLSSM=;
	b=K4PsKMMJdsdggSBVGQPxBvRpHZtL3ITT3kJC0tP6L10PkQn6IlqEAU2WJXhVcSqeS/NZ
	 Ns05uSzwri4l0nKx2MQ+HDJ2NfvyV3sVOEQE1xiE3PxdeyUShAHWa+WgpydB2p/Cw2nZU
	 sA5sx8MA5jwuomNf6cd4eHuj8ArMZ0eIWHCfJc2UmGrVrn6QDamGU2DA1IS4QNP6rvOUv
	 6EFIcI6FzX+5dSMyXzUXfIwWsRYXVagy+w2N0IaWv8t19htmjuHxLPtJj7o8RP7/6ZWBL
	 vyXY/2VUf9PDY9gwojKUvi5p9m/LEM9CBpEqwt19SVCGOJ4wkS5JniXeGJBHa2ZMhjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=t3ddxxdP;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 14830606A32C;
	Fri,  4 Dec 2026 17:20:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14830606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=t3ddxxdP
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 7C88D14BF;
	Fri,  4 Dec 2026 09:20:36 -0800 (PST)
Received: from [192.168.178.24] (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id CFBEB3F86F;
	Fri,  4 Dec 2026 09:20:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796404839; bh=lovslbxzMpqx5BpRkM+4+pFJNvGFXJVT7qI489aODZY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=t3ddxxdPuTwp802F7x2iQ7r5sx9MwD9h5CHHHgyKigppJJBGf+lPUt/3TyyqB9zuI
	 f60qKUsvHspN1N2X0hyowVjZe3G1kUtvd0PQSmz6HzB6rlyeOX0P/YaMpZCNnx/gGf
	 qoRuU4Zuoh7BBt9dQ5mN99eZIY/jhy9Qkm0rn+3Y=
Message-ID: <a9a8e786-4b8b-4a6c-8f82-1afc0e126ec6@arm.com>
Date: Fri, 4 Dec 2026 18:20:36 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/2] arm64: dts: allwinner: sun55i-a523: add I2C0 and
 I2C1 pin groups
To: Mikhail Kalashnikov <iuncuim@gmail.com>, Chen-Yu Tsai <wens@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
References: <cover.1796399781.git.iuncuim@gmail.com>
 <8489f8669cee9778a6db7ada124ba9a6acdb9b94.1796399781.git.iuncuim@gmail.com>
Content-Language: en-GB
From: Andre Przywara <andre.przywara@arm.com>
In-Reply-To: <8489f8669cee9778a6db7ada124ba9a6acdb9b94.1796399781.git.iuncuim@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

On 12/4/26 17:01, Mikhail Kalashnikov wrote:
> Add the pin groups for the I2C0 (PH0/PH1) and I2C1 (PH2/PH3) controllers
> that are used on some A523 boards.
> 
> Assisted-by: OpenCode:DeepSeek-V4.1-Flash
> Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>

Looks the same as what I checked before against the manual, just with 
the bias and drive strength remove, so:

Reviewed-by: Andre Przywara <andre.przywara@arm.com>

Cheers,
Andre

> ---
>   arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi | 14 ++++++++++++++
>   1 file changed, 14 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
> index ced544154..eda571c8b 100644
> --- a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
> +++ b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
> @@ -156,6 +156,20 @@ pio: pinctrl@2000000 {
>   			interrupt-controller;
>   			#interrupt-cells = <3>;
>   
> +			/omit-if-no-ref/
> +			i2c0_pins: i2c0-pins {
> +				pins = "PH0", "PH1";
> +				function = "i2c0";
> +				allwinner,pinmux = <2>;
> +			};
> +
> +			/omit-if-no-ref/
> +			i2c1_pins: i2c1-pins {
> +				pins = "PH2", "PH3";
> +				function = "i2c1";
> +				allwinner,pinmux = <2>;
> +			};
> +
>   			/omit-if-no-ref/
>   			i2s2_pi_pins: i2s2-pi-pins {
>   				pins = "PI2", "PI3", "PI4", "PI5";

