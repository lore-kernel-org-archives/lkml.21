Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255356;
	b=0NfV31NhapACa5O69WMSXrKQ6AlDK22cyicrwPmH/hkFxPBo+R5MWV+2ClXkKYEBuwv+
	 tIfM4T6kLR+0NGPdAUZB6FljGAFcL9c8osFowROQDRzW9DEA2fpKXY0ArsANEfA7Kzzvm
	 kpLkEHHOqKNcGRMF+fozTB/++aohwGlCiEyevmMJXEGoMgMSMOmafLei5c8mWO5CnUxMN
	 TgkycqzLY0/QD+Dt/P6jXdnylD1qQT80DzmlExJ80Lhc6I1jHyEoCIe9V4dPWi4UySZm5
	 Zphzg1j55hznVuve9zaIymXsD0VuxWgHdsyI1xseZQZqalM9MOTkdZdQwzID1h6IX2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255356;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5kT3bYEr7Z7X9riKet/y0D33QtxKDvIOk9Jukn+xOj4=;
	b=rfL65udd1Pw+LnlLVJataLkcZ5L+pwRK813p3bGdp+Ljvl1KzJM7bL/lVHbxkWs68/oG
	 pU4Ge4vG3Qvb0lmNaiyE0VgjY79EkOTttkTqyXDvRSYMLJg/Lp+QiLntEpJ4lifLqe2LG
	 RrfleIGzNmS0E8j/gkRhKlJrMKdkW/ZYflJGk7ufCk187NpAcRvEFouGXklkJdlxKiz6H
	 6kVr89NQYmiLPRPipb3mHxKvZTe6zmyOtp1v3AIQqFx8DpZ3PKG5MzLwNUoc583/WiGGZ
	 HR/ph7v2wP5as7T5+qG7gX93Rnl8uAndXZYHdDCPnVp/qKZYZsBwF1VNsbaHyUR4GfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LeIvzdqL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E1EF606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 23:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LeIvzdqL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3A341F008A0
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 23:49:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796255355;
	bh=5kT3bYEr7Z7X9riKet/y0D33QtxKDvIOk9Jukn+xOj4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=LeIvzdqLTdpuZQBGR1Vw62+k1bdM/FpDIroioYb5GbvBQjat0JVoGtugErUvQOgGS
	 2DNTeB2y+8XqwzjGwdDUSGf0MeGi+rqV0hJw11L3v9naognfNJBAMHr1qALDf9CAZL
	 evXs838/q3qsWfUj5g6d0joWmuNXRMrPDDXPHHUpIePk2MWGxXgKUQYBUyuSiW0k+v
	 SqvXUP4xx7BwWQMfS778eH2aaCrQqmxI6kSrjT+W4nXMAcofinwO9jPa/nNXeyoE86
	 O+jnSp3CP2ykn2g/Y7GO102T/BIt4JtJ8wq9Q2Y97HEq8NUw7if7yHQenenl2EQu1H
	 TtfAHCYSd3yAw==
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-170135e43c7so8000159c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 15:49:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGuLfP48QbL9sQoD8qyclEzFpZS2aBjxJbtGk1mKjpSFs7HD+M9EhHwyaqWJV4x1Fvm0mdPb8tfbvxJOvU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+QlzJ/stsvK7ezKM3iuRoRU4HAXpvcF45zLPkF1AoGC2IMjKEg
	InZwms5AGgz8eZz5TtJ4dvXfONrn0OZHBcW18Xv5z1c6rpk+rChE24MIh5p0wKBTdRZDrb+HiVM
	VaX3FbrthQ2otbKgb5/tTiUjMBXe06w==
X-Received: by 2002:a05:701b:4513:10b0:1b5:56d8:d596 with SMTP id
 a92af1059eb24-1b556d8d6fdmr40741185c88.12.1796255355071; Wed, 02 Dec 2026
 15:49:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119031734.2797802-1-haoxiang_li2024@163.com>
In-Reply-To: <20261119031734.2797802-1-haoxiang_li2024@163.com>
From: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Date: Wed, 2 Dec 2026 23:49:02 +0000
X-Gmail-Original-Message-ID: <CAAOTY_9L_+AObLcx6R6ALzoTVdY7WjpdiS2RD_RBt1wV62nFjg@mail.gmail.com>
X-Gm-Features: Aa3M54qxjp9a_dOmSuksdL0LCW0FJSz3uloNqX-0_Kj41ZQ-KgKn7dYw2_kixLA
Message-ID: <CAAOTY_9L_+AObLcx6R6ALzoTVdY7WjpdiS2RD_RBt1wV62nFjg@mail.gmail.com>
Subject: Re: [PATCH] drm/mediatek: mtk_hdmi_common: Fix clock reference leaks
To: Haoxiang Li <haoxiang_li2024@163.com>
Cc: chunkuang.hu@kernel.org, p.zabel@pengutronix.de, airlied@gmail.com, 
	simona@ffwll.ch, matthias.bgg@gmail.com, 
	angelogioacchino.delregno@collabora.com, junzhi.zhao@mediatek.com, 
	jie.qiu@mediatek.com, dri-devel@lists.freedesktop.org, 
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Haoxiang Li <haoxiang_li2024@163.com> =E6=96=BC 2026=E5=B9=B411=E6=9C=8819=
=E6=97=A5=E9=80=B1=E5=9B=9B =E4=B8=8A=E5=8D=883:17=E5=AF=AB=E9=81=93=EF=BC=
=9A
>
> mtk_hdmi_get_all_clk() acquires clock references using
> of_clk_get_by_name(), but these references are never released.
> They leak when a later clock lookup or subsequent probe step
> fails, as well as on driver unbind.
>
> Use devm_clk_get() to automatically release each successfully acquired
> clock reference on probe failure or driver unbind. Remove the now
> unused device-node parameter from mtk_hdmi_get_all_clk() and update
> its caller.

Applied to mediatek-drm-fixes [1], thanks.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/chunkuang.hu/linux.git/=
log/?h=3Dmediatek-drm-fixes

Regards,
Chun-Kuang.

>
> Fixes: 8f83f26891e1 ("drm/mediatek: Add HDMI support")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
> ---
