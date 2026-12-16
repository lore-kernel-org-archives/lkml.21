Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797438073;
	b=4tp/fwC3972iI3K4IVvnBSEJvpu3g5OXrBA/gHaiI/qyKP5rCSBWyVC/zVpgZZ5szpZO
	 lkrO2EwGDBrFpKpKphr0XYOMucQnsl0nkB1uFigaRz8g5+n3y8jPGyNVhZqKfUAcrHDZX
	 Tp4PR/ekE6NdunxjRXTQKeqZ5m1kKZkh4MU7xpQLMbVNhLcd4VtyUZh9nZKsS84VC3UxK
	 DizkKYjsgVcqJ9knvlCv5OpZi1JpeiHKYaRDTpt5zirhZ7nOmFcECIHsvg4YcbLW35GAX
	 subatL/K+m+uD1705VpOXmwQr27LqRXsrOKzM72+yLe/FURH3UqxPO+CwVJpvjKGRHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IOZ6Kf90xZliisGiHiDl8102GDPQn/E+frMZE6VjxCk=;
	b=zVvgisyQ4IG2az1KQj4RKrBLVTeSRVj4tHjA+VAcAIuf0poCA/UBIy+TMHzX1ByLFhpg
	 wWnzy4rwQLH1e015zfFFQ1f/45RaT6lzoLQxWuOWXlP3uEdnFF5NP8lIpdgDhjs+7QPGg
	 1b7Yx/J5YnZYWMZzkaPGDNDiZVhGahTFCZZ+mea/Gz50FauX00q2PkfGda8dxLqHnxIi/
	 LMQ+3ynW5WIa7uYGaZQpKdG11yP6uuO2XBe5+BQ/dxYhr0AjiWnPicB7i83LmFSxtceTj
	 b4pXANJ1ww8SJJKjgMOv330kjluZYvcC6fCyAvXaAXaJi5RidUCJ2NGdIxKlRICJBHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="ivB4Z3b/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06E05606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:21:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06E05606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ivB4Z3b/
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so370563a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:21:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797438071; cv=none;
        d=google.com; s=arc-20260327;
        b=QRmMdloJZgrvyDPwCHMqyaTKwAoONsUtoUF4SHY0rqCeRsI2HN96HnpJZ/mMxJVteg
         pPEVqPJqAD6eeUdba9g9aZDOkuh1j0GixTCCMfmOExRCk9EAjlNQoWq9I51KKe3WzTw3
         TcRFg6oLuF02KSXnK9mLjlnfvCcyK8HI5NVLhsFDn+UlRA8jgjoI592ZJviCzkd1Zeia
         Mm+DDUG9XERa2gmLG1U/vOXU8t62V6iu62IVH4XUnxnCW8rPnfjcIt+WvPS90DQ2RVIU
         LqKu3GXUCOQ88SVSUXjcuBAFesqakS5r5bbr/oETqo5HQyQ1xDO1xPWkzpqOU1qQz08h
         E7Vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IOZ6Kf90xZliisGiHiDl8102GDPQn/E+frMZE6VjxCk=;
        fh=xzHOzZuz1W3MB49T51v2imObo2LbbKVlOCDli0OejkQ=;
        b=mrI9vldo89QaSADdlddwZPGNS/myEABhcuPGgO1AFO/2jMyBjVsHoq0fY4iH1EdADZ
         Gg8OL797Ch5mPN8hMNQ8zzGbZYmgaACuJCRkG3jtDiaA6/C5/W7FUYcrTngP9wVQc3Ex
         htFEipsyBqJ6gIXEnYga1M54Q32QIwQgB6Vp0cGwCXaXtHCN8gIB4vHJ8SgDcbcerJOv
         vIdVO7N2e0MhUbtxNE6tIhQNiS9RBxYHVqlh38NaSpDwclmYrbVoh29GoQE6WUZfhEWh
         X9SnHP7kPQE4+EUnDJojSXizN+/kXrs2y61Ar4vJtehslI1zFH56vK6YULWtnNoh3bWG
         R/YQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797438071; x=1798042871; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IOZ6Kf90xZliisGiHiDl8102GDPQn/E+frMZE6VjxCk=;
        b=ivB4Z3b/lgmJCuQ6GEiKC2Xtc2/KfyriwnI6zb7KkM9UsndoAGcdSh5sYD3aNTXaLq
         uOilyYZVW1jfUJeFb1AOS7Q0/rVxywrExw++7rJfV/FPTU1aB2LpVXOHwiFcJf1c3U9K
         SEZIOoe5pASlnXt18BBM5M+e9LJl+13WvJxVQinlugDcc/9Vx/nOa+ndnoN0FoL3KfAz
         BMBb6d4pMDs/erhUaOUYov1VnR6ORWLBIfipXq5TC1jBtgjGbEYtdm6xilXX9xJMUxzv
         sOUBvSrXBGpWcQoNZN1yRAx7F4+nhXAy8rveqR5U5h/j+mU5/n5cfmH0JHE4fdNHWu86
         qrIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438071; x=1798042871;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IOZ6Kf90xZliisGiHiDl8102GDPQn/E+frMZE6VjxCk=;
        b=krsr7LtpK4Cn9ZPRN0GaxjHpjK8FaN92gC/Zn+O/ywd3CV8pXV9mz8MGCYiW4tqFjm
         BTatBULjM7WhCoq+B/GrqbXQVJ/xOqomWveq5xk//aJBK4iolIUhukKdRbSmzgD9bLrf
         umDcJx4kuSJ5VORkCecnzb12G3eoHQDHklQkjwjAE61VygewZ3bAFwfPHe7kcSQ4GW3G
         r4aSOfU+xmuuJgO/OPgKMsNzjWtam3ELM5qicbI+foiw4PBd5ovPrd2Ko/kArfjNMnM+
         yyvhLgk038JHcppDEBmz0drrrYGe4crSWI74knEIXDmnn2q0yxBvpL9podUvIcXLrBnX
         wvPg==
