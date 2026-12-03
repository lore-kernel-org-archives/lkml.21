Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796256403;
	b=DJhK9faztyMvLhHcIpIOB2uqI1uQgAGHu9/iauOzwFuK9YdB6QT+/CwYkHcy5/BgDXmL
	 Uum/kMIKeqpPYNhhsqtoLV1/IDpqDOM8S1x1Oq4OuKUNBfsXNVjisiAau/1A5GW97LYtB
	 OAPB6+14Ibo5P5Gs32zLK3m7zcgF8doBHMrf+mSx7ZjDNQUFc2LReeTRiCQ2Dh1h/pPxq
	 Z8iqQqWxmgMB2uARzxe/MUW5fDnJHWY1lltrWEC/4Sij/XX5ennhIFkkFTsotr814nDMD
	 0vFtyfFXwyk4Kn+c274QfFgvm5lJ2J/T7tTGX/aOk+9HEjXAIqHYe/Pf6ekfT+g5u7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796256403;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5fHkrnk3EDcFSFXUIOAl1O9eRjnzBbumS+7jeNiilzo=;
	b=OLxDu3C1XCS6n/c2cCpE1RlBf6tDr63dQIgClAgiJhsHQEk2cnGFEQ+l/RtE1D1Zvc5h
	 2cPgcECmwEp7mbFY1s5rIxQ2A4qAGWpNoozEWThnBs183G49FA+0/8QGXi46bYZl2crk0
	 xQs3rq1HgNw4NXmHKY4QMSkK1NEDex2Yvfg2wdw8uAeW/AV7NxfyR6DeGVhXEJj8SkK9m
	 2L/5Mr/Gm1bBlqK+DgchH/8UQBqA/Iv1zf/ZJVsleq/wTKFfha54nHyYdWwHL8djzBHqF
	 t5aEUiRqBiBVFesK4izxg7i+fq0BPPI6jlXVZVk5aXP5i0hGNawn+yR2rv/tQzzQ9nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="B/PBfiYq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDBD7606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 00:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B/PBfiYq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 663F11F00896
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 00:06:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796256403;
	bh=5fHkrnk3EDcFSFXUIOAl1O9eRjnzBbumS+7jeNiilzo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=B/PBfiYqvqUKQlOQMiTdsIZ/C84UhQmoj3bsqOTunryADrPofB8xwhsiHyhIToGXm
	 EEuX6WsI9P2/JI3X0oNQbZdbLgbPeA9jH9eH+d7FYo/sbCsRLAr0G3fBqk/GaLgsQ9
	 bSS7SUhe+DEiIKPGubXJ+e9DnV2nYVWrjc1Wewbr9vrIXcv8v7xHypRJlJZ8Ch79ui
	 xqrBLO6jKijtwOQ8+3TXpkGb+1ZTRgdhoC+jC4jDGgcY8v+4dFGi/odxdv1qgBKhsv
	 SpGHDBfkibnkuZ28sDNb+ykOu3kmRK+BnUkKN0mYwtIZrwzZW4xr1t+hy4ALk6VKYC
	 qs5S1skSN28YQ==
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-170135e43c7so8024092c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 16:06:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGq3NWEMb1AfCFHH0myIp57hTBoSjmoBQOmRY7goCCIcaI91x4xjg48ZFNCwfgmUwBeocpeN4tGFWakJTE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+2fgTqI8bdXwxfQOOEL8i7wcXYHK8f7Sm5z7NBhoD0DuxJNrZO
	BpWZOTN3V57r9nGVHbaHu623KcycSv8rIllM4wZBXuL3lr6IGBkgVIjiO8VmmohBhiu9t/7gxr7
	00wMiE1coWxEIbr6reUmKlVH+RnEvvQ==
X-Received: by 2002:a05:701b:4546:10b0:1b5:a9e0:7f with SMTP id
 a92af1059eb24-1b5a9e00254mr13701264c88.6.1796256402889; Wed, 02 Dec 2026
 16:06:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126003311.49008-1-iasnezhkov@gmail.com>
In-Reply-To: <20261126003311.49008-1-iasnezhkov@gmail.com>
From: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Date: Thu, 3 Dec 2026 00:04:27 +0000
X-Gmail-Original-Message-ID: <CAAOTY_8wMdp6hhvjP6wYPkniKTp+HBx1COMLeWAV15bx6_1+qA@mail.gmail.com>
X-Gm-Features: Aa3M54rz9spgquZy1CMjSmv5NUSJBqPccEHriHEozS1toJaFbyMKkBPvj9D3nv4
Message-ID: <CAAOTY_8wMdp6hhvjP6wYPkniKTp+HBx1COMLeWAV15bx6_1+qA@mail.gmail.com>
Subject: Re: [PATCH] drm/mediatek: dsi: return tx_len for write transfers in mtk_dsi_host_transfer()
To: iasnezhkov@gmail.com
Cc: chunkuang.hu@kernel.org, p.zabel@pengutronix.de, airlied@gmail.com, 
	simona@ffwll.ch, matthias.bgg@gmail.com, 
	angelogioacchino.delregno@collabora.com, dri-devel@lists.freedesktop.org, 
	linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org> =E6=96=
=BC
2026=E5=B9=B411=E6=9C=8826=E6=97=A5=E9=80=B1=E5=9B=9B =E4=B8=8A=E5=8D=8812:=
33=E5=AF=AB=E9=81=93=EF=BC=9A
>
> From: Ilia Snezhkov <iasnezhkov@gmail.com>
>
> Per struct mipi_dsi_host_ops .transfer() documentation in
> include/drm/drm_mipi_dsi.h, on success .transfer() must return the
> number of bytes transmitted for write packets or the number of bytes
> received for read packets.
>
> mtk_dsi_host_transfer() currently sets recv_cnt =3D 0 for non-read
> messages, returning 0 instead of msg->tx_len. Callers checking for short
> writes against msg->tx_len observe a spurious 0-byte transfer.
>
> Return msg->tx_len on successful write transfers.
>
> Found and drafted with an AI coding assistant.

Applied to mediatek-drm-fixes [1], thanks.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/chunkuang.hu/linux.git/=
log/?h=3Dmediatek-drm-fixes

Regards,
Chun-Kuang.

>
> Fixes: 21898816831f ("drm/mediatek: add dsi transfer function")
> Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
> ---
