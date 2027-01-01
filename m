Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798846527;
	b=0cgUzqzXd7KSZy1oWHATFayUXo9FtuzyuPB1Vlc/LXMPlmPvgrpMpJY8dJwTNlmEa3p1
	 CuNfaRKrQwbZUCG+WkLk/AZD/vYnUmqpCEeLSsAFr9fwJ5WpK5ICpREJMwOGoMPbkd2Nd
	 UkQzQBFKRNigbHZOUoLCW0p8dN1PVghksdMpSRdWyDLJt2A3IkkVCYQmbPgZqTTkMKAsM
	 diEqkYs+iXPEhx+W5dFf/HoHjRRNuCTguTmZrNEsbdDZFau8Jlv7392QgqhnGvSMuR4cn
	 YbII6rFRF9X4KCEI+3f92AXb+NnLMxXlLyeC5wbKjG3lzbiGI83FKZ5dX28NfdKR59w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798846527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=lUNGuPp3cgj+rpwFOTEpJs2KrmG4Emn5ygWCy375Uuo=;
	b=o6FNZ93Jhig4VulNC6aHNzkF34U+BuTb5q/PkVUFrdn4hhf31wMnP9b3Ew3V5vjdYp0J
	 abTuyaTsv+qfG+ldXnGRRtKYPIA/4z0D30b2Vt+rwdtBVxlgPn+GeeXgJakh4kJBzzaB6
	 +VUE/vvjZMe2vCGDxISZIlDdiD457LOuXLNOWxMnvDSMYVBMwUUCJDlqHqKOGLzcFytfT
	 xZxhNhcRZa/VjxUsJHtPoLm87OjyhpTHj6225pUEL7+dmeHN7981PkvPjYlpuY5v0hf8y
	 zlaJGuq2WPbJJmQFjcm701+tl7+Ldjk3BflQCTylRu0CgahqGKSMpdVWcvTA//D2uPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uc4oq94r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4122606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 23:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4122606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uc4oq94r
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55abbe80d3so1249470366b.3
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 15:35:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798846525; cv=none;
        d=google.com; s=arc-20260327;
        b=paeMMSAoppdu0AZt+hWT3ekcLyBUBAOTKf2hsdvLiaqtXIZ3fSne3sq8bSnDFFNoAQ
         jEA71LFi4KedS/2nQ+yDSrOeb4JqRjffUoj+6TcVIfCXfBnVZHLtGLZoJac4BG6MsmmL
         H7tmITCphnV+e7tGq9WFwhiganiSrwfkcNlHvPMzUQpv8JW9QZpb0GNj6T5npGQmcJ75
         Jv3i3fLK+t4oQkbjY5u/PxyD7zi7ilaK0rPBfQMqDJbzRnllxURF3Ic7AeQEXaTE3wCI
         EFLGImag+WZp6owQTIIDVMyMdeLGnHkn6AQhWEVAAQGjV1iKPcwnlOQSmGr9tj65ZdxR
         NXnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=lUNGuPp3cgj+rpwFOTEpJs2KrmG4Emn5ygWCy375Uuo=;
        fh=QPbvM0TEcQr+UcSk053qWunJsDom6N+69b3RyHWToZs=;
        b=CfZUMs/IjlT7+qEQccVOfudCkoHOCA/b62wlSEKhuowhEbTUkjExc5+Elq4DkI6lGw
         TWrh/7u4xv9r6x6FlJsM6cyLXHbP9e9zOflfqkJxVY3shvllJJbYw2FMX7lxPRC+8pcs
         aYaTh5ozy6Ly41ZbMvqx9R9XkQn3pttFwwVz/WdQYNEAUyqGQrg640LFeeSZRkBAeNPD
         yqMKqCnD3yjabqtRDDauJqL9qc+MlIm7l65rXP9E/f6r4jycRYPbhXB2RTkKMJ6Y3xZN
         VQop/aTi7Up2waGRiKSijygew09je5rUz4Qp+mmnud/w5E/RZyetng6jRoUAsLxzmy5Y
         UEdQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798846525; x=1799451325; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lUNGuPp3cgj+rpwFOTEpJs2KrmG4Emn5ygWCy375Uuo=;
        b=Uc4oq94rEz661Pt0PZzI6WLyFdtllGKJd3W/p4Ub7mhkgYk7JtWkrMWyi52JmFtkOl
         1w3lTwnxn2c9naYk5nyrYUOtlEmp+SzEqfgpwIEwAH7gIwxFUvTpGPkuzMHvap0o627u
         T/diUITj7u2w69ALeFp8LDgTEu9+xOw7sL43jVEUxEAJozunecsaJQYud33QPaOsk7DP
         wcKhCERFIJTUY0BTes0QqQpfBWCM6q0kFwsZHKWj69XGRvwQ1rbjykF+JzpAKWl31UR0
         HrqRe8Q5UauLlZpePmbSZwOmLk8cquBtRHXFLaowBgW4MXDc5kNLDJ8Ta2d6ZGe0dDIN
         fkWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798846525; x=1799451325;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lUNGuPp3cgj+rpwFOTEpJs2KrmG4Emn5ygWCy375Uuo=;
        b=McNutR+hYEYVqAMWpJB5xirH/pXwwtSum5+dGzm7eAIlYJpzVxWbpjNu4g+o39OYRG
         6XYF4lXTpQnrpswGJbKWzFuqwtgzbN3npLjmXAfFn4JVZ7s9gersrGaXdE6wZCAkxBDo
         ayWWUFgBUjt4xStiomVdxPjr+RZ7CZM8IqK37fey18QA3Q3lnbXmvZGMduQh3TAHTQiu
         j7CKdxDnIp01vfGi/7fi9EfnfPFUI2odsrZmSoAMs9QTzPCGAIMoRSxJuD954HXJ51js
         5HZ9lEPZaeNq7cwkqYrCfh/fv84vefgdP4S9hfjANoY4jti7Yz5K01NocufytJzXgR5T
         VHYA==
