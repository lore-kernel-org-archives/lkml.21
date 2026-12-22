Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797928355;
	b=qaysQq3zwyBjtp+Q7rkQJo7PnATIfrxMVRbTeQazFOk5hCib0Dn4Kv/UQzz03ynsPf3V
	 5ppEzddapmu9ZXgy/B7GzfV7bh7T9YcM+NIGRUZmU1X/mJlvCpVsI9pIBsU7xOeoWwuHW
	 7P7RcRSBbHFswceyb74xEsCX6OmtvXmvL6JFr5iDgaL1ATktsaBYoCW1Wu9vee2smxi7y
	 olbMyscn++ZkDQ+2bnM+bDIAqCs/gn0SyloPr50zQ9CBixO9uFy7cGa91z/HFrAqTYNLy
	 rlXFTwrYzfCbTxRHIiz13aw78iuuDdvXPZLJbLCZURHUMZXCVV/+BA831dYp4Z282pw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ty1gd2pGTeh+wwQ7HsBs6Otkkmpj7q4oW8pOvCsfpD4=;
	b=npHSq1BfYrDanSuunk3Ueb30/X/3w8bGYM+xZQTzN2QRkh6uAQag0siv94NZRcdT0Tru
	 7xG++dCAR4+aEGzdbvX/vkWbZNI6k5LtOTmSRMv68cPlJt3kY6zl1ZUwADpVGPq1XVEa4
	 tGoaK+tZ0WKDBN8N5qOfSKdLwU6j88DB+wBn6Bao6Ebgjn/G01g2P5J6nZz6fMliU/GEk
	 a4ul56ygONeguCOAPiqrpELVrIIUFtFZClVU+R9izcYeaDsF2c9KeMzMGgX9u1js52xMk
	 W0gWurTU9y2czjB6izJezaKjvlXid/XFpVoZfL+7yGl+XH4RSN1Mfkj8/VQZgK9sIrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zP6j1aET;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C630606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C630606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zP6j1aET
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38acbc73b74so973235eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 00:32:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797928353; cv=none;
        d=google.com; s=arc-20260327;
        b=Q7gJlQgqv0IKxpMUmPg5QsqK6aRB4QX8zFm7rmGqGxMkXs6WQeFvuKk9eOIaOvH+gi
         iT39myp84jH4EnVgCj/6k3didyonB5X9t0BOBowQek0Y16xMOxkZnYeG9v6IojrC02Rd
         FfwqQ/xMo4ploG3DRuZNs8e3XUijXRwv5ZJa4w/2UXqreqwvJjtC8cpZ3fmdpaq4Kyqt
         lOE3LnZIUV3PPNwEC+WpDWSx9GEhPAgKG/pbR5LT/bER6dxmnBuyMLbw5sia013OL0kY
         /NzaQDkeLfkT1YW+e1HWqMLjg95+OA6ZDPq1mezb0xWSL9b7/zjSVkGcBcumTBE/ghn+
         LnVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ty1gd2pGTeh+wwQ7HsBs6Otkkmpj7q4oW8pOvCsfpD4=;
        fh=UMzghMVEPiipKJw1uFuMhIrzTfeD/kOhMfo/Ee51nls=;
        b=OxEkbet+iEXHKZDM8WxWK4f64YdJgIZnDZ7Yygz2Wzx7YJfKdF0kxLQbqhdKxJYbTR
         7mTRgZmQPsDN8gkUYEIYMKzj/rntFJWtnEJaAl2cBDmZdeaIu6j1iVNz0b93QSMf/c0H
         QRQGKXV9rYnB1DyvFznYzx9+4l38jUngVYXwp41nUqejL3hiP9WjVKNtVVJjww6jWZhO
         aaQwylhwn1suTrpOH52jBFMrdBpYeVZHTbGXshffc7AqOsd/inCVCwYQlZ/16UA5Yjd1
         Dd4ULAIi/xofQKnqGfi/OT+v5mOPNMZI59CZtnj3kAozDd0kk4KSdbqCdKFSr+Wf6ONx
         ZkEw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797928353; x=1798533153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ty1gd2pGTeh+wwQ7HsBs6Otkkmpj7q4oW8pOvCsfpD4=;
        b=zP6j1aET4feWO7nIyo7WsSInLZ2c4fdGHBDoKT0LaVxANxcj8WHxDpZy2TvKShj/XE
         R012hF1Cg41ofq6J4ryVn8T8uaOhfjQYiBCu9tQJNEw7bi1luzW1TosMLW87ZVo6CzQe
         mZ3xniP6sLQxNgni94mMz+aqxQJk+Bg6ip4XyXSv9riDBEF9FR5m7tkIBr2TZvXIAT3l
         jm8LNO9xXk/wTvEoTQg6jhZCcH6GzwHcUpu7qnBpomoS+YbE2RkO3FnqKHKGaUgootpL
         EnNOef9+aMgorCoHn12X0U7TMOeGjUBut4iYA0VMQWvLQeNy2lS8lmsn+ILsctiCr+t2
         Wyag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797928353; x=1798533153;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ty1gd2pGTeh+wwQ7HsBs6Otkkmpj7q4oW8pOvCsfpD4=;
        b=wCYBM2B4H2uOFquOThOHbN5bgTmbkv0EmpNN1611PlHyuymJXXHL7pwoZj/favk5eV
         pQbDene/yu4hzgl2EjI37OTrztIdBJ0zuK/Q7DK6UCCffzLA+2QiTQrIp6vH8wkhNWWu
         C6ghK7p51H2YtJQOx56NCHPhjaUdpLZ9QEskMXhSBYkRm6RWQ2e7wERtnjTYXhx7Z1Lx
         hgdUUyvl9nPeTQ15hr602Cm3wJd6BAyhfLp6kfYpNyXyuS1ODFFQOWvfG04trur4S1tN
         dANJYY1+L+W+kXU1gRy0yakKMOV0EjadyCuvRj/BlyABXiS1hKfU0wTlMaZy+1zj7TQK
         sb2A==
