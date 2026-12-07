Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674342;
	b=LT+EoSryv3xVNovlYffxKOqtb8D1QiwPbFjQEw5xJd2lXw/o/jTPpnxC3QsD4fQhR6Dk
	 s3GqwyyEaCMtVNzUfjYPfjWoEWw0PaSuQJ20vugn9Cp7FN7EuNtVmvwFnYufhA4hxwOzg
	 4Z/FX9r4r4qb8k0Rl2RluYzXrlIspTZ4caM+yt2slVSPsAMvNjxYsdt778OPtrRl8hDy3
	 u/OqA8TQ8rpmUfQfdgtwzQ0HVKN8XRNm/y2XLqTbIaE6UwW5wrpT1HIPz3cPnMEP5ULSU
	 yw9WgteQNMNx2N+GowVAmwaDPskrDvyrv3EyDgfPLFB1SeaCeawGxgl2tuKEeHuKtYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=a1iQhX312UeLL2cAl2/7MUI280uWxraz1RLBUxCrqj8=;
	b=z29zHRM+XQfDXYdDsBEbZkhoNLB8hMwvO1/iDbJHEek4n0wADsp2k92uubpeOSm/3MCt
	 etAWWLvPJIwx0gtJ5fBUKiILft1aijXVxL8tA+HqP1sb5NehM2YKbFlGL/aDf2xuHvIg9
	 uvdtHye8/dORx0m/zU/S/PKfFROJSIJGMH/ydUR22PwIyX7ZP7vK4Z0HmCL33otodZCG9
	 nxLDbTVAIumyjXU37RzpdDibNIaSI5SwtyJx/00ckoLxUUm76LDG/J3jJYE1htoP4Aeyd
	 QmbZD8PKgILuwvgfGOcP/3nVV8hP5vRJvIemaPOjGs7Jvjk1bjLpJ3uXjvR4hndh90g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="Z2o/aGJF";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDA64606A33A
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:12:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDA64606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Z2o/aGJF
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so34322785e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:12:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796674340; x=1797279140; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=a1iQhX312UeLL2cAl2/7MUI280uWxraz1RLBUxCrqj8=;
        b=Z2o/aGJFg+RDfnzn5eAZqvp0TVMdfGkHez9TSvBn4w/EByc/L9q/pI9PDeHX7sy1uI
         xiU1EucvCnA5vYkzCDB0PLM1VpfoCMdxeoduNdD96pGMsQz6vaQZq3a6QVVmjjXwqPDG
         mGXaveJscw8KRsdsvwmOVTEcLoiMoedL9yWH5/QY5l8Z0+YCDWu0+37JzkdRaTiv/89A
         tMV4k2K8X7kHcq2VqtWtKU961lJwTbRc9iIv8go+me0TQ2Q0t4bsJaCut03ZIqP+RQGr
         L7VKSwAafnS7n/3OiR+cD5g1IvOSmHb3PHzEyA4Ch3eFaRGEBVselBpmHhhtvG1/RrS5
         D6Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674340; x=1797279140;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a1iQhX312UeLL2cAl2/7MUI280uWxraz1RLBUxCrqj8=;
        b=wHihRCRHts7pJkFTbHeE66yQ5V6pV3vm58vCkV7/UzqlAVEoZYWfDP6FEFqUIK6/1k
         7j78DpR1aZFU1QxbqKG0Q9U/BH1ymBdBAF9eS1A8NnDmk4oDCkLadYUx5lwg5MvZzXgN
         keizvFzuVap2Ez0DiKLehH8LzOXpeq5PpEQaX5GIMKuBe/pU3ODlVwIMCZFb35DDEI4C
         dIT5rqhCmupIW33eh6LeXkpANMkydduD/EnySi+GySL6FKVlLVpUzvMh6wP2ji4llpw+
         IFN6vfl0RuZkNyxGTOKtXsE/Go+WqphsCsIKhCRf2RaITjyJo5GhzEUNvgWby2XtaQAI
         Fnuw==
X-Forwarded-Encrypted: i=1; AL+hErGnacTTekFhR2w2T66skRQW8uxC//ZgsvvMThxe5E6gNBkP96Qb97GpdExGBZItNc3D5wYygB4xn03xq7o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/QYQvSnV3qOxWbbRnraGbruCzzwN/dhYUZDIfHRDkY67hK5jZs
	7QuE7H74c7PTuhKygGHLQfw8Y74tjsbDxpfidnKQtzIK2m8Bfv+KhjHR2Gn3cu6yTCI=
X-Gm-Gg: AZFdTZfIP3WQKEvx++ckzMzFoJY0PBwn8Duw0e8AvXu/65by+50jbQqJ8moVmvg5wZr
	K+aJKVdEP/KolcxvnhVnhGVCdQ1eTohs/EC1iV/+704fnAI4y0lYcvVq49ZvviCnrZEyQKgje5I
	NVQYrjdR06Hco7k2lGwqZmnRpNgUy13l6RaVZ+swaYVjirjQidhrHd7frt8LK/Y+IurxULEBJGJ
	xG5e8wQz9h4MGNvC2AgV05S2JmRzrAFc93cx8EuWK4z8EB2ntXk/yhOelOJX5diWfWf2IpBm/VS
	JEE0D2+BypZ9KIeuimkqJ1rlFjuhp/5Hh1S9yeo1pllJTOhOW2aneOa0EtcQuWyxMPYRFKqHacr
	iDizVzSUREMdFxqatv3fm8NVVIX25yXd02PIY+QYtWqooVJOeds17Y5ogvqRSuIANge86bikSel
	SufY3LhExtbP8ep4UcKbIDVN4xDuFpBhkAnYZQ6sVEIkve8Lec3kqOTKaKW0PS2O8FWsHblzwxB
	WugC7Y6V/xpMdajMZAV9PT5r1lUBzuavZ2RVfIQtAyfxTrTAnrnMq3cbZemoH5GcrlsTEHDZS8d
	u566dLzJKHqC8cRQSNZ+CcZXsL0KfsBrlZH+Yg==
