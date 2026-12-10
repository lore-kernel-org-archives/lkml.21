Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907038;
	b=0w1JCTMKGvs2i0r8c5lV7dBu3yVAwG8jnFskiIWmThWyk5OeCE3p9y+0XoukBxfXa0Ke
	 EQHUxuFuX0Ovu0/2/iG44UXtKVa+S83HIMhvmjMj3CUqJsmSLAyYbcaubQFcW1doshCAY
	 W4j1bpOWUQE4o0Yfw5YRwYHkLj3orR28x9O6UGQxF4rfsxZ7BGHqf23DnMz2AuK12ID0y
	 /rMVfZMWrJKojw0UlpOKy/snytUdoLfc7Q57qxVjmIyTIgQyYJ2Fbtkfh9CsLGagEBEOQ
	 YjV/FbucHenAJauCMiggmzXNr/WYYNVdaptIEgr3Z7EoXdKAZ+2AS5DW0UrPIKiNkCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907038;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CAaV9NvUolrJzmp5ZMAqrim3+f1uZwuh86YFRqO+tt4=;
	b=BlFQRhHmznXNeVG2EBQgDC+s2RSGnNZa9dZJx8Drl+YMkQe6Pk8mdrjwc9as5dAR7Vqf
	 oCttYa8u20GUFTWXvMAaRy2zAS/K69UKCDQReTqrA/QFBlpRnio8gZiUwmQCvGtO3PFF9
	 2vbHVp5NBIZwB8nV0UVYTtCOTFQfQqqXLseOSnKMam3TFKS/t4SEShmv2lDXe4Mpd0VrG
	 BKAlEhN9EdLaW+RNfPl1hwmG3cZBFQ8H9qh0Qc6xYCX3JCTcEsb3n7eiNUZ+4FCq8iiRp
	 VrZXpKQ0i4tRyoq3WpYaQqonYlRCIX/YvacNxDHwOa0B0ic/mLJadVPp4G5SGchieXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sq8SIIPC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D4B5606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:50:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sq8SIIPC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 627751F00A1D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:50:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796907038;
	bh=CAaV9NvUolrJzmp5ZMAqrim3+f1uZwuh86YFRqO+tt4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Sq8SIIPCKjjxnkWiBhVmKL2ztB+OH1u4gJ/Xo3GienA2nHjqvLT94WpKkpqpRfxiz
	 SMkHilE60WZSPYkO5wVt3hdFBgiccW6pRTZB3cnR5tc+p23BqN1yXNCf5edoNCyKdX
	 T5pfmnyDLTPewpRtPhPJMEj5yt1NXYvKhbnH1t/OqXEkDJJr86J0aruDA6aETZi/Qr
	 qqVJpTap3BSHyKAYOY8KFGasLQejHZNdNj+nZkiRBbRRwmWpz8NtXNGDDhJoNduM3O
	 iQXkKn7QdSBPBqVDzcJNIS4NzHIrgtNR7fpxtWlxHhvXY21wAtYhLux2LZS+vy/atH
	 uVZgfeIBw6RZw==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b0081e51c5so6934911fa.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:50:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGNiRsBmRVVdxGNHii99t2NMnAZHKoX1KE5Jn2BZ3O1rMY0XAncZV5bQCXKC5gD37j34XkNaEZakZ1L7YU=@vger.kernel.org
X-Gm-Message-State: AB4q+uELNEwZGe9yHjuKLyUJi8oVoIWEtmNKcksrnnBN0ZMF7HRTZC4+
	duXIWhJSwQ73+5JjQu7d3QCrMywIQHPbalATjG2C5p5HqhNcfplzhnwoRcCu4+4yCG5Zy8mWB2J
	4wW44OLQqSvRJUPrdJ5bkuXer7T2r7TM=
X-Received: by 2002:a05:6512:3a87:b0:5c3:a767:375a with SMTP id
 2adb3069b0e04-5c3b4bbf542mr1714716e87.42.1796907037176; Thu, 10 Dec 2026
 04:50:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204140732.31223-1-jszhang@kernel.org> <20261204140732.31223-4-jszhang@kernel.org>
In-Reply-To: <20261204140732.31223-4-jszhang@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 13:50:23 +0100
X-Gmail-Original-Message-ID: <CAD++jLnbvh4aLxcMOb6OGE7QBTOkGSipDE-PwkD20=C49JTx2A@mail.gmail.com>
X-Gm-Features: Aa3M54o0JMqyUNNXhgr_0GSKI7mY_kj7A_F0hAYBaIduv4HMA235MWpCAbfKhuo
Message-ID: <CAD++jLnbvh4aLxcMOb6OGE7QBTOkGSipDE-PwkD20=C49JTx2A@mail.gmail.com>
Subject: Re: [PATCH v4 03/13] pinctrl: berlin: enable module build support
To: Jisheng Zhang <jszhang@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Lee Jones <lee@kernel.org>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, mfd@lists.linux.dev, 
	Richard GENOUD <richard.genoud@posteo.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jisheng,

On Fri, Dec 4, 2026 at 3:28=E2=80=AFPM Jisheng Zhang <jszhang@kernel.org> w=
rote:

> For Android GKI + vendor_dlkm deployments, where vendor-specific
> drivers must be kept separate from the GKI vmlinux and loaded as
> modules from the vendor partition, we need to enable module build
> support for berlin pinctrl drivers.
>
> To acchive this goal:
>
> 1.Use devm_* APIs to alloc memory, so that we don't need to care free whe=
n
> unloading.
>
> 2.Export two symbols which will be used by SoC pinctrl drivers.
>
> 3.Add MODULE_LICENSE and MODULE_DESCRIPTION
>
> Signed-off-by: Jisheng Zhang <jszhang@kernel.org>

Okay

> diff --git a/drivers/pinctrl/berlin/berlin.h b/drivers/pinctrl/berlin/ber=
lin.h
> index 7e7096842eda..8ff70d682593 100644
> --- a/drivers/pinctrl/berlin/berlin.h
> +++ b/drivers/pinctrl/berlin/berlin.h
> @@ -20,6 +20,8 @@ struct berlin_desc_group {
>         u16                             offset;
>         u8                              bit_width;
>         u8                              lsb;
> +       u16                             conf_offset;
> +       u8                              conf_bits;
>         struct berlin_desc_function     *functions;
>  };
>
> @@ -28,6 +30,19 @@ struct berlin_pinctrl_desc {
>         unsigned                        ngroups;
>  };
>
> +#define BERLIN_PINCTRLCONF_GROUP(_name, _offset, _width, _lsb,         \
> +               _conf_offset, _conf_bits, ...)                          \
> +       {                                                               \
> +               .name =3D _name,                                         =
 \
> +               .offset =3D _offset,                                     =
 \
> +               .bit_width =3D _width,                                   =
 \
> +               .lsb =3D _lsb,                                           =
 \
> +               .conf_offset =3D _conf_offset,                           =
 \
> +               .conf_bits =3D _conf_bits,                               =
 \
> +               .functions =3D (struct berlin_desc_function[]){          =
 \
> +                       __VA_ARGS__, { } },                             \
> +       }

What does this change have to do with the patch topic?

It should be a separate patch or merged into another patch
I think.

Also look into Sashiko's comments but seems to me to
be fixed later in the series.

Yours,
Linus Walleij
