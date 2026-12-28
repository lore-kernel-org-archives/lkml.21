Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798475716;
	b=HGZ4VWtwsGT17KuF6ElrELo0Ap/TbvnEA6x74+fyugqb32YYij4cr71Bn3axeg9DRQjp
	 M4NpENWuz4aL0U9eWBkvTFrhnkROXzVELhqn634RicwFWtBTNA86hDkqTubZXc0QXRYWE
	 4cCLEqSwYiVTwXvwB7iVYL9br9s9xWAPTAG4qbUUrEKeQNz+qZR0vQeu9iahI2mZRnSZE
	 eHGXcDF118nn34evjYqca7nbyiZh/sZGbazH9KwWiA2Q5ZEboHyQNslfuAa1vlKOcBjUz
	 1xBblJl618vms1esnpaqALX8uK+NbM0uHtOlrkW3wQktfPnHhFTg1lP6rukvLlXS9ow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=nAoFyR9Vi4w9khgYbB8sJuSp7yR9gDXRDj/Kx6n2XKA=;
	b=jALc+QB59w5VpyVsmVJxiaMkIjUkiHXtfE2x/dthy3Uc/Rzx60/usufY+z9Q8ZpFXSEO
	 ZomqPGvvyCYUCgGnSWMHfwYkCIqvNViG7x/iU74KYhkZZYDqEq44/kt6h/MR9G2RF5ep6
	 gMfW7qWB6smdjvSRUhAnO7EBLTggydAjWDlsQ8UIqBGvTbPPAAIQYWmZwoQ3ZV9DABtw5
	 xAAVSMEY+Z8JpepukzKJcgHbzeCWjwEWaqF1psGKkZi2q46epWnicWzDg1J6rqzY0dob0
	 wGXWI9+qS3Xq3zBo6qsig8NtAjnKZIBugu1eugSpncm/onV/GaImF9eq/UV70qS53Lg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wYw60MA+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8E86606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 16:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8E86606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wYw60MA+
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8664d69383eso3903666a34.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 08:35:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798475715; cv=none;
        d=google.com; s=arc-20260327;
        b=nyo20YQG0mcXQRK0Fr+x2/lqNnDAvGWnPHv67Dm7jV2LDkxbJnbDbigWUdmNlMMdVl
         Vg/dAKr5hgyR5I+urMhpca5kriQwsEZEqUp7lKvAgvlK+IZrEyF07IQSiJGwFg9TDBE3
         RNcsV92PH6FC7fFopKPoVKwrwReocpX4USA16WULBfwBIQpGvbCQ4n43hqFwqHRX+q8s
         w8TBqg27ACGfiROfkyiTKefC2A8xrmCyv0gxl0kwcZiZoEwUzF80/aScXNeFwHuWdtwl
         mtmtPiE3vSgnstLPm3VJ1BF8K4XisaDl2HW8xlOelqvJxs4b+YGWwvFsa7CDvGICINLl
         zAbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=nAoFyR9Vi4w9khgYbB8sJuSp7yR9gDXRDj/Kx6n2XKA=;
        fh=VDhimISuYYRT5XK6dcwehl2y5FZOtPJle3REOjyzpsE=;
        b=JVa5pLpo8z6Wvi73DfNzfH1tyLLiaOj6lSM4zD87ucBmQdWcKNnxsj9m04GA+yHBJw
         a7Pa5GjD/4FLpUMGZdtBcK2DOs2TbNS336+0McCunJIpVltHze+dveFkL8rOflIRCWOF
         u0PR0blGmRh/FXps9/7TemyQQWipcfBafpFPWLATbIVvZgu/7MSmzkOSNny8IzjQhIEa
         /Gs77tUgyE+N2/UK9k4y00hoLmEnZr7GmWelbRQsE99a8Nz24b8fdAC5G38mbESqJd3l
         LBalApoH7GeAOYEDuRahPlDLMnVGp2WLb5Uygl/AfkoCsU6GH5Gx7BTO1lPyRF3ClQW8
         1t3w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798475715; x=1799080515; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nAoFyR9Vi4w9khgYbB8sJuSp7yR9gDXRDj/Kx6n2XKA=;
        b=wYw60MA+giacNl/A2PILORRKSSWSo1LBAjvaeHQzD+9U9ewpueckd43ekZddxOFelc
         H02xRRAYSLeRvvAD1cg+ijET1ASc7+4yUhUbcPoYyXOFOs3Uci8Itm/u/uNvgUzZJZ6A
         SNHIPYjUoCP9oOjlkGh/Aewze41buj+lmurZ2A2ffgTYPSOA2UGd9dSKq0B3m00zg6qE
         3/9v1zoueNogAImHlZTtmY0vsv2s5zM1RCOaS38cOTviae41F8lJ/TB+QpDEj4pTgblT
         sbZ6isCK/xZ6dYth0Puqs8wz2OVJHp6BIMqptJbjn0APl3MyjNlVvy+DUCCRAxaxUqCc
         rtvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798475715; x=1799080515;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nAoFyR9Vi4w9khgYbB8sJuSp7yR9gDXRDj/Kx6n2XKA=;
        b=OaDdts0L64Ut+pnBrkrIqdkMB3AoXMxRJ03Z5wEanaxSMmmSJTQaptBdqwRChfscEI
         TwywEV02HVATWwgZBPkHdkx5kyJMHBNOu7gl4rq4/A/O+6HXOZ687g89jtEJKzXKtv6r
         MEsMXBspl8Zlz51e2Pl/csgxdOjG0o5Mu0AoXOb9A2ca4yR0ufrphfZzrXQZtBNYgiNv
         M1gJ3siW8c4nzEEqRP8F8zR6Ot5oFuwpyYSnHR0Ok3/XYZAXMRlM6LfOmsJh6Kqlj2Eh
         OngWWQA3a8679vc//1Esep9XdkGA0ntX2uZEcCqUbmWLnRXRhJjiZjYCSAAN0Rw6pt7F
         oRng==
