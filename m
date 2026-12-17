Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797498251;
	b=o6cPETRbMhS6VL42DGV/bg4hmYZe6ML/pcBys16nD/8VfLeavF5w/rEz8uXXf1FSlFoy
	 TXjWqnDxXlkAxTl8k37eI0b0Q2NrKNn7t8t4pXt2NT/IAQGJKF6iPs0UMu5a7GQfXw6+j
	 Z3S0S0WJMG9ESjzhKMGZbB1ey0LImrsyqnostdP8g4G3Wy59TBg3N/0VJiE+tIaYTErIZ
	 wGXyT8yWYKSeTNZh+jMOvEt1n4oujsOVvTUYwzARICsA/sJUvGp6YxBvbGRgdSYSuWoys
	 OZF8luc8S26ocz6BtdtULBnxPEhBlTD/XDFzabSBxFoSgkVcmrJ0kW2oo+vX7lev5Eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BUvdvLLS25UCRnxpqQ6OO7CfWp1WstbIwG2opDydnjw=;
	b=5I2uuXwjetqfNGtsvSDR7UEDXGtw6RXDTpRss0FsnQ0oLUEybSzXOoqA00nZEXNshiaE
	 D6pr2WxFqYhmYjs+muAGaXNbJmUI1wYV2bhdmZiFF89mVMbSOY1hqMuxMDo2d8x0+J/NB
	 bqEl4wVqOMBi9wEMPH0g9ZL5oskrZ2y8f1c4y8uthAzLHJqRvp9wY1VI4V0bx+WxXc78Z
	 7XyMFfRGViQhd2DrNhvwsFZX0C0sSowr+TCBTh5bhgdm/8f5O8IbKykUphwdyWx+qulf6
	 ucPSTOVRtW9OIDRSX9kHWZhFdnbmNMddD14UjJgEJl1Ilra3Fa4M3x/yCAObQR+2+uA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MzCiYMDH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.44
