Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797340192;
	b=dClhXk3wWI+XOinEho+uqwAauDdYu5X/t9E4PfHJYBHjsAOuPHKmCpDj7J89+aVAMXUj
	 x8OMi5qe/WYOo1Fx9u9cUeZY1Z6mdh0QHM3BNySpRBMnKtTksoiULZ3Y2eBhEfXWtFzyF
	 aXfZx5nQ/23Mp1/lbtEY0nd3SvKG3vrS8AQHQehCaQ84zFXglKvQf8ULhrdYMxzc0gf7a
	 rllB86A0h7JOs4qU9cokJFmAiVa2l9kQS2NkZuvPmublnW1eSbbLVYcKNltDxP1QW9F5u
	 QYs/YXi9owW7A/1OTU79uAPdxLpQIGoMzaRdod7EyF+Wq2QyyJ3yq3y49+7mYrEu83w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OQxk7Uqsg7fA/zDdXS+CDuoVykF4qnKpTiQl+eyOOqk=;
	b=FQD3jTTshxUAdId/kQFnMm2n2UMJQAlCUZt+SM7b/ZNu59ni5UhldRvyZL4k5vMZAHLd
	 SUNjP5NswdewCxH9Vl+YL1y6beS0KOxUskyciGrncizKMv313eUQCQVbvruQEbL7F0jl7
	 7ptcCchzrmjLg3FhejSYp2WVJ8+ONSl1eY+XakrQqEogPosQA07Y85QfF3RIsSaM09kGw
	 zv6HfQtpVOsQ+xRjhykvGIFWkEf1a9C/jiO1Y2fGbI91P1lw9r5kYqKKBMRAQcCqQXZPl
	 zZwp31Pfh2KDN5gAOrKCLrtH0QirSDwtgLBR8MHkbGtlOkcKX4B/Bp5Sh0p3vYpwsQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3ICJrQM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19E87606A33B
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19E87606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3ICJrQM
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-716b58a4365so394701eaf.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:09:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797340191; cv=none;
        d=google.com; s=arc-20260327;
        b=XlCy8UUtb/fgQucMtm0LLqaYD5hjK8WPsS8K8J+PkNx9ed4xoFrBDuKNFsTlakjoeG
         eC+lNU9R4GODqo6cAYLyCF9cCm+bAUFLoqFoDFjaTRsvMF+/3iZVy3Gt2P7JVrrAsMBB
         VF1KaPzGGvKScJ07jQ4QZKAwGiyC1TK5ZQzi2u5n2SkBTh+KwkaJYT8ABIReRTzzttZd
         C2d4JMebZ0f7/n1wBBglSMtBe65bf+m6HqpndyF22oKoXmKDfgn2op5BLPEpcxeFn/2n
         OauW4xssFqpfvPTvbDp/DwRiC3nw6lanN7zszMWbeHwZAZ0V12eG7Yem8V01iIVwIh37
         FJFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OQxk7Uqsg7fA/zDdXS+CDuoVykF4qnKpTiQl+eyOOqk=;
        fh=m6zWkQvFFW+JqEXbNW2RfE+LIOb2I/yOHL9246mQpY4=;
        b=WkA6KxOux+DByOiVpebPY+nyzPShyVFIsHfmsdKxhEdizFcpInj/jV+HBT8FBYDhQ3
         kIG6yZwXbIiR1XEq1Nw9t+7T9Zs1KR62TXx6FKNO/bLFom8IhAlXVz7/h2wXclnyd/MM
         nCAnzUk/2J94cwUA+sIY5y7ppmBXdfvxBsRS9In25ti0AkW7yDc39+Ty1Br46alf0pav
         YhElN6fnM7D0jX/sRhpmIc35AqW1ub23gGI8z2hoy11sQ88czzLVwPF63zrEg78GHl2s
         L28FPtpTlb0DwWMXPvVkWksASTpy2xhtm9Li+TL5L+1A73JrvT4Pv2e+XP+LH6VAKu/u
         piNA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797340191; x=1797944991; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OQxk7Uqsg7fA/zDdXS+CDuoVykF4qnKpTiQl+eyOOqk=;
        b=q3ICJrQMW/G75q3AdZVtTc/jV39k6eiwenGtGkuwNZlwbTcSscKKweg8dnvCJ+X4WF
         qSArvhyoWSEHQeq9ZWKTqssQ+PZ2Sm0SZmmDgEFK54sbQ328SmJrpTACBGauV0JLC42P
         7vvNC0Frq8Kv0MnK+pBZDFhU1J1BJ8Y7H8vIbseKRBmqjWFpHXUshnalF0cHWanH5U5t
         R41GSi3ks6mxzWM3dYFxm6arF3+3T9cM2nc9iBV8s+lnAuKWFGlNk/x5q/U0Ev8aBngx
         UAqayx1FX9+9roWwWO07NOvBKFOO7cXFnO2xMoB1TKJFahbesuFAL0vVlKcoASyrkihl
         cpdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340191; x=1797944991;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OQxk7Uqsg7fA/zDdXS+CDuoVykF4qnKpTiQl+eyOOqk=;
        b=Dg1hi3KFtz0WPuk5ubhGwgIi9+QOc2amUYHmmRW+rMiDxGU2ZvCab4mZc4+jFr/nm8
         3fSKss2A0W+szObSCsiOiV95D4i1f2QQBPrGeHCu3J5WrKd8WziqhJrte+12JLEEF1gd
         OFBB4zEt/zwWpAAkLRF0C1Yk8YqtlmsX9S82xfJy2LGmcIauD5zBs5GJjZ38YREIjpsK
         9sUVnBHCZntyMwJR100VngC1rEVDvB/8aN0W1w0PM51keSoJmTIcB1BddIdw4j4a5GdF
         y36SLo5Q8Ln/wuvxFNEstclEnqOTSrIAGv27FAPjVZ3V2w0MjGydisSG4oZt2NwSvCES
         aGjw==
