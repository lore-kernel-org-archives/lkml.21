Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621320;
	b=NJm+9nprAtajpMpFl/+xlkPL6PNWszpDDo/LkbX2Jyl8KrK2NvKn0oV03W01xzOXiBGZ
	 C7vtPl4Sb80NQO+wRp/d8RpZjMOVmyv+HHfBm4R0VItwEYVP6/vtCBbtSDxmMkW7t/GT5
	 Z9e+EZlsw4YEokiEaavIGWLPTloav4mQHun85j5tO/K+dctfYbeVRSqkbcIuGpyji2xqh
	 UTJR6HBqj/DZN6BvGJaBvfpaVF4pBSoC9LH1mbQtxsCzN9GDyWtpJuoiHLyr9vm2lCjNR
	 jsywtD/7Nbd6nQhFpYSbkU1izuqk9DIeamSx3tDqM93+v4PeC+PeGJXbaols1HX9pxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cllTYZrW/r1n4T/VrUiPdCXJdKQaJLfipHhT+3Kh2DM=;
	b=E4fC1P93jZ2tHH3U/EymxYwRj4mcFjOyhcgUnh7oQ/GYGHC2Y9ero791JT1Os6FYbgi0
	 fJt9G9DYj1mIxnxfC8jxOxt4kUgouvA6FMDzkaRRLFgf8WCsBhIjFUwNcyDlaQ2jmBKek
	 oyv7QgQqIwwf9oOrzDLFobg9LomN80nywwsXXe9b757AicrRhULGUd4H3wrQnPExyOtTL
	 81BrhgMTMF+FpfJsDUzv12tyXHAKfnL3WKyPw5laWAMFdfuFLowMbdnBSFyQzcxgzqfhj
	 GCD4TuXbU4NZAwsSdKt0cftI6I5Yhis0SYraUX73/kzai2KihmnvvSNN2isPnQHUSFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LYOvBxIN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E1BA606A33B
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E1BA606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LYOvBxIN
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-57ed36fe509so1244860b6e.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:15:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621319; cv=none;
        d=google.com; s=arc-20260327;
        b=CCxollU0LKhTLFyQHsSwQ7QgsNGuljSQUVHpGXqp6haMhUk/Pi5mWPaRxnlhw6T6JS
         NaqKqxXrons4AyjtF60sMQOwB7/JsKmgS9xCyetX9Hu8AAG1NN8xzLd4PuxmWMDU6+2f
         M2Kwlkw1I6kdaJ/qixLdZcsXD5Q358df5+YRcluZRuTXWYC7vp2oJ22Ll4yRI4Htzv8C
         zYUqxykGHAmQ43KK1JskwOU38uPx3C7aMClpNCUhqbEL+DajDZ+EsB1h2++TxVKjjuZL
         xwSygijRg5I1pvHoEeb91ebKsYUmXPzi7lIyUg398ab7p4pghP8sATenDFi+fw2ICPOQ
         BeIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cllTYZrW/r1n4T/VrUiPdCXJdKQaJLfipHhT+3Kh2DM=;
        fh=PAuTmPFhqsfzvuSBU7FOyzcOPU/jGiLf63ueXUbLdvM=;
        b=lDGBc+DwHS18AAw4+l7nGjRZaEVOzQswwdiM4pshrnGo12Gk1QDL+3pTdbL3j7UMd3
         p/COM1e3KW0K5an6SGH2R3xOgXfK0EKeigfxAN084r2tAsJNipwDEOOnyGw3s07cMj5i
         l1R20zorStn5Bd8xGyL4QbFYMt49Jzs3zrdFMBQqHYzlo9Hzx+zJwF6HjyjFDG4GYxJb
         J67GyVAl8K0C0md8QAKdgpz/lKgsTWJeVolOu6EB3N/x0ApYJBEYiviDFq5Z23cJNVrx
         /ozop7865W7tiuRj6anrKKeJQbQJwdTiPjy2tM4n604yJrZHLJDk5NIx1p+AUMWV9vnb
         Ndnw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797621319; x=1798226119; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cllTYZrW/r1n4T/VrUiPdCXJdKQaJLfipHhT+3Kh2DM=;
        b=LYOvBxINPiJVVx7U2vTO0roeS/qv/RqIa4wdzx9pNrnxpRTIpPwlFhAjDNn5nMQdiv
         SX2NvWH/wUTUlbZ5EMXgW3DCGNvnuBd+vbPlP4eQa2FwCtnBXCWiGUZRhrkIRBOHUyOk
         4lmetwNyBH5QGW577TGlue+GD2hZiVCvF5mdq3+Fye2M9JMjqG9gHACT1Y79rTbCQDB8
         u4/PiWWw7rWxgP+XuNnxuGF3Y6g3fSQ4c2uoLBCcedRTDjvhwBVclvEr5BItupVshMnH
         q1k3iJbkSCsXW7wnHRP1EOtrCShP2c56AZ/LINkGKdEx4xoqd1zLwU6/g43VKjPnAe0K
         4kdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621319; x=1798226119;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cllTYZrW/r1n4T/VrUiPdCXJdKQaJLfipHhT+3Kh2DM=;
        b=jt+CNbjc8I0u448Wd7H5QePO5a9lBQkh+8OY1mjNuibYY194zhMQtvrwEQk2T5jJZW
         uJAJXyxQTBlXOVrLDpR6r+xsb63JKV2K0unSEQTR/PZkAzSbOmMfZ4uyD11t6+DBZmCa
         7PWsKY74a4SfXxPT7Uzlces1IepwR9+R2IEFHwsry5SJmiBEHA7KNbXUW9eIM4OqaR6g
         XKlIZHBcJJR23s3XmHWRh94GlGxFiYX3+cf8zE4hB7fynpMx7yMb5bmZzoIbjbiLwto0
         RProN62cRo4HCW9iaY0y1LQJgACcUGABrMCNBEiEBqe6rBzIrHJmosigS9kcG6iqpDy5
         kURQ==
