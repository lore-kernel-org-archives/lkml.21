Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465380;
	b=CGfGgqRggEeN/K08XRVAphyu8B605D6FMuXq7+xNgNLqwwhg2eps7jXGH6mFYFW0AgoU
	 GsA4edGDVTQYBwo8RLvkhU2uu4JkBNr65EHq8LtSeXPPOKO+WtHKPcW0dDip2vPch5U+7
	 TkJBIa8FP9gb1VUe76PKUSvuP/CTEg3aJbTyINrYiP0MB8XUKgFv0T0hWxVkfth0mmix6
	 qk9ZMEy03j8iDwdTyIIVtOZY1koMocWkCFxcuoqm+RPX+4lV3Zekjdg8X7E+OoyqDCk9q
	 /MR52OgeYTjBRI/ZauzzKOR7K6mdhmPUKLc8gvA3oF8T0tCW1ZYWOliE11+VKTXp+rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465380;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:From:To:Cc:Subject:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=JKyNQ07R6j9iTLhdrLi/lTKvzbgaZ/79GEQyRcXd+aw=;
	b=MRiHJ0MKHkngwjKvh3BWnyDqwVa+tmWuUqqfgoAcA5j3gmiWBU4jMpbTq3Iarp4CYfKZ
	 O1nBK+h2rrjKIpDkA0tEt8mWvvQs1Kllvv8pQ0lJ2StHA6125NDWx28i8Kh5k6ISTvEyp
	 FN5hEa7UMwZFZgCFDYfDKZY2wfwZDBn83jsbkvPZM3pckEBDwPAuQDAJzniFptz4hA9ix
	 nKR4BDi82854tb7u7gJ7eb6NLVVISomVXwd0Lku/R4Sao3guHSvktBsXIWX7z4n/Dwjsh
	 BB9Z+K42KfsMkixr20iQwb5diPihkiiWLZJ9H19yI3MTcx90SSC0tNtSwKcc5DakDVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=jzEoIFIm;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD48606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:42:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DD48606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=jzEoIFIm
Received: from killaraus.ideasonboard.com (81-175-209-152.bb.dnainternet.fi [81.175.209.152])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id C8A322E0;
	Mon, 28 Dec 2026 14:39:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1798465193;
	bh=PGsCre9PwFUzidZkvgpBcR12kiE9FHnUFfygAsTheNA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=jzEoIFImzi3GFD4ZDOjdOw1qLx2trF8eORzpLc7TLySDcEyEqzafQTQQLKNlSWZTx
	 UXpRdsFfeLKOz1bukkQMJnrCvuUf/korVHK6zoMmFGzR8oit64l76QvFOuBKnKUnzy
	 GeMu1yyi0LheOvgWcMRHRHuGhrfGHvjNreIhJZMM=
Message-ID: <57a697bbd9b5b0e7459771184e9c8489@killaraus.ideasonboard.com>
From: laurent.pinchart@ideasonboard.com
To: Bingxian Yan <yanbingxian86@gmail.com>
Cc: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
 Michal Simek <michal.simek@amd.com>, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/xlnx: zynqmp_disp: use clipped plane coordinates
Date: Mon, 28 Dec 2026 15:42:40 +0200
In-Reply-To:
 <CAKoTxXPtHG3ch7qytx-D_fdKm=aZesh+-BL8qC7=YzGoUx-6VA@mail.gmail.com>
References:
  <CAKoTxXPtHG3ch7qytx-D_fdKm=aZesh+-BL8qC7=YzGoUx-6VA@mail.gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hello,

This is an automated reply.

You have sent a patch or bug report that appears to have been generated
by an LLM. The commit message, code and/or problem description show
little to no real understanding of the issue and changes being proposed,
and lacks adequate testing on real hardware.

Such patches or reports require a large amount of work to handle. They
rely on maintainers to propose - and often even implement - a proper
design. The probability that the author will learn from the experience
to improve their future contributions is close to zero.

As a result, to make good use of maintainer time and keep the kernel
development process sustainable, your contribution has been rejected.

If you believe the change you proposed is important, take time to study
the problem, learn, and develop a solution without AI assistance.
Answering this e-mail or generating a new version of a patch by feeding
this reply to an LLM will only result in your e-mails being ignored.

Please note that if your patch attempted to address an important
problem, maintainers or other contributors can submit and merge a
similar or entirely different fix without crediting you.

Your contributions to the Linux kernel will be welcome if you genuinely
desire to invest your time and learn. If you however persist wasting
maintainer and reviewer time, your e-mail address will be added to my
block list.

Thank you,

Laurent's mail bot

On Mon, 28 Dec 2026 05:13:37 -0800, Bingxian Yan <yanbingxian86@gmail.com> wr=
ote:
> zynqmp_disp_layer_update() computes the DMA dimensions from the raw CRTC
> width and height and starts from the unclipped framebuffer address.
> Plane clipping from drm_atomic_helper_check_plane_state() is stored in
> state->dst and state->src, so a plane larger than the CRTC still fetches
> the full requested rectangle.
>=20
> Use the clipped destination dimensions and
> drm_fb_dma_get_gem_clipped_addr() for the DMA descriptors.
>=20
> Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
> ---
>  drivers/gpu/drm/xlnx/zynqmp_disp.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/xlnx/zynqmp_disp.c
> b/drivers/gpu/drm/xlnx/zynqmp_disp.c
> index 0753236b9546..70621e62fce5 100644
> --- a/drivers/gpu/drm/xlnx/zynqmp_disp.c
> +++ b/drivers/gpu/drm/xlnx/zynqmp_disp.c
> @@ -1165,10 +1165,10 @@ int zynqmp_disp_layer_update(struct
> zynqmp_disp_layer *layer,
>  		unsigned int width;
>  		unsigned int height;
>=20
> -		width =3D drm_format_info_plane_width(info, state->crtc_w, i);
> -		height =3D drm_format_info_plane_height(info, state->crtc_h, i);
> +		width =3D drm_format_info_plane_width(info, drm_rect_width(&state->dst),=
 i);
> +		height =3D drm_format_info_plane_height(info, drm_rect_height(&state->ds=
t), i);
>=20
> -		dma_addr =3D drm_fb_dma_get_gem_addr(state->fb, state, i);
> +		dma_addr =3D drm_fb_dma_get_gem_clipped_addr(state->fb, state, i);
>=20
>  		dma->xt.numf =3D height;
>  		dma->sgl.size =3D drm_format_info_min_pitch(info, i, width);