X-Forwarded-Encrypted: i=1; AL+hErE2p1cpeSnNYOztKf+9Z32KGFxNDQP75mBgJdyCadA7wPZ1GafE6V7Emiz+L55XCIXmxGaawYfoS9ul8Dk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfiDMRh5B3coohie89nfOuiyRngeVpjjaviqC6fyLapZwrK232
	2aW3WcVleLJteaRIv6cd67j3pxerAzT9V3nZm1neci8oa0JS1g0cWQo1Ygrnm54cTZGpOLm1enF
	zbHgtB4t6lBYnOrkFWB2QmTeLBuf4PEo=
X-Gm-Gg: AZFdTZdObHXCh5o+8xsw/bsUMaENibP1Cy9+hTkcT2s0c2OCv3GInxGu+T9drrxQgvA
	u2YVnGSM6hC2vj1eivRf4V0Z5UUqSLq9qfDsEeNWPwYLn1f2EpPMQJgWeMg2M3gYS/uoBEOQBnD
	BlzF0Im/Phu64daKO2Fo+ty0qrAy5UM8+k1FYQzbBsICEOwHdlELNaDvACJKkfs3W4bWiGze1oH
	nPQGic3ffn9qG6vLOZICm00EgOzoKfxf4DSRY4tU9aRrwcw0xm1a1jpp53Sr7+QZ390cHIE1iMp
	EknDRhSN3sbcaSa6cBjUU60dYqToxZQBTi8zQZZZZjgU97rRQiZAmym98SqVC+/neDajv1x7dp8
	MsPc07d3Hq6eY+s3IZcDq27Ltvea+Fm2/HndC1OA82URdvJYxuzRUcobRWyfYNOX2wnKmYsgs/g
	Fbjv52Nq2DJnohj4gnJQsq7Iz7r9k4b/PuRLRo2+qtIwE9SRxNMgLV
X-Received: by 2002:a05:7300:4305:b0:38a:a118:b2bb with SMTP id
 5a478bee46e88-38b278ad987mr1944488eec.5.1797928353041; Tue, 22 Dec 2026
 00:32:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-lg-lh500wx1-panel-v2-0-6d3c57df97a5@gmail.com> <20261222-lg-lh500wx1-panel-v2-4-6d3c57df97a5@gmail.com>