X-Forwarded-Encrypted: i=1; AL+hErFh6yQVaWX7p+3dcPpQIMhNYn/ndG+TOe0zPzUNPO0MnAQo0ldlwGa1Co7fTOLt/Piqac7JA6DksVAhmjo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGynr+KpWYz6XDojniX/s3qJji3qvGFOurTGROWUDi8mwN/Y1ju
	+d9NAm1dlRqoVS0Qljy2tevYmf/NLDriB1iHmD4HcW3ICNMfvD2nxX8Uaaj1Ku6JwZzLNyozZCf
	MHlW9pLkwzIx/g9QO2g4UU8mkB0P2FNY2D3la6lBp7w==
X-Gm-Gg: AZFdTZfDS5JnT3Ugv+Ri/UklnzjVzEgO7FeIkV1f5ByvISozS1yGRd/80xANlYW8ZRj
	o3S4Ths5twETA6AuB3EadmD6uYGtkiHy0B6Xun4M0MuhnjrCS8fWUGoA+ErthpKFgBcs9wrTG9c
	5/IXbshKeeWcgRK1rS76EnzsNXuPLNha8gz7VQ5fwiOIv1dJsh+ZntJo0cISfgCUJqQhQaOGayu
	h29RhyEMe2lpBg7qlL4EIssjwe475cYwFfq73vGNBE4GTXnITfiGfewehvvoPyZwwczwf8gzzp5
	KlTG2Ay9CmK2HgYHEDcUMHhSXVz5KTaYE15CwdmKQf7w29JFJV/wqtHcFzpebaP7T74ISsg57Ng
	NA4+mGyNYmQ1ThAxXQNF0f3BgPvmlhiQqGc0EgjNn5AYipYlH97UyHQJ5fM/MZAjfMhn5z8sNml
	Qh8vJAaFYMNDzRi9jvjoHdundEtLpD+ReLKEgFSg==
X-Received: by 2002:a05:6402:438b:b0:6c8:2c89:5c1a with SMTP id
 4fb4d7f45d1cf-6ca905b89f9mr329126a12.5.1797438071274; Wed, 16 Dec 2026
 08:21:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-sec-acpm-fixes-v2-0-6f20d64def7a@linaro.org> <20261216-sec-acpm-fixes-v2-2-6f20d64def7a@linaro.org>
In-Reply-To: <20261216-sec-acpm-fixes-v2-2-6f20d64def7a@linaro.org>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Wed, 16 Dec 2026 16:20:58 +0000
X-Gm-Features: Aa3M54otGvCyfw6MJrINRuEwIXfkpyqPlV20bgp6XhSQ44vS4zva9Om88SXKtSs
Message-ID: <CADrjBPoKcYCFZBodi=cf-MM+6YeZOpDONJKXXKgc=0m2PCOUnA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] mfd: sec: Use REGCACHE_FLAT_S for s2mpg1x regmaps
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Lee Jones <lee@kernel.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 16 Dec 2026 at 14:17, Andr=C3=A9 Draszik <andre.draszik@linaro.org>=
 wrote:
>
> All S2MPG10 and S2MPG11 regmaps in sec-acpm use REGCACHE_FLAT with
> .num_reg_defaults_raw. This causes two problems:
>
>   * REGCACHE_FLAT does not implement .drop, so when an ACPM write to a
>     non-volatile register fails, regmap cannot invalidate the cached
>     entry and subsequent reads return the failed write's value instead
>     of hardware state.
>   * The common and meter regmaps on both PMICs, as well as the S2MPG11
>     PMIC regmap, have unreadable register gaps left invalid in the cache
>     bitmap by regcache_hw_init(). When debugfs inspects those gaps,
>     regcache_flat_read() warns about a zero-initialized flat cache and
>     returns 0.
>
> Switch all seven s2mpg1x regmap configs to REGCACHE_FLAT_S so failed
> writes drop their cache entry and unpopulated entries return -ENOENT.
> Also drop .num_reg_defaults_raw so cacheable registers are populated
> from hardware on demand instead of triggering eager probe-time ACPM
> reads.
>
> Fixes: 5338709089b7 ("mfd: sec: Add support for S2MPG10 PMIC")
> Fixes: 3a17ba6557e2 ("mfd: sec: Add support for S2MPG11 PMIC via ACPM")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>

