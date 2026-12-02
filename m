Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796254624;
	b=uYcfb3y2NHFJHsFGRueywq+34lAXRJY2P46YRpt+yWxpjeANU+ZjOiUf6vXKZ4HmBGdu
	 Nw2hkLVoYO7WamQmsPCQrhZZ6m4hf6mKFFU/usZDw9G5jJrFW4mfUM4ETQ3kBE9F7Gf4J
	 zdPyK4t987Uudz1OHp0TmVu4V2vcAwgAHXis5qGcPsh6lco2D/4+MdHvWLGtlVaYJPCdy
	 fNcej2/eLQkbrue5W91sSV2/6XIqk7kdZni7VVbMmaSjtRqmz0HSOmKXEKQhGKLZv4IoC
	 PEfwbXtjyXmbVJyHm74/jCPoUrsOhs6oLi6r4u69igd2RkDVwU5HhQ6fO848tSJGqAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796254624;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0uiTnwm8B1nkluo+nHVNzD4nC3pRTfwRJl/zxPuvM/Q=;
	b=pZdXsjGSy5cnB38536yWxKGGuvWt4mDjlLW54YkRoiEOfDxPrvxUmd9hhDMryZKpZ8As
	 +PatA3TlemYGcoRJBwxymNmd9UxRZxuOT4gL5Kmr444xSUVaAsgjZdOyv3wTg/EKJOKl1
	 PJS2zOglbkQqbIUHFr/skDFmyS0cTLM1ty+XPoNna4/TD43aYytD4ngNB45ZhV9OLHu52
	 Xvhlu3cN7ce4ceGrX4aw5vA5hdTuF3fN4IR3rk084Dlh4tQ3TFrIC2Ud39KmTZHY4VTMy
	 DP78U4codPlJjhL81DcL3saIMSGiljpDsBgLxRXFkk5wgPGN3ThWgfESSscPeLTEVrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LkmBBC/o";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 283B6606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 23:37:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LkmBBC/o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 003C91F0089F
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 23:37:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796254624;
	bh=0uiTnwm8B1nkluo+nHVNzD4nC3pRTfwRJl/zxPuvM/Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=LkmBBC/or+Wz1zXRScwR0MC8hUuSLPAQVynvFgEWYsYHIhnBYk5yn5iMBHqrOkrQC
	 C0c+EslvAKWPIBbbWFwq3SzVFeX1OgQPe05RNR7MI/ksl7l6lyjTwOHyJ0lipYDLPU
	 r88y5bdBqLwDX/MfyNkrWjAr2Mr7bocIp2swLqmUf8lut3QdHSmEgMuFrR/NHStkad
	 EZ03MuwZUrFz2bviLWohj2Qz+ikmqv/1/JcEtvaw27ZXP/9zPykcMwHx68Ty8wRIkY
	 8rb4E8DOYnThsTddP46JE3n8E3Ur1B8epTzXLmmI8VrYDzQSm25J+zqmjoPskUtQfX
	 ouwxeVCEof+Fw==
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386c71feeeaso11660903eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 15:37:03 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHnSrhhA7ekXTtjbW7qD7QKhXRUsOaqXsbwi0F6LV1ecRkvw56THX49RGpvlmeGtcAcCFSAKh+ozddxRNA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Buz7opgVer3AdFmqvmYgF0oSaj8UeqoVfMAZsAAc2pOHElDUQ
	i32baxnK8RRmPFhYNRRKz8/xJYhO5bLDOpR+oEhcgTs1S14IgnBXvzr5NgnwGUFQRUZgLRuoTGG
	4ddzVRDnjjPxops6SPMazZ2P58lJIFQ==
X-Received: by 2002:a05:7300:6782:b0:387:2e08:8085 with SMTP id
 5a478bee46e88-3872e0883dfmr5705905eec.31.1796254623326; Wed, 02 Dec 2026
 15:37:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118-mtk-dsi-irq-wait-v2-1-8bda52993c6f@mediatek.com>
In-Reply-To: <20261118-mtk-dsi-irq-wait-v2-1-8bda52993c6f@mediatek.com>
From: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Date: Wed, 2 Dec 2026 23:36:50 +0000
X-Gmail-Original-Message-ID: <CAAOTY__hqW-dynUV06wrAhR5iW8fjmj4B6zCBoftd7qhc6Kaqw@mail.gmail.com>
X-Gm-Features: Aa3M54qHaUVu3rc7VeltDcyEE7jHLbnIvV5hzSbX77b-Or5-hlfKONvqIdpSvTQ
Message-ID: <CAAOTY__hqW-dynUV06wrAhR5iW8fjmj4B6zCBoftd7qhc6Kaqw@mail.gmail.com>
Subject: Re: [PATCH v2] drm/mediatek: dsi: Don't let a signal cut the IRQ wait short
To: zi-hao.huang@mediatek.com
Cc: Chun-Kuang Hu <chunkuang.hu@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	shaoming chen <shaoming.chen@mediatek.com>, dri-devel@lists.freedesktop.org, 
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, CK Hu <ck.hu@mediatek.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Zi-Hao Huang via B4 Relay
<devnull+zi-hao.huang.mediatek.com@kernel.org> =E6=96=BC 2026=E5=B9=B411=E6=
=9C=8818=E6=97=A5=E9=80=B1=E4=B8=89
=E4=B8=8A=E5=8D=889:33=E5=AF=AB=E9=81=93=EF=BC=9A
>
> From: Zi-Hao Huang <zi-hao.huang@mediatek.com>
>
> mtk_dsi_wait_for_irq_done() waits for the DSI IRQ with
> wait_event_interruptible_timeout(). If it returns early, for example
> with -ERESTARTSYS when a signal is pending, both callers still treat the
> command as done, because they only handle a return value of 0 as a
> failure.
>
> On an MT8196 board this led to a hard lockup during shutdown. The wait
> returned before the IRQ arrived, the panel disable sequence went on and
> restarted video mode, and the late CMD_DONE interrupt was then handled
> by mtk_dsi_irq(). The handler writes RACK and loops until DSI_BUSY
> clears, but DSI_BUSY stays set while video mode is running, so the CPU
> never leaves the handler until the watchdog fires. Forcing the wait to
> return early reproduces the lockup every time, and it no longer
> happens once the wait cannot return early.
>
> The wait synchronises the driver with the hardware, and it is bounded by
> its timeout. Use wait_event_timeout() so that it only ends on the IRQ or
> the timeout.
>
> wake_up_interruptible() cannot wake a task in uninterruptible sleep, so
> switch mtk_dsi_irq() to wake_up(). Without it every wait would last
> until its timeout.

Applied to mediatek-drm-fixes [1], thanks.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/chunkuang.hu/linux.git/=
log/?h=3Dmediatek-drm-fixes

Regards,
Chun-Kuang.

>
> Fixes: dd5080a54df8 ("drm/mediatek: add dsi interrupt control")
> Signed-off-by: Zi-Hao Huang <zi-hao.huang@mediatek.com>
> Reviewed-by: CK Hu <ck.hu@mediatek.com>
> ---
> Changes in v2:
> - Drop the remark that the wait is not made on behalf of userspace, since
>   a userspace backlight change can reach it (CK)
> - Collect Reviewed-by
> - Link to v1: https://lore.kernel.org/r/20261118-mtk-dsi-irq-wait-v1-1-20=
5f25fac8b2@mediatek.com
> ---