X-Forwarded-Encrypted: i=1; AL+hErHouvMbCvQbUzpLl9LabKXAJnA13HlSu9IbdaqJYGKBZjDfZbw3lbxReqni4tvz8HHV0+RfJMuyxPPd1oU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG29xQvcISyckFAbAxH5Pc2phlkAqEsaoFOECNod0ZcO7+KKy3A
	uxrlxz3NGniu3l/JQ6DMV/6n9hBDNgCHPyA4KmPweMUNVoEiIHrsB9ByrEtkUnJduGguFFfF3gO
	webHLngWsv1tlRhBByQvsUH5Bxfcb84s=
X-Gm-Gg: AZFdTZeSU0mH5cj6SFq+O5Poe0NYwFV+HMHVgY53itvR0P1s0EPg9442I/29M6KmF5q
	7i/8ZTJhfYtdnW7yweFaCxmMjNaHhNxuNGAbil1e1ebMjsmpRXfd80ld+66AfnK6Xrys21jY1WP
	sAwCGsBSt4/a1avbWnGlRdhYsGNAPrL0s47q477lzjMlOw7gbrSaJAg0ckAazf8v74Xbb/EuqIb
	M5v0CDhjnLumaT10ZYAt5HN9N4H3jsGBpmLjoIvuVZPcADTLJAW/ZCHpMkrKmyuoKT/13+eup7S
	yKQQngncY493rAqkOAoJsc8sz9AY1x+e6//uxztaklD/KsmdLZO4J8XHxd3AKV1iyxXMvx6w7CM
	xRCifN76bWiEgZW4FmGdrBWG1/wuQsUscC8LsEJK8ItdA7DBWR5q6U6/c
X-Received: by 2002:a05:6830:7199:b0:866:61fa:ec0e with SMTP id
 46e09a7af769-86683ee2b4amr17234015a34.2.1798475714668; Mon, 28 Dec 2026
 08:35:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226014629.440806-1-leow149@lucidmail.xyz>