In-Reply-To: <20261222-lg-lh500wx1-panel-v2-4-6d3c57df97a5@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Tue, 22 Dec 2026 10:32:21 +0200
X-Gm-Features: Aa3M54oSL2UXiH31XpQ4VEPVtikS9tcQBj1IFDtOLcZtDZvUIn3gg95fXNJIO2M
Message-ID: <CAPVz0n1Xw-FKr80W+5HoKrPe0bmwLKX07ZNaAi3-YGUwX1Nx8g@mail.gmail.com>
Subject: Re: [PATCH v2 4/4] ARM: tegra: roth: Add simple-framebuffer node
To: azkali.limited@gmail.com
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Thierry Reding <thierry.reding@gmail.com>, Sam Ravnborg <sam@ravnborg.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D0=BD, 21 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 19:5=
4 Alexandre Hamamdjian via B4 Relay
<devnull+azkali.limited.gmail.com@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
>
> Describe the bootloader-initialized 720x1280 a8r8g8b8 framebuffer at
> 0xace23000 with a matching no-map reserved-memory region, along with
> its display clocks, power domain, and panel supplies so simpledrm can
> keep the display active until tegra-drm takes over.
>
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
>  arch/arm/boot/dts/nvidia/tegra114-roth.dts | 33 ++++++++++++++++++++++++=
++++++
>  1 file changed, 33 insertions(+)
>
> diff --git a/arch/arm/boot/dts/nvidia/tegra114-roth.dts b/arch/arm/boot/d=
ts/nvidia/tegra114-roth.dts
> index dcae5bc66911..12ae1a658d42 100644
> --- a/arch/arm/boot/dts/nvidia/tegra114-roth.dts
> +++ b/arch/arm/boot/dts/nvidia/tegra114-roth.dts
> @@ -9,11 +9,33 @@ / {
>         compatible =3D "nvidia,roth", "nvidia,tegra114";
>
>         chosen {
> +               #address-cells =3D <1>;
> +               #size-cells =3D <1>;
> +               ranges;
> +
>                 /* SHIELD's bootloader's arguments need to be overridden =
*/
>                 bootargs =3D "console=3DttyS0,115200n8 console=3Dtty1 gpt=
 fbcon=3Drotate:1";
>                 /* SHIELD's bootloader will place initrd at this address =
*/
>                 linux,initrd-start =3D <0x82000000>;
>                 linux,initrd-end =3D <0x82800000>;
> +
> +               framebuffer@ace23000 {
> +                       compatible =3D "simple-framebuffer";
> +                       reg =3D <0xace23000 0x713400>;
> +                       memory-region =3D <&framebuffer_reserved>;

It seems that you have not tested this change, simple framebuffer
needs reg or memory-region, but not both.

If you are aiming for bootloader replacement/chainloading (which I
strongly recommend), u-boot can add this configuration for framebuffer
without need in this change.

> +                       width =3D <720>;
> +                       height =3D <1280>;
> +                       stride =3D <(720 * 4)>;
> +                       format =3D "a8r8g8b8";
> +                       clocks =3D <&tegra_car TEGRA114_CLK_DISP1>,
> +                                <&tegra_car TEGRA114_CLK_DSIA>,
> +                                <&tegra_car TEGRA114_CLK_DSIALP>,
> +                                <&tegra_car TEGRA114_CLK_PLL_D_OUT0>;
> +                       power-domains =3D <&pd_core>;
> +                       vcc-supply =3D <&vdd_lcd>;
> +                       vdd-supply =3D <&vdd_2v8_display>;
> +                       display =3D <&dsia>;
> +               };
>         };
>
>         aliases {
> @@ -33,6 +55,17 @@ memory@80000000 {
>                 reg =3D <0x80000000 0x79600000>;
>         };
>
> +       reserved-memory {
> +               #address-cells =3D <1>;
> +               #size-cells =3D <1>;
> +               ranges;
> +
> +               framebuffer_reserved: framebuffer@ace23000 {
> +                       reg =3D <0xace23000 0x713400>;
> +                       no-map;
> +               };
> +       };
> +
>         host1x@50000000 {
>                 dsi@54300000 {
>                         status =3D "okay";
>
> --
> 2.56.1
>
>
