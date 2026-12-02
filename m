Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255900;
	b=v/5h5JOFowkkFnFbecrmdFfblxTPtcSZ8f4/D06PdVTj4QGf3v9d1qP26rekFpHaA280
	 asL2GH8cdZF5qxiOyWmMycgZiuwEcQhnGRYQJUFWDYmjJCEeFesDItGAISzg2iOYeYUbr
	 VmxTqJr/m9RCDsfQ+d0n7Wu5hZDrcNbErNbAPmV9iT5130VG62TizwFX/9C90siUiIi+N
	 c02cPM7sY10mf5mY6EyYQhbnzW4uLnmvXlIbO6pnqThJ2HlvutGUE3c9/sIXWzg8hE3hB
	 sdhsNovodqKEWZCza5ljy80exlZclVKN7CpblViwukNseK0ok1kfdKKEq5lJJW/ldVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255900;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UTe9gb+C/W+zKjlAGPxf91TYUy0vCtRN4Ct7fyewFyw=;
	b=pVnamZHuQCj8nTrOJrgUpiOu3xkyfkXyREdPncxZMhAzSGOcW8h5bU0O6edsomEyRjG4
	 TgAP0PUn74LMbVKne8Eg4bIqCse66NcbGzhTofTbrciGmzMQJS5ZyEnoQeV1Jm9eNUBEO
	 kx8jDSXWmy6G+ThaVFiJvomHKYWOxYw3y8FiO8I8bn1vD3c6GCikFkltGJetUJ6ZZWlvw
	 /wm2JJEXHplTMNmv2p46nu3nVp/XS5JWGHuYSOCuKx6bYszwiA9vba4Lq7oJdht0f//TU
	 e04SH9wxEEjgiDpxkeY9qO5r6dNQ9trEajdK6lInsRRWXfBDazQeEdXhVw0AEeRUq2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lKhpEf1t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63383606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 23:58:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lKhpEf1t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 054261F0089C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 23:58:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796255900;
	bh=UTe9gb+C/W+zKjlAGPxf91TYUy0vCtRN4Ct7fyewFyw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=lKhpEf1tV2BvQcIA7GARFFmlWqTM8lacb+YHFNQlJ1KTv19/z3P4Exl9PeXaybs2P
	 yaHJI5AfxAqkU6o+SL1wA7Y+Q7tPRSY8Ne7fDhK8zwAsAfN4GK8HYXnTWCJWhFRJq7
	 o3AQwwfnR+pLwNHAdFfnG2b/5gLODHiYM29r3fn4bQUp+mtrIVlcPUKv1AKuPKGBQ5
	 UJxSsDmPQK1/S4r7sjv6qOueQg1S1lIGsJIBU7ylprN4EyFH2INocN6ESnp+Y//K/c
	 od6GyN9Hfu8hzJFy4Oh0oxIpxH8230bO35lCXyMveqwoBVG34uOQjQoIaoo4GwMSUE
	 QjaSgb43y2tdA==
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so9303837c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 15:58:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEovL1lxdVG0Dze/S7DCqAbnzFMm7QIg18MmePo01eDGpfp7jscaPXc7JIfCCEwox4jwGk5WxWPfXDom5s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/lcaE3WdR3WZW8SkD9js66NRwxsTSXjl17nPAwHkv0ske+GtPs
	JqMpW9mO078mZ9/SaDexAZ6WGAgiQ58U9JJspfAx1XoRg9qLiWLlFiLJ6D6errqtZ3mPiQ9COIv
	RuBJvYnnw9eQNm87yERCjnmgG241lgg==
X-Received: by 2002:a05:701b:42c4:20b0:1b3:aa92:b183 with SMTP id
 a92af1059eb24-1b556898c1bmr42042608c88.15.1796255899401; Wed, 02 Dec 2026
 15:58:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119171053.1537233-1-irogers@google.com>
In-Reply-To: <20261119171053.1537233-1-irogers@google.com>
From: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Date: Wed, 2 Dec 2026 23:57:51 +0000
X-Gmail-Original-Message-ID: <CAAOTY__rOx4L3Ta5q9PMZ2_XdNxQ7KDWxov-ACxPrGFaRPOyyw@mail.gmail.com>
X-Gm-Features: Aa3M54oGpVJjq_FhI_909e4W8rQYCQ1Gbv1B6Tt-YytXq7STHZvNbW_JQOXzZt4
Message-ID: <CAAOTY__rOx4L3Ta5q9PMZ2_XdNxQ7KDWxov-ACxPrGFaRPOyyw@mail.gmail.com>
Subject: Re: [PATCH] drm/mediatek: Initialize ret in mtk_drm_of_ddp_path_build()
To: Ian Rogers <irogers@google.com>
Cc: Chun-Kuang Hu <chunkuang.hu@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, dri-devel@lists.freedesktop.org, 
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev, 
	Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Ian Rogers <irogers@google.com> =E6=96=BC 2026=E5=B9=B411=E6=9C=8819=E6=97=
=A5=E9=80=B1=E5=9B=9B =E4=B8=8B=E5=8D=885:10=E5=AF=AB=E9=81=93=EF=BC=9A
>
> of_graph_is_present() returns true when a port or ports node exists in
> Device Tree even if it has zero enabled endpoint children. In that
> case, for_each_endpoint_of_node() in mtk_drm_of_ddp_path_build()
> executes zero iterations and 'if (ret)' evaluates an uninitialized
> stack variable, aborting probe with stack garbage.
>
> Initialize ret to 0.
>
> Found via Clang -Wconditional-uninitialized on an x86_64 allyesconfig
> build. Verified by building drivers/gpu/drm/mediatek/mtk_drm_drv.o
> with LLVM=3D1 W=3D1 (-Werror) and -Wconditional-uninitialized; not
> runtime-tested on MediaTek SoC hardware.

Applied to mediatek-drm-fixes [1], thanks.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/chunkuang.hu/linux.git/=
log/?h=3Dmediatek-drm-fixes

Regards,
Chun-Kuang.

>
> Fixes: 4c932840db1d ("drm/mediatek: Implement OF graphs support for displ=
ay paths")
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---