X-Forwarded-Encrypted: i=1; AL+hErEHzM6/MBF3vVnqPYjGp8NBciHzTuG2ULTX819NMd9xwEsm4Y6MMf1QbrQUCSCS6RJx9KV+WQbEfcNsav4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEM5j94d26GBewfJT/Pf/+Fwzbhn0Qk5I6bfLUYG5YicyJccqWZ
	8PUbheARtdyZRr+bPNOdLdxJUE8j00sQ05Txo0aeZry2z5IBJbm01MoYjXWzC6Y0My4Nadi0hhn
	RgF61Bk+iQ7BQ6ZA+YQ+nrCQyLjW7scg=
X-Gm-Gg: AZFdTZd7/Mi3PA8YatpiTrEId35Tjg9azFzeT6Fz4zximMKsFy7Nk+AEWcDAw3eBF9i
	8Ilc4tANV2ZD0QIzu0eKbURekogydOqYvwEfU480jKHDpLDhILA/zMuoUMGpCUz5hexE4JStuH7
	/VfRyNtApX2NvYKogInZ029WaO+k1/rOPiEQj2VI9WCz5cOKqM5PMgqmCxmdBmzXhW3hxrq5epx
	szWFG8JX/6DBYNna7ZLl02wAjzLv9EznmeSR7fAkiY+FlciPDdA//nturTGlWwBk8GIS7U8uATh
	wupjChWNbqak6eqtPEwXVoeZEJ/LLZzJRdxxDp4OQS6m/Zf6rP385TUXMau9xL0DeMc4WCTH/CO
	V2IvPv3oYUAofKjv5e18rIdbzsso8ToWhJwuBdn5t5+q5prqJWammM+jKfLEpUTNGI3/fw0sGLJ
	A31ls6ujin7+0v06rqstxhha8tXnYIXitmduDctIaTwMKBPCw=
X-Received: by 2002:a05:6808:f13:b0:572:e0b1:18dc with SMTP id
 5614622812f47-58272c9df03mr4662199b6e.22.1797621318962; Fri, 18 Dec 2026
 11:15:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215064004.2133749-1-kyle.switch@motor-comm.com> <20261215064004.2133749-7-kyle.switch@motor-comm.com>
In-Reply-To: <20261215064004.2133749-7-kyle.switch@motor-comm.com>
From: David Yang <mmyangfl@gmail.com>
Date: Sat, 19 Dec 2026 03:14:42 +0800
X-Gm-Features: Aa3M54qo6IiiQzeVUUmPXNIaFhWKFblE5c_bRNDiY--vYWSrIkDuAj9Fx_Ggm90
Message-ID: <CAAXyoMMfKRzMz51xUNWRCPBmhGKzsPm+Vk36mue6sJJYA8Zbeg@mail.gmail.com>
Subject: Re: [PATCH net-next v19 6/6] net: dsa: motorcomm: Add support for
 Motorcomm YT922x
To: Kyle Switch <kyle.switch@motor-comm.com>
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net, 
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	linux@armlinux.org.uk, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	david.laight.linux@gmail.com, ming.xu@motor-comm.com, 
	xiaolin.xu@motor-comm.com, jianmin.wang@motor-comm.com, wei.zhang@gl-inet.com, 
	sijia.huang@gl-inet.com, robh@kernel.org, willemb@google.com, mail@tioan.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 2:40=E2=80=AFPM Kyle Switch <kyle.switch@motor-comm=
.com> wrote:
> +static bool yt921x_needs_extmode_check(u32 major)
> +{
> +       return (major =3D=3D YT9224_MAJOR) ? false : true;
> +}
> +

[...]

