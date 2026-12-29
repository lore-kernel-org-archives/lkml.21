Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798584925;
	b=Ai7tOL4xaPhYO/IcBx3dv8KoOJ7v5IJBNUmeN66r52CA45L2/N9eKwpiIJYVjFAJwR+7
	 OUBFXQ0Gh7vd4651umTnLwvSqXVZThT12hLJ3tRn+9bjM34pS0cG3beklim5+Elf0LtR8
	 dvDpZdJw9CARTf0ZgM84v3oF5WlIp1ioEWRdTL4wYntS/tAJTqJ8lI3Z2iyh+aShwbzV1
	 wIEazWx6P3EQaciv2Hs5IkFIs6waPbOfAodMkKd4p4LaHP7i2aHTyJCxbvp2DetCVeu4v
	 pUdMsMLycuXwBaCFDgXIvoKu2Wm/4Dfh557d+wWlqPXzZ7cH0iGiBcb9OeImLduYtWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=iUJn8Km/o17z4c1Vc6k34TtCa8qwEL9esnbZGkg+iHY=;
	b=Yf6iNXcI+0COF62CjbVJSKqXH5EQUOeJU9GJDVmzCQwg13jNqw14/sQMLGH1MgThbhlM
	 bsj3fWktYTFRFBTkg7LqRbUCr5c5TZqFrXOY3/BMp1msb92e/zvQlJtzqcmPz7sP9Buit
	 XrW7qcgd2qjO5qnJpuncyVZfafdG1e4ToTcIYuRWt2QUrjXdSf9pf3XYpEkkrFcp9V6Fu
	 jQXjfSwhHkU22oHYTFdZjfh1zCdbpsYysMD5hg+Gn0ILg9YV3TzLdKIRyEBUT2yYw8pmn
	 4osZNi5yzMGg/pTKAn2+8wAemI1hCxfhympqCXC2l02tx64HzmUrV3Ta7fKLNuL2k5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HCEpSRyk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0238606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 22:55:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0238606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HCEpSRyk
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso6918763a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 14:55:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798584923; cv=none;
        d=google.com; s=arc-20260327;
        b=XKXQKUWoFjV2wwx/mjQsD9TIcdw3EJNx1aYRxxN4ECfuFpQVNyFxzdHvZwBwJbammf
         4qZSBXVbTVkPg/3h8X2gWBE0Y9uXb9q/QcB4XwUW/MK+ZsI5A6Y+pGvH2oLAbHH0j1fX
         Nt3A7Toq2MZPn4V7Ou7MEDXqKohoCa0PfPgxz7J/v5BYrOwOEz5qxlIA89FD/utFpOrs
         hpmcw4SUU6V6c05xosFqGPfWS68cTEt4qW9VZeN/hVmacosQ9qtpv//DWSVVzuClA10M
         F0IyT4nX28ZWc7EK92XK8YxfOxx5sb7kH6BBUegehPbQ3puiKwYlr5HkW86J12wIAR7v
         LR1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=iUJn8Km/o17z4c1Vc6k34TtCa8qwEL9esnbZGkg+iHY=;
        fh=1bxj4MgHN9bPXoFs79xEM1n6xTXHMlmBGLgaoFTCUwo=;
        b=PFErt0XuZeTn1MLPdPDZfp5in4yjQlE+n+mA36zVzSPJVcrxVs78KzI58IjmZ0HPGW
         1X5g41NtX8tUjoyFTPpH2C+swt68jghkBCufhtOXjRhmi+Mv72Oz4g0v9rX9uGvVe1RF
         4dOkESMsRQEaEqTAh0ZXsMRHSWeN9C3SZaN7n1Uosa+z1OeQgaBN3nOjvYjzNd3CLT8K
         yd6SH0augA6XcaG5tEG2qvElyCr3noIGRnePa5OhR5or+GhhUxOOZvtIEqOGPmmcVVAp
         KpJVNPtz/gt1hKznjm1cDQttvaghwCUrd/rHqrBYLrcaF7l4Veo9HLo/9d2rlZRIuT0J
         noQg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798584923; x=1799189723; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iUJn8Km/o17z4c1Vc6k34TtCa8qwEL9esnbZGkg+iHY=;
        b=HCEpSRykyJCSY4Xue3JX4YbAtjlizqBp0VSeQN79DpOFg9laXeh683ATc2qk2Tsr57
         eZKhysS/Uacm7TigMsO5wyNqnDJRXfDCkPSMGwb/AAaXoz3De4NZFR1dNtZ2Ya4tbO6F
         p4iPEbeafDdDiY5IUZzENLhrhAk2dxe/QZ2X61JYt95dOIiE6VgWAwK1ZRUFyCbg4Jp9
         0j++bxP0psmtSZCPwEYq2YjifQzpiwIBNmNtG1TCR88vh+u1Ek6WiuROfGw0vaimRAar
         7FP1Ed9GmYNaMDUq3n08qlQqpMLRp2NZmHUrWiGXYEhxYSykOo+8KEjgH6kofPHX98Mh
         ExOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798584923; x=1799189723;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iUJn8Km/o17z4c1Vc6k34TtCa8qwEL9esnbZGkg+iHY=;
        b=jwrcp6Gw9BwCdEEwsXDfPXcrliwuDTB1Wklq2ldnnEAHzHPFp+AuiMUUJYJbXpZe6v
         qZm9ZRiOCJJbfTZl7TQtVt2MPTueym3mgiApx5r5RjUPV60KJmiRQVI74CwsxvECxxy+
         ybdN3BW5USMzrQT9Y5egWOGrbQcmDaV3hkOwLEej8kbapTLdEA6Pt/botw0yrjeMkdug
         jwbee3CVm9GhjhPUj3+ZNoSslCrKFDPuY4bsBO8gf5zKMloutm/wBXBQ+hXb9KWvmM32
         2DBWqA3aGHQMOAhichk1HT46ht9qcihKfoZ9LXs73IU6II2eGoxSNnrsGVKqAuFW9O+a
         fJPg==