X-Forwarded-Encrypted: i=1; AL+hErH3U22Lqx9rL1D8tz/jcQ1bwd+crR2yyTrfSqYOQv2xoxvvNVBWn1Ae3nmw+5PXxm63/wjkkj3tVq7H5DU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGonbi2vvTescgtZUl6FtI9PGNdn++hDCX5K5ZZsNPZ9RRfAmuK
	d/oLWd8c1ZDOiNd4xdw6GFmqNgjtkvZrJ5SYx3VxZUBhnqEqaS0YETsNiA/al4cR4d5f09J3bLy
	zspLogcZfX2z34YWaYhzQnv+MbVgZgto=
X-Gm-Gg: AZFdTZfuGc649X/baKP4B0Kacb/JxNcLZ3KJ/iWIjA0q+5gPqW2xxhi4oMTbL92Np2j
	fnQKC+5u4/oIOgk5OeETcJahkd2rrjptnuyaNUE/1XZ0lQJjCQ8WchWSMyu3jlBJpFXYwSaJddg
	LInT1uJ5wblHxZvbCr/UxrjMQNAXUoE2L+TIXQUniIt8kFTq0Db+cZ+LcZf392A1JNZtx/PDqg4
	6xeYcnojPbgssi6GC9XmaFgVOwJX9yIDSCRLL1rmgVYj2vbXqNtAYzFP39CbFFyeyRU5+k1XwGC
	k6k14XGlxwkJle9B74PwmYkFBsS5NWcHfUYZOCYAGjTuf42nZFKhX3ClSp6cWO+4tS7JAhoTYHb
	Uqi4O1n9Uspf0bVFn7y3WHvFO7yjp/YNfDDOq9K373sUA8NBbeM+GLNlwtosgb+4TGcIRtcd5ki
	3rfgMrD2Q4GbFxooQ=
X-Received: by 2002:a17:907:cf87:b0:c56:8cdc:84d1 with SMTP id
 a640c23a62f3a-c59ea5fee3amr1673745566b.2.1798846525000; Fri, 01 Jan 2027
 15:35:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <9d1c4cee-d768-44a5-8a5e-bdd666391f53@yahoo.com> <d369538d-bee2-4550-a661-983e4be1aa1e@yahoo.com>