>  static int yt921x_chip_detect(struct yt921x_priv *priv)
>  {
>         struct device *dev =3D yt921x_priv_to_device(priv);
> @@ -2279,6 +2290,14 @@ static int yt921x_chip_detect(struct yt921x_priv *=
priv)
>                 return -ENODEV;
>         }
>
> +       if (!yt921x_needs_extmode_check(major)) {
> +               dev_info(dev,
> +                        "Motorcomm %s ethernet switch, chipid: 0x%x\n",
> +                        info->name, chipid);
> +               priv->info =3D info;
> +               return 0;
> +       }
> +

Is this helper useful in other places? Better to inline it if not.

> +       /*
> +        * The final frame_size only supports multiples of 1024,
> +        * and larger than 2048.
> +        */
> +       if ((frame_size % 1024) !=3D 0 || frame_size < 2048)
> +               return -EINVAL;

[...]

> +
> +       mutex_lock(&priv->reg_lock);
> +       res =3D yt921x_reg_update_bits(priv,
> +                                    YT922X_JUMBO_CTRL_REG,
> +                                    YT922X_JUMBO_SIZE_M,
> +                                    YT922X_JUMBO_SIZE(frame_size));
> +       if (res)
> +               goto out;
> +
> +       if (port =3D=3D YT922X_SDS0 || port =3D=3D YT922X_SDS1) {
> +               if (port =3D=3D YT922X_SDS1)
> +                       index =3D 1;
> +
> +               /* bit4: means the configuration has taken effect */
> +               data =3D ((frame_size / 1024) - 2) | (1 << 4);
> +               res =3D yt921x_reg_update_bits(priv,
> +                                            YT922X_XGMAC_WATCHDOG_REG(in=
dex),
> +                                            YT922X_XGMAC_WDOG_M,
> +                                            YT922X_XGMAC_WDOG(data));
> +       } else {
> +               res =3D yt921x_reg_update_bits(priv,
> +                                            YT922X_GAC_GLOBAL_REG,
> +                                            YT922X_GMAC_GLOBAL_M,
> +                                            YT922X_GMAC_GLOBAL(frame_siz=
e));
> +       }
> +

Could this check be left for non-SDS ports?

> +/* yt922x register lists */
> +#define YT92XX_PAGE_SELECT     0x1e
> +#define YT92XX_PAGE            0x1f
> +/* CTRL: force op to make soft configuration effective */
> +#define YT922X_PORTn_CTRL(port)                (0x80080 + 4 * (port))
> +#define  YT922X_PORT_FORCE_OP                  BIT(14)
> +#define  YT922X_PORT_CFG_TX_EN                 BIT(13)
> +#define  YT922X_PORT_CFG_RX_EN                 BIT(12)
> +#define  YT922X_PORT_FC_AN                     BIT(11)
> +#define  YT922X_PORT_LINK_AN                   BIT(10)  /* CTRL: auto ne=
gotiation */
> +#define  YT922X_PORT_LINK                      BIT(9)  /* CTRL: link sta=
tus */
> +#define  YT922X_PORT_HALF_PAUSE                        BIT(8)  /* Half-d=
uplex back pressure mode */
> +#define  YT922X_PORT_DUPLEX_FULL               BIT(7)
> +#define  YT922X_PORT_RX_PAUSE                  BIT(6)
> +#define  YT922X_PORT_TX_PAUSE                  BIT(5)
> +#define  YT922X_PORT_RX_MAC_EN                 BIT(4)
> +#define  YT922X_PORT_TX_MAC_EN                 BIT(3)
> +#define  YT922X_PORT_SPEED_M                   GENMASK(2, 0)
> +#define YT922X_PORT_SDSn               0x400

Where's the offset parameter for the `n` wildcard?

> +#define  YT922X_SERDES_MODE_M                  GENMASK(6, 4)
> +#define   YT922X_SERDES_MODE(x)                                FIELD_PRE=
P(YT922X_SERDES_MODE_M, (x))
> +#define YT922X_SERDES_MODE_SGMII       YT922X_SERDES_MODE(0)
> +#define YT922X_SERDES_MODE_REVSGMII    YT922X_SERDES_MODE(1)
> +#define YT922X_SERDES_MODE_1000BASEX   YT922X_SERDES_MODE(2)
> +#define YT922X_SERDES_MODE_100BASEX    YT922X_SERDES_MODE(3)
> +#define YT922X_SERDES_MODE_2500BASEX   YT922X_SERDES_MODE(4)
> +#define YT922X_SERDES_MODE_USXGMII     YT922X_SERDES_MODE(6)
> +#define YT922X_PORT_NUM                        9
> +#define YT922X_PCS_LINK_CTRL           0x11
> +#define YT922X_PCS_LINK_STATUS         BIT(10)
> +#define YT922X_PCS_AN_COMPLETE         BIT(11)
> +#define YT922X_PCS_WRITE_PROTECT    0x4be
> +
> +#define YT922X_LAG_NUM                 4

Still mixing EXT registers and constants within the SMI register list.