X-Forwarded-Encrypted: i=1; AL+hErFZx+/HrkdW/UlRvn+5zw4STohgipaCZjqQd1DssZHy2PX3fHwHnSklUWlZNjk7WNOkifhF9Y5WdqffrBA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZDiQMjtYD9ktP+8PZyDAH438jmRhVU7wd7cVzv7BomvxyafTJ
	UClWYFenPy2TaUNOvm8nc22i23Gb8DixovU7nPVFPjBjqaL9EM1AZgEGMsF+LHBK36y3doQXPjO
	kspSZvcEnvucf6ag5dZpGjskVk+yN4lI=
X-Gm-Gg: AZFdTZc2SJA6s+xsOfqpHaDrKxD+2AI9EmAxbXaAzokKMNXuLGyvwq1GxZdfWospPpJ
	KMf1cDw9bsnCN0d+8LkfQ1YLkaU8AbBfL+772M18d5FqwWJRn4iXjpwokvvJfiF6PZW9mwu8Y6z
	ObjtqHjmIcqmwBtMd5FVtoZ1E3wPN4/fFJtxZmmi/qwmbo/GJZIjhyMY/bpzyQfDU8lTr8GJ8CP
	ICUlO+Jt24XyPm1MSg8Us78rVn4Aw8EV6fHNQjSYfgLSr0npHBvK6FWlS1QmZDY9oFA1ElYoTgQ
	Z32Zx5cgzzU9yRn4bCtgwrD0COIsQ1Of6UTDKzVQdAoR43aimLqw0nAaa6iGcRDWZ5PvIDJ8HQB
	d8nr/m+BSnZSpvWzFVuoWaVj8Wwc35rq7UvAUIQQqpAWcVRI5Psj/DXZ16AeWgcZ0xLUuQYBMWQ
	/oxuLpqaeltKBhyiU=
X-Received: by 2002:a05:6402:2113:b0:6d4:f050:51f5 with SMTP id
 4fb4d7f45d1cf-6d4f05f97a6mr10642900a12.33.1798584922794; Tue, 29 Dec 2026
 14:55:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <9d1c4cee-d768-44a5-8a5e-bdd666391f53@yahoo.com> <e84831c7-96a4-4410-956b-27012342bd7f@yahoo.com>