X-Received: by 2002:a05:600c:628b:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bbeb8dc56amr241499875e9.20.1796674340264;
        Mon, 07 Dec 2026 12:12:20 -0800 (PST)
Received: from [10.107.160.30] ([80.233.70.38])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c12652sm13030275e9.5.2026.12.07.12.12.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:12:19 -0800 (PST)
Message-ID: <b3fa802af9c1a18280f8855b92b236c71ea5b620.camel@linaro.org>
Subject: Re: [PATCH v2 6/7] arm64: dts: exynos: gs101-raven: add S6SY791
 touchscreen
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Lukas Timmermann <foss@timmermann.space>, Dmitry Torokhov	
 <dmitry.torokhov@gmail.com>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Andi
 Shyti	 <andi.shyti@kernel.org>, Peter Griffin <peter.griffin@linaro.org>,
 Tudor Ambarus <tudor.ambarus@linaro.org>, Alim Akhtar
 <alim.akhtar@samsung.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org
Date: Mon, 07 Dec 2026 20:12:19 +0000
In-Reply-To: <20261128-lat3st-google-raven-touch-upstream-v2-6-1be5c1029087@timmermann.space>
References: 
	<20261128-lat3st-google-raven-touch-upstream-v2-0-1be5c1029087@timmermann.space>
	 <20261128-lat3st-google-raven-touch-upstream-v2-6-1be5c1029087@timmermann.space>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10+b1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Lukas,

Thank you for your patch!

On Sat, 2026-11-28 at 14:51 +0100, Lukas Timmermann wrote:
> Configure USI11 as SPI controller and add the S6SY791 touchscreen with
> its supplies, reset and interrupt lines.
>=20
> The touch SPI bus can be muxed between the AP and the AOC coprocessor
> via TS_SPI_SEL (gpp26-1). Hog it low so the AP owns the bus.
>=20
> Signed-off-by: Lukas Timmermann <foss@timmermann.space>
> ---
> =C2=A0arch/arm64/boot/dts/exynos/google/gs101-raven.dts | 50 ++++++++++++=
+++++++++++
> =C2=A01 file changed, 50 insertions(+)
>=20
> diff --git a/arch/arm64/boot/dts/exynos/google/gs101-raven.dts b/arch/arm=
64/boot/dts/exynos/google/gs101-raven.dts
> index 7c4273796a22..02b19e39055a 100644
> --- a/arch/arm64/boot/dts/exynos/google/gs101-raven.dts
> +++ b/arch/arm64/boot/dts/exynos/google/gs101-raven.dts
> @@ -47,3 +47,53 @@ &framebuffer0 {
> =C2=A0
> =C2=A0	status =3D "okay";
> =C2=A0};
> +
> +&gpp26 {
> +	/* TS_SPI_SEL: low =3D AP owns the touch SPI bus, high =3D AOC */
> +	ts-spi-sel-hog {
> +		gpio-hog;
> +		gpios =3D <1 GPIO_ACTIVE_HIGH>;
> +		output-low;
> +		line-name =3D "ts-spi-sel";
> +	};
> +};
> +
> +&pinctrl_gpio_alive {
> +	ts_irq: ts-irq-pins {
> +		samsung,pins =3D "gpa9-0";
> +		samsung,pin-function =3D <GS101_PIN_FUNC_EINT>;
> +		samsung,pin-pud =3D <GS101_PIN_PULL_NONE>;
> +		samsung,pin-drv =3D <GS101_PIN_DRV_2_5_MA>;
> +	};
> +};
> +
> +&spi_11 {
> +	cs-gpios =3D <&gpp23 3 GPIO_ACTIVE_LOW>;
> +	num-cs =3D <1>;
> +	pinctrl-0 =3D <&spi11_bus &spi11_cs>;
> +	pinctrl-names =3D "default";
> +	status =3D "okay";
> +
> +	touchscreen@0 {
> +		compatible =3D "samsung,s6sy791";
> +		reg =3D <0>;
> +		spi-max-frequency =3D <10000000>;
> +		spi-cpol;
> +		spi-cpha;
> +
> +		interrupt-parent =3D <&gpa9>;
> +		interrupts =3D <0 IRQ_TYPE_LEVEL_LOW>;

I haven't looked at this in-depth, but noticed this one:
All pixel DTS files use interrupts-extended. Could you please
keep that style.

Cheers,
Andre'

=20
> +		pinctrl-0 =3D <&ts_irq>;
> +		pinctrl-names =3D "default";
> +
> +		reset-gpios =3D <&gpp26 0 GPIO_ACTIVE_LOW>;
> +
> +		vdd-supply =3D <&s2mpg10_ldo25m>;
> +		avdd-supply =3D <&s2mpg10_ldo26m>;
> +	};
> +};
> +
> +&usi11 {
> +	samsung,mode =3D <USI_MODE_SPI>;
> +	status =3D "okay";
> +};