>  drivers/mfd/sec-acpm.c | 21 +++++++--------------
>  1 file changed, 7 insertions(+), 14 deletions(-)
>
> diff --git a/drivers/mfd/sec-acpm.c b/drivers/mfd/sec-acpm.c
> index b62372235a88..dbf0fa7bd2df 100644
> --- a/drivers/mfd/sec-acpm.c
> +++ b/drivers/mfd/sec-acpm.c
> @@ -89,8 +89,7 @@ static const struct regmap_config s2mpg10_regmap_config=
_common =3D {
>         .rd_table =3D &s2mpg10_common_rd_table,
>         .volatile_table =3D &s2mpg10_common_volatile_table,
>         .precious_table =3D &s2mpg10_common_precious_table,
> -       .num_reg_defaults_raw =3D S2MPG10_COMMON_SPD_DEBUG4 + 1,
> -       .cache_type =3D REGCACHE_FLAT,
> +       .cache_type =3D REGCACHE_FLAT_S,
>  };
>
>  static const struct regmap_range s2mpg10_pmic_registers[] =3D {
> @@ -142,8 +141,7 @@ static const struct regmap_config s2mpg10_regmap_conf=
ig_pmic =3D {
>         .rd_table =3D &s2mpg10_pmic_rd_table,
>         .volatile_table =3D &s2mpg10_pmic_volatile_table,
>         .precious_table =3D &s2mpg10_pmic_precious_table,
> -       .num_reg_defaults_raw =3D S2MPG10_PMIC_LDO_SENSE4 + 1,
> -       .cache_type =3D REGCACHE_FLAT,
> +       .cache_type =3D REGCACHE_FLAT_S,
>  };
>
>  static const struct regmap_range s2mpg10_rtc_registers[] =3D {
> @@ -172,8 +170,7 @@ static const struct regmap_config s2mpg10_regmap_conf=
ig_rtc =3D {
>         .max_register =3D S2MPG10_RTC_OSC_CTRL,
>         .rd_table =3D &s2mpg10_rtc_rd_table,
>         .volatile_table =3D &s2mpg10_rtc_volatile_table,
> -       .num_reg_defaults_raw =3D S2MPG10_RTC_OSC_CTRL + 1,
> -       .cache_type =3D REGCACHE_FLAT,
> +       .cache_type =3D REGCACHE_FLAT_S,
>  };
>
>  static const struct regmap_range s2mpg10_meter_registers[] =3D {
> @@ -217,8 +214,7 @@ static const struct regmap_config s2mpg10_regmap_conf=
ig_meter =3D {
>         .wr_table =3D &s2mpg10_meter_wr_table,
>         .rd_table =3D &s2mpg10_meter_rd_table,
>         .volatile_table =3D &s2mpg10_meter_volatile_table,
> -       .num_reg_defaults_raw =3D S2MPG10_METER_BUCK_METER_TRIM3 + 1,
> -       .cache_type =3D REGCACHE_FLAT,
> +       .cache_type =3D REGCACHE_FLAT_S,
>  };
>
>  static const struct regmap_range s2mpg11_common_registers[] =3D {
> @@ -273,8 +269,7 @@ static const struct regmap_config s2mpg11_regmap_conf=
ig_common =3D {
>         .rd_table =3D &s2mpg11_common_rd_table,
>         .volatile_table =3D &s2mpg11_common_volatile_table,
>         .precious_table =3D &s2mpg11_common_precious_table,
> -       .num_reg_defaults_raw =3D S2MPG11_COMMON_SPD_DEBUG4 + 1,
> -       .cache_type =3D REGCACHE_FLAT,
> +       .cache_type =3D REGCACHE_FLAT_S,
>  };
>
>  static const struct regmap_range s2mpg11_pmic_registers[] =3D {
> @@ -327,8 +322,7 @@ static const struct regmap_config s2mpg11_regmap_conf=
ig_pmic =3D {
>         .rd_table =3D &s2mpg11_pmic_rd_table,
>         .volatile_table =3D &s2mpg11_pmic_volatile_table,
>         .precious_table =3D &s2mpg11_pmic_precious_table,
> -       .num_reg_defaults_raw =3D S2MPG11_PMIC_LDO_SENSE2 + 1,
> -       .cache_type =3D REGCACHE_FLAT,
> +       .cache_type =3D REGCACHE_FLAT_S,
>  };
>
>  static const struct regmap_range s2mpg11_meter_registers[] =3D {
> @@ -371,8 +365,7 @@ static const struct regmap_config s2mpg11_regmap_conf=
ig_meter =3D {
>         .wr_table =3D &s2mpg11_meter_wr_table,
>         .rd_table =3D &s2mpg11_meter_rd_table,
>         .volatile_table =3D &s2mpg11_meter_volatile_table,
> -       .num_reg_defaults_raw =3D S2MPG11_METER_LPF_DATA_NTC7_2 + 1,
> -       .cache_type =3D REGCACHE_FLAT,
> +       .cache_type =3D REGCACHE_FLAT_S,
>  };
>
>  struct sec_pmic_acpm_shared_bus_context {
>
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