In-Reply-To: <e84831c7-96a4-4410-956b-27012342bd7f@yahoo.com>
From: Luiz Angelo Daros de Luca <luizluca@gmail.com>
Date: Tue, 29 Dec 2026 19:55:09 -0300
X-Gm-Features: Aa3M54o7UBLr99__2Q840vOPBzcTMFgW8WFia41LaOsyLAPYQ8NiWj0A0sIdN88
Message-ID: <CAJq09z59_KSDGJ3eHGWvSMq9qBY33eSiJ72mbhJDcJYgdoJ=RA@mail.gmail.com>
Subject: Re: [PATCH net-next v25 02/15] net: dsa: realtek: rtl8365mb: add chip
 family infrastructure
To: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Cc: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org, 
	davem@davemloft.net, edumazet@google.com, pabeni@redhat.com, 
	linux@armlinux.org.uk, maxime.chevallier@bootlin.com, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, alvin.sipraga@analog.com, gusfmora@gmail.com, 
	kuncy7@gmail.com, fabianotassotti@gmail.com, gabonpivovich@gmail.com, 
	contact@c127.dev, o.rempel@pengutronix.de
Content-Type: text/plain; charset="UTF-8"

> instance. rtl8365mb_get_family_info() and rtl8365mb_is_d() are declared
> in a new rtl8365mb.h so that the VLAN code can use them too.

It is not specific to the VLAN code; L2, table, and QoS use it later in
the series as well.

> diff --git a/drivers/net/dsa/realtek/rtl8365mb.h b/drivers/net/dsa/realtek/rtl8365mb.h
> new file mode 100644
> index 0000000..7b0c710
> --- /dev/null
> +++ b/drivers/net/dsa/realtek/rtl8365mb.h
> @@ -0,0 +1,28 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +#ifndef _RTL8365MB_H
> +#define _RTL8365MB_H

Use _REALTEK_RTL8365MB_H to match the other rtl8365mb_*.h headers.

> +
> +#include "realtek.h"
> +
> +enum rtl8365mb_family {
> +       RTL8365MB_FAMILY_C,
> +       RTL8365MB_FAMILY_D,
> +};
> +
> +struct rtl8365mb_jam_tbl_entry;
> +
> +struct rtl8365mb_family_info {
> +       enum rtl8365mb_family family;
> +       const struct rtl8365mb_jam_tbl_entry *jam_table;
> +       size_t jam_size;
> +};

Patch 13 adds the kernel-doc for this struct. Please introduce the
kernel-doc here with the initial fields and extend it as new members
are added across the series.

You can also drop the kdoc header signature as suggested by Jakub:
https://lore.kernel.org/all/20260527173610.5cd14e85@kernel.org/

> +
> +const struct rtl8365mb_family_info *
> +rtl8365mb_get_family_info(struct realtek_priv *priv);

Since this only reads static metadata, priv can be const struct realtek_priv *.

> +
> +static inline bool rtl8365mb_is_d(struct realtek_priv *priv)
> +{
> +       return rtl8365mb_get_family_info(priv)->family == RTL8365MB_FAMILY_D;
> +}

Please replace this with rtl8365mb_get_family(const struct realtek_priv *priv)
(introduced when first used in patch 5). Per-family boolean helpers do not
scale well when adding other families and encourage !is_d() checks that
implicitly assume family C, whereas returning the enum allows explicit
checks and compiler-checked switch statements.

[...]

> @@ -3059,30 +3064,22 @@ static int rtl8365mb_change_tag_protocol(struct dsa_switch *ds,
>  static int rtl8365mb_switch_init(struct realtek_priv *priv)
>  {
>         struct rtl8365mb *mb = priv->chip_data;
> -       const struct rtl8365mb_chip_info *ci;
> +       const struct rtl8365mb_family_info *fi;
>         int ret;
>         int i;
>
> -       ci = mb->chip_info;
> +       fi = mb->chip_info->family_info;

Use rtl8365mb_get_family_info(priv) here (and drop mb). That also
gives the helper a caller in the patch that introduces it.

Best regards,

Luiz