In-Reply-To: <d369538d-bee2-4550-a661-983e4be1aa1e@yahoo.com>
From: Luiz Angelo Daros de Luca <luizluca@gmail.com>
Date: Fri, 1 Jan 2027 20:35:12 -0300
X-Gm-Features: Aa3M54qxADXwc9fsEYOKSsm9oBQDRLKMZGaVpx8v6edRJ8htS9LCvqDupsI2GKg
Message-ID: <CAJq09z76+qiND+zmEUH2g7Ji7v4+EUm-PdkFmLtmubxd9-j1hw@mail.gmail.com>
Subject: Re: [PATCH net-next v25 04/15] net: dsa: realtek: rtl8365mb: set
 speed for family D
To: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Cc: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org, 
	davem@davemloft.net, edumazet@google.com, pabeni@redhat.com, 
	linux@armlinux.org.uk, maxime.chevallier@bootlin.com, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, alvin.sipraga@analog.com, gusfmora@gmail.com, 
	kuncy7@gmail.com, fabianotassotti@gmail.com, gabonpivovich@gmail.com, 
	contact@c127.dev, o.rempel@pengutronix.de
Content-Type: text/plain; charset="UTF-8"

> --- a/drivers/net/dsa/realtek/rtl8365mb.h
> +++ b/drivers/net/dsa/realtek/rtl8365mb.h
> @@ -23,6 +23,10 @@ struct rtl8365mb_family_info {
>  const struct rtl8365mb_family_info *
>  rtl8365mb_get_family_info(struct realtek_priv *priv);
>
> +int rtl8365mb_d_ext_config_forcemode(struct realtek_priv *priv, int port,
> +                                    bool link, int speed, int duplex,
> +                                    bool tx_pause, bool rx_pause);
> +
>  static inline bool rtl8365mb_is_d(struct realtek_priv *priv)
>  {
>         return rtl8365mb_get_family_info(priv)->family == RTL8365MB_FAMILY_D;
> diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
> index d124702..5c2e470 100644
> --- a/drivers/net/dsa/realtek/rtl8365mb_main.c
> +++ b/drivers/net/dsa/realtek/rtl8365mb_main.c
> @@ -346,6 +346,8 @@
>  #define RTL8365MB_PORT_SPEED_10M       0
>  #define RTL8365MB_PORT_SPEED_100M      1
>  #define RTL8365MB_PORT_SPEED_1000M     2
> +#define RTL8365MB_D_PORT_SPEED_2500M   5
> +#define RTL8365MB_D_PORT_SPEED_MSB_MASK        BIT(2)
>
>  /* External interface force configuration registers 0~2 */
>  #define RTL8365MB_C_DIGITAL_INTERFACE_FORCE_REG0               0x1310 /* EXT0 */
> @@ -364,6 +366,26 @@
>  #define   RTL8365MB_DIGITAL_INTERFACE_FORCE_DUPLEX_MASK                BIT(2)
>  #define   RTL8365MB_DIGITAL_INTERFACE_FORCE_SPEED_MASK         GENMASK(1, 0)
>
> +/* bits[13:12]; bit 13 reserved, no defined speed value uses it yet */
> +#define   RTL8365MB_D_DIGITAL_INTERFACE_FORCE_SPEED2_MASK      GENMASK(13, 12)
> +
> +#define RTL8365MB_D_DIGITAL_INTERFACE_FORCE_REG_BASE           0x12c0
> +#define RTL8365MB_D_DIGITAL_INTERFACE_FORCE_REG(_port) \
> +               (RTL8365MB_D_DIGITAL_INTERFACE_FORCE_REG_BASE + (_port))

Are these really digital-interface-only registers? The vendor SDK names
them MAC_FORCE (0x12c0 + port covers all ports 0..7). Also, please keep
the naming consistent between the two pairs (_REG_BASE/_REG vs
_EN_BASE/_REG_EN).

> +
> +#define RTL8365MB_D_DIGITAL_INTERFACE_FORCE_EN_BASE            0x12c8
> +#define RTL8365MB_D_DIGITAL_INTERFACE_FORCE_REG_EN(_port) \
> +               (RTL8365MB_D_DIGITAL_INTERFACE_FORCE_EN_BASE + (_port))
> +
> +/* Per-port force-mode enable. The vendor RTL8367D API
> + * (dal_rtl8367d_port_macForceLink_set()) treats it as an on/off switch for
> + * the whole forced configuration: all bits set when the MAC is forced, zero
> + * when it is not. The meaning of the individual bits is not documented.
> + * This driver always forces the MAC, as on family C, so all bits are set
> + * on every call, including link down.
> + */
> +#define RTL8365MB_D_DIGITAL_INTERFACE_FORCE_EN_ALL_MASK        GENMASK(15, 0)
> +
>  /* CPU port mask register - controls which ports are treated as CPU ports */
>  #define RTL8365MB_CPU_PORT_MASK_REG    0x1219
>  #define   RTL8365MB_CPU_PORT_MASK_MASK RTL8365MB_PORT_MASK
> @@ -1729,6 +1751,92 @@ static int rtl8365mb_c_ext_config_forcemode(struct realtek_priv *priv, int port,
>         return 0;
>  }
>

This is only used inside rtl8365mb_main.c and converted back to static in
patch 15. Avoid exporting it temporarily in rtl8365mb.h just to silence
the unused-function warning; static __maybe_unused is cleaner (or
introduce it when it is first wired up).

> +int rtl8365mb_d_ext_config_forcemode(struct realtek_priv *priv, int port,
> +                                    bool link, int speed, int duplex,
> +                                    bool tx_pause, bool rx_pause)
> +{
> +       u32 r_tx_pause;
> +       u32 r_rx_pause;
> +       u32 r_duplex;
> +       u32 r_speed;
> +       u32 r_link;
> +       int val;

u32 val;

> +       int ret;
> +
> +       if (!rtl8365mb_get_port_extint(priv, port))
> +               return -ENODEV;
> +
> +       if (link) {
> +               /* Force the link up with the desired configuration */
> +               r_link = 1;
> +               r_rx_pause = rx_pause ? 1 : 0;
> +               r_tx_pause = tx_pause ? 1 : 0;
> +
> +               if (speed == SPEED_2500) {
> +                       r_speed = RTL8365MB_D_PORT_SPEED_2500M;
> +               } else if (speed == SPEED_1000) {
> +                       r_speed = RTL8365MB_PORT_SPEED_1000M;
> +               } else if (speed == SPEED_100) {
> +                       r_speed = RTL8365MB_PORT_SPEED_100M;
> +               } else if (speed == SPEED_10) {
> +                       r_speed = RTL8365MB_PORT_SPEED_10M;

A switch (speed) (and switch (duplex) below) would be cleaner than a
chain of if/else if.

> +               } else {
> +                       dev_err(priv->dev, "unsupported port speed %s\n",
> +                               phy_speed_to_str(speed));
> +                       return -EINVAL;
> +               }
> +
> +               if (duplex == DUPLEX_FULL) {
> +                       r_duplex = 1;
> +               } else if (duplex == DUPLEX_HALF) {
> +                       r_duplex = 0;
> +               } else {
> +                       dev_err(priv->dev, "unsupported duplex %s\n",
> +                               phy_duplex_to_str(duplex));
> +                       return -EINVAL;
> +               }
> +       } else {
> +               /* Force the link down and reset any programmed configuration */
> +               r_link = 0;
> +               r_tx_pause = 0;
> +               r_rx_pause = 0;
> +               r_speed = 0;
> +               r_duplex = 0;
> +       }
> +
> +       val = FIELD_PREP(RTL8365MB_DIGITAL_INTERFACE_FORCE_TXPAUSE_MASK,
> +                        r_tx_pause) |
> +             FIELD_PREP(RTL8365MB_DIGITAL_INTERFACE_FORCE_RXPAUSE_MASK,
> +                        r_rx_pause) |
> +             FIELD_PREP(RTL8365MB_DIGITAL_INTERFACE_FORCE_LINK_MASK, r_link) |
> +             FIELD_PREP(RTL8365MB_DIGITAL_INTERFACE_FORCE_DUPLEX_MASK,
> +                        r_duplex) |
> +             FIELD_PREP(RTL8365MB_DIGITAL_INTERFACE_FORCE_SPEED_MASK,

> +                        r_speed &
> +                        RTL8365MB_DIGITAL_INTERFACE_FORCE_SPEED_MASK);

Use FIELD_GET() with a value mask (e.g. RTL8365MB_D_PORT_SPEED_LSB_MASK)
instead of bitwise &. RTL8365MB_DIGITAL_INTERFACE_FORCE_SPEED_MASK is a
register field mask and only works here by luck because it starts at bit 0.
If the line exceeds the column limit, use a temporary variable.

Best regards,

Luiz