Received: from mail-ua1-f44.google.com (mail-ua1-f44.google.com [209.85.222.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 605F3606A333
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 605F3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MzCiYMDH
Received: by mail-ua1-f44.google.com with SMTP id a1e0cc1a2514c-9a1861ba29dso324070241.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:04:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797498249; cv=none;
        d=google.com; s=arc-20260327;
        b=LPtd7les0ezdgG1LScQPG65G/WwjzIiOu6TCD7hesEBKFszMoaxG7dzn0FB2HOMdpJ
         8m/BOWH0nwYwrDTrd9fcVbjZ22ufanYI1wuQvXmHASvw+mJvv0JMlyCj9fDMsLK1GFjP
         2ysWOxJjW7Aj9vxpU6jQ3tqvn6ao5UgTq2zlxNPN/K9TibegNsq7dHPi8DaJySqp0g4V
         dRlkwTAYhou+fmTM5YiTTOap3f9SRarTML3UdC5D0yoYRxSV9MUKUdbxlXjVi6aBEo/t
         GlfKdG1HNoT577oxIQNnWAVRArkEs5zd5q7uvVlDgpzaVVAFTH+C0P9PxaSn0KpGRF6A
         B/Qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BUvdvLLS25UCRnxpqQ6OO7CfWp1WstbIwG2opDydnjw=;
        fh=Z0FSlR/bOLdWz54o2IGGZDeh4IQp/sRtC5hIS+hGk0c=;
        b=p618L3TLiqPRQYAAjnINPf4ghhJLrUv5tlSvAyhpKH5aXq2Za4Da5p9iXPxIsnNXxO
         Uan9oubFrCLFxLQYHIpZALeOjapTokMYa37ZqmE8h7GHRlW6cxy6aKd6HzFUB3AjVmp8
         V8aDOsrzhVlyhPwrV6T7QUtJW1qiiVTGK07jo/1LuaKB1MBrxihgVhFfPDUgkQcC+mmR
         1rLk5ISB29dTOvbXboIz6J5AhuxSrKQ20Gu3PuxB9rwLuwr1PjfADME8vVfmDL99ogGQ
         j0iS0wQIIZ5++RecW1LXtLdv4wd24uLie1pnaMFddBTuM30aA3cgvtPzX7B9/x3n48K1
         mzhQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797498249; x=1798103049; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BUvdvLLS25UCRnxpqQ6OO7CfWp1WstbIwG2opDydnjw=;
        b=MzCiYMDHHAu98czSWGgnHkvsiDNL94fgQTOUNI/qI1U/qHjCu9OeOShJxjkFG8m5f0
         nhwb55JQVIEiy6v8C0y14ceZMzbS9Xn6WjgM1QCUZMajo60/tqRo0ZynndEh4hVxuwSx
         vwMMNL8n4MXFFlTg1qIXwY9hNjzn+ykekrVnODUskB8R2nVCu4woD4ESWJzgK9P2V4Y5
         m1pAP3/DiDzpVjpKxlm2rq+/piPLSwKgGY+BAkfWC0iZOmCjOWsDxQvK45LSkyaH1Xqk
         iQ/KJw1VCAgZFfn1xKCuIwHeC4RbWn9FlIhTaoRzg9qU0WZPye4/Ylx/VWoz17qKUhlH
         g6Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498249; x=1798103049;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BUvdvLLS25UCRnxpqQ6OO7CfWp1WstbIwG2opDydnjw=;
        b=rxzdx30Di2Fk1oiHkZthFpsJGUP/E8UzojOYnAxEjglhXFPjIJSyGOP55pv0FV2px6
         tralNqOVbaGRZUtcNxh9furXMqrgdyveiAg2uQXSGggYTvy2vDvY0DmExIzlgfAoWplo
         eBLxFjiDnT6fahSTEbzn8ofrBtoZt/QzhY5oUdR6abwNQfoAkqKUWsSj5XzyqnEIXKZe
         mWP+hM2gPw+GAUJiBIQS0AXUIndQktDzFGkbFNb/SwF5SZ2ZCbkDJglygLZ1L4MZj5FP
         Z/gJERbdC/HxOaOIsAu+o5BBgwhvUIqV96o+Up22AmEmO1za2qUN4DOUVy0XGtOMoRF6
         hngg==
X-Forwarded-Encrypted: i=1; AL+hErH5Cc5lDgFZiINj7HdPD470H0elzwfgU8WoGSi27oi/j6xCouIhXXqo0nvSs0+qWYkMDIfOpp0pH39FqqI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWPENxCMnVvmomx4NtnYsMx/w8q8RW3sx1/voSFdoJyfomtakQ
	VaVehGAXmYAp1rEntmsmh18O4XjI7gA2wtr+nV+DVxtK2pT++XV0DNN7tlHOWKA5MGsp+h9eL2D
	kX6xDvK0tLxgrLZwj61LeV/vCZ2PEam4=
X-Gm-Gg: AZFdTZdzuDm/N4Af/kepQ/Azl1KXV01J09kjLtY2qurqN1ekWuZL/HkltYmuGEVAn2w
	9+k/BTXjVLdcFzP7XAZWCoMhzr44kHt/rZyuni11pQvEgPhiMvUPexCtJzDjMP6Mf773ToHdsSM
	78b5g51+Rfa6Eo95BJhYXFTZjQcxrUh00JRE1r/wgzQXSLnWr2UBxgfRVuY+CedrOUY9Vpoal0J
	+nLaQViJuyvybu9cXoKG6ImqWLoLn3AQlSK/H9alV9/z0aRR7YDYCpH28RYIKzDbo3cOWGwZG2z
	5EVkW3P9waKREb+I0cwZi9CJ/0wqrJ4If8ycdjXRBgF7qL5xEM1pf+EVO1LgVLCbIGbVRqeCOY0
	VGIo5ATQEwXp49jZKk6hJX8oRu+26l6rEIQuMzcOj5Fmy7hJ9uh1fOCxKqV4wfPNTU/g0n1odbF
	BxH18B28IycsLqzHPMtJ+SDV8rBXr6tiFfP5M3PqyAZWcJ+dmxRkdWe6JHE9L0TaGBIv3pqgJs+
	1cvSdu0qBp+b3PPhFW/uqYlm/h1hK6anI+SsdamAQ4CxF6LJWZn
X-Received: by 2002:a05:6102:3747:b0:7ba:b5ea:c4b8 with SMTP id
 ada2fe7eead31-7dd6bed8a48mr194683137.1.1797498249219; Thu, 17 Dec 2026
 01:04:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com> <20261217084023.1714215-4-angelo.compagnucci@gmail.com>
In-Reply-To: <20261217084023.1714215-4-angelo.compagnucci@gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 02:03:58 -0700
X-Gm-Features: Aa3M54q_tB1UXvTN-tb4cMDQM2OvQG8qEL_VAF00MnD6NYJxOx3YPnvT7mgE5no
Message-ID: <CADvTj4ruU88c=v1ZCOmvLgGH1k0SVGFVddnoZRY+mZYqUpncXA@mail.gmail.com>
Subject: Re: [PATCH 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 1:43=E2=80=AFAM Angelo Compagnucci
<angelo.compagnucci@gmail.com> wrote:
>
> The UARTs of the D1, D1s, T113 and R528 do not implement the CPR
> register, so the FIFO size and the features can't be read from the
> hardware. Add the "allwinner,sun20i-d1-uart" compatible to the six
> UARTs, so 8250_dw can use fixed values. Keep "snps,dw-apb-uart" as the
> fallback.

This seems like it might overlap with what this series of mine does?:
https://lore.kernel.org/all/20261215-submit-h616-uart-fifo-v1-v14-10-5236b2=
15cfdb@gmail.com/T/

>
> The ARM T113 boards use this dtsi too, through sun8i-t113s.dtsi.
>
> With 8250_dw, these UARTs become 16550A ports with a 64 byte FIFO,
> auto flow control and DMA.
>
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> ---
>  arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
>
> diff --git a/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi b/arch/ris=
cv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
> index 13b1e57166040..ab023fd1b26f8 100644
> --- a/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
> +++ b/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
> @@ -321,7 +321,7 @@ wdt: watchdog@20500a0 {
>                 };
>
>                 uart0: serial@2500000 {
> -                       compatible =3D "snps,dw-apb-uart";
> +                       compatible =3D "allwinner,sun20i-d1-uart", "snps,=
dw-apb-uart";
>                         reg =3D <0x2500000 0x400>;
>                         reg-io-width =3D <4>;
>                         reg-shift =3D <2>;
> @@ -334,7 +334,7 @@ uart0: serial@2500000 {
>                 };
>
>                 uart1: serial@2500400 {
> -                       compatible =3D "snps,dw-apb-uart";
> +                       compatible =3D "allwinner,sun20i-d1-uart", "snps,=
dw-apb-uart";
>                         reg =3D <0x2500400 0x400>;
>                         reg-io-width =3D <4>;
>                         reg-shift =3D <2>;
> @@ -347,7 +347,7 @@ uart1: serial@2500400 {
>                 };
>
>                 uart2: serial@2500800 {
> -                       compatible =3D "snps,dw-apb-uart";
> +                       compatible =3D "allwinner,sun20i-d1-uart", "snps,=
dw-apb-uart";
>                         reg =3D <0x2500800 0x400>;
>                         reg-io-width =3D <4>;
>                         reg-shift =3D <2>;
> @@ -360,7 +360,7 @@ uart2: serial@2500800 {
>                 };
>
>                 uart3: serial@2500c00 {
> -                       compatible =3D "snps,dw-apb-uart";
> +                       compatible =3D "allwinner,sun20i-d1-uart", "snps,=
dw-apb-uart";
>                         reg =3D <0x2500c00 0x400>;
>                         reg-io-width =3D <4>;
>                         reg-shift =3D <2>;
> @@ -373,7 +373,7 @@ uart3: serial@2500c00 {
>                 };
>
>                 uart4: serial@2501000 {
> -                       compatible =3D "snps,dw-apb-uart";
> +                       compatible =3D "allwinner,sun20i-d1-uart", "snps,=
dw-apb-uart";
>                         reg =3D <0x2501000 0x400>;
>                         reg-io-width =3D <4>;
>                         reg-shift =3D <2>;
> @@ -386,7 +386,7 @@ uart4: serial@2501000 {
>                 };
>
>                 uart5: serial@2501400 {
> -                       compatible =3D "snps,dw-apb-uart";
> +                       compatible =3D "allwinner,sun20i-d1-uart", "snps,=
dw-apb-uart";
>                         reg =3D <0x2501400 0x400>;
>                         reg-io-width =3D <4>;
>                         reg-shift =3D <2>;
> --
> 2.53.0
>
>