X-Forwarded-Encrypted: i=1; AL+hErHyMdvMoLP/QMvQ3D7y4O6fo//VT3PJL37Wfbza+QSahjZ1P4Y6Bk8DIrhZrjEXhpwlffLxf4y3ZltAXXk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9V4filsklgtivbru0nIRILNoZeLWXHVoV8Gis9/2xQEF4zUXuA
	eGMHTngkXF+DeENXY+/46019YYz21tEKr8/ZXhyeRad7k7SzdBNAY/RoseFI/E+rCxghwv0F76d
	hItocudXqbg8jvtu1ASejyL7m8+Q1D8Q=
X-Gm-Gg: AZFdTZcX9mI/vejVjvMKmG7ZbJZkPj1exEf2UNyzCD4pI2QisU3ZLJcsnLdQfOazUvS
	j8SF8sS5S5Y0xZH8IU9Dbl3SpTG8zFYGfhJvUSvyWmR9BhGSVwrTpluaSYE3087B9uyQ/Xn4ag7
	6lMPD9cGY1ho3Bh+nopHWc+1yuZLz5HbK8yapvF6T9zDoCznERABdOD8WdGpf4D2znyxBvDnmCh
	96oiyneKvk71L3zu28Lyo7hQLpmxiomwOTkOmMa2g9n15TGiYp3pNtZclQ6JIqXck4nYTTFMpj8
	7vPQdMz6O/+JXSzLlDsaRFA8z2ftCkdjQfMJ16ttUfJulWPuhvXFIR2Q4LysZeVH9IA+ansFoN9
	SrL+eTOr4Q2mHeUDROPLHFdwERk3OM/TyJOwNIVM0AHDWxESgLNVxra/3eWutjzAkyNG1/LAU
X-Received: by 2002:a05:6820:81d3:b0:6cd:3ffc:ad01 with SMTP id
 006d021491bc7-71c624012ccmr9041387eaf.81.1797340190957; Tue, 15 Dec 2026
 05:09:50 -0800 (PST)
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
Date: Tue, 15 Dec 2026 21:09:13 +0800
X-Gm-Features: Aa3M54qapvws_LCu9LaFn56glFc6Yl4PHmWuIEXnEipE2Rw6G6lenyqy0roBXYk
Message-ID: <CAAXyoMOwx4wgnFfUFiLiBy79VRf7bCKkKAWbSpw-iL9TVxmPtw@mail.gmail.com>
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

Do not mix constants within the register list.

> -       /* Ports with integral GbE PHYs, not including MCU Port 10 */
> +       /*
> +        * internal_mask marks ports with integrated PHYs,
> +        * excluding the MCU port.
> +        * YT921x integrates 1Gbe PHYs
> +        * YT922x integrates 2.5Gbe PHYs;
> +        */

Just "integral PHYs" for short.

> +#include "chip.h"
> +#include "mdio_bus.h"
> +#include "pcs.h"
> +#include "smi.h"
> +
> +#define to_device(priv) ((priv)->ds.dev)

yt921x_priv_to_device().