In-Reply-To: <20261226014629.440806-1-leow149@lucidmail.xyz>
From: Marc Taylor <marctaylor700@gmail.com>
Date: Mon, 28 Dec 2026 09:34:38 -0700
X-Gm-Features: Aa3M54rdht3U8Yg5nWGD6bNbr7rYbs_VCC-XbUn0wfRqzqoIL5NWNc1gyV2Wxv8
Message-ID: <CAKNLDZNU=bFAip=qrxFgoOLF1PnaO0sec6-uvMm6JpcRCY3k3w@mail.gmail.com>
Subject: Re: [PATCH] mmc: pwrseq_simple: Fall back to GPIOs when no reset
 controller can be made
To: Leonard Widler <leow149@lucidmail.xyz>
Cc: Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

thanks leonard, appreciate you picking this up. i've got the rg35xx
plus (h700) here and can test on the actual hardware, just say the
word. happy to add a tested-by once i've run it.


On Sat, 26 Dec 2026 02:46:29 +0100, Leonard Widler
<leow149@lucidmail.xyz> wrote:
> Since pwrseq_simple asks the reset core for a reset control when there is
> a single reset GPIO, the probe fails on boards whose GPIO controller does
> not use two-cell specifiers: the reset-gpio helper only handles
> two-cell GPIO specifiers and returns -ENOENT for anything else. All
> Allwinner pin controllers use three cells, and arm64 defconfig has
> CONFIG_RESET_GPIO=m, so an mmc-pwrseq-simple with one reset GPIO, the
> usual SDIO Wi-Fi setup, no longer probes on them.
>
> Treat -ENOENT as "no reset controller" and drive the GPIO directly, as the
> driver does without CONFIG_RESET_GPIO. With a single reset GPIO and
> CONFIG_RESET_GPIO enabled, -ENOENT only comes from
> __reset_add_reset_gpio_device() refusing a specifier that is not two
> cells; a missing property or CONFIG_RESET_GPIO=n already give NULL.
>
> The same failure was reported on the Anbernic RG35XX Plus (H700) [1], in a
> thread about teaching the reset core three-cell specifiers. That is the
> larger change; this one restores the previous behaviour and is small enough
> for the stable kernels.
>
> [1] https://lore.kernel.org/r/CAKNLDZPXzah6h_rj3YmZtf+WvAbFRNVxr2XGnRnuUpfMH-PB0A@mail.gmail.com
>
> The code and this description were written with Claude Opus 5.5, an AI
> coding assistant.
>
> Fixes: 73bf4b7381f7 ("mmc: pwrseq_simple: add support for one reset control")
> Cc: stable@vger.kernel.org
> Signed-off-by: Leonard Widler <leow149@lucidmail.xyz>
> ---
>  drivers/mmc/core/pwrseq_simple.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/mmc/core/pwrseq_simple.c b/drivers/mmc/core/pwrseq_simple.c
> index c95cf1662..acc49906c 100644
> --- a/drivers/mmc/core/pwrseq_simple.c
> +++ b/drivers/mmc/core/pwrseq_simple.c
> @@ -137,7 +137,13 @@ static int mmc_pwrseq_simple_probe(struct platform_device *pdev)
>       ngpio = of_count_phandle_with_args(dev->of_node, "reset-gpios", "#gpio-cells");
>       if (ngpio == 1) {
>               pwrseq->reset_ctrl = devm_reset_control_get_optional_shared(dev, NULL);
> -             if (IS_ERR(pwrseq->reset_ctrl))
> +             /*
> +              * -ENOENT: the GPIO cannot be wrapped as a reset controller
> +              * (e.g. #gpio-cells = <3>), drive it directly below.
> +              */
> +             if (PTR_ERR(pwrseq->reset_ctrl) == -ENOENT)
> +                     pwrseq->reset_ctrl = NULL;
> +             else if (IS_ERR(pwrseq->reset_ctrl))
>                       return dev_err_probe(dev, PTR_ERR(pwrseq->reset_ctrl),
>                                            "reset control not ready\n");
>       }
>
> base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
> --
> 2.98.0
>
