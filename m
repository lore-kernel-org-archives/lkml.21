Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798693691;
	b=mT17SSOVC5rmr/CWF16UyMQLMepfRFM6wuXr+vLBMHS8syoa81ObPeKXRixmUPKNGelN
	 hVWxAFn9ZenV+18EYN3rCQhpb5SorWMM2kjYHEOg2aLpaG4bbjPMP8c7W5DZ4TTpyneZi
	 KGqqCWDFVkp1SCHR+bplyaibmLlJ29aoytcWxE11YD43/Nz2Ilk61pLzBBCRAczp6t4kp
	 P5b05bfwKxqnXvvPMuqI3KslMLkDLuC+A8otZser9P29GU1A5hKka+lbV7EIupRJ58es9
	 0A/OczQQvpGvvL4dxT25vOxeTEVJvT+JER+XA89rzqJF1bb4tn76uoqQuH68xIjCWmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=A4sYmNg2IM/uzercDe4+LLnZ5k+SSqFKJCYbLX6wZrA=;
	b=oSKsce2aO98insK+I3gl/U74oYyVWGozESWFQAZgpLcEj6mT3+nVJRVoSdHkRSMjWXtY
	 wIVNhEfXT4TkZ+mE0C+vZTqQ4HO3Ju1Mek3azoV9yHx/wzonmqtAil16bi8t5IQWhyOps
	 wFiNBjGZ78jRwRwoPWNrf0kEcOISQEGAPQxyigpVQmabYS1Rr3MFJWiVSIu5ElabNcWiK
	 i8cuveRWjVAfFrEBkMnvKkfqlcucZZcFiAWSTAGmRKD7l//tJ+OAkh217Gq7FNDeU88h4
	 zRo4AcVIdF61lssRF+BjbFrEEa1fbO1jhE/LQKaQdhOO9NBImWgehIbnfDz4XcHq1YA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=null-ptr.net;
	spf=pass smtp.mailfrom=null-ptr.net;
	dkim=pass header.d=null-ptr.net header.i=@null-ptr.net header.a=rsa-sha256 header.s=google header.b=oaVIMHiy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15906606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 05:08:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15906606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=null-ptr.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=null-ptr.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=null-ptr.net header.i=@null-ptr.net header.a=rsa-sha256 header.s=google header.b=oaVIMHiy
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f1da282e4cso5431324e0c.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 21:08:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798693689; cv=none;
        d=google.com; s=arc-20260327;
        b=sYUD1LHtpJWyASjbMmNl8pG+GohDy/E25dxywRKH19fvEURTvoyVrUeUVCTqfUp3Xo
         qjJVauIvZoE1TWXtIGz7yBUOX3npDMgI+IbLJBGl++TrwAjXQj4hlxm+3IkyrEE5yMAJ
         esXvuAChsI14kkrUpB4R2v8p32GjY2AG8zZohMkkoCbEHucXuwCXc0DelDf2mbYV/+/2
         4pZlLcX1hxqk8x8JdFoiNSKLcKSRxgN6TFI4UD9IRsf6SD7KocQ3KK2ZWOHAYVeg0Q7W
         bBOGuVNdz51CPuSCiJwgd5fKbUshVI+CqFrRM/8w+p4weTWFbZ4YN0qf2F4QAyYGcKxT
         VOhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=A4sYmNg2IM/uzercDe4+LLnZ5k+SSqFKJCYbLX6wZrA=;
        fh=fIjkLNmNrWx6CiLYYF1UcUu7MavT+lCotekJGH5tyng=;
        b=gIrz46KJ0yMgRumyZbKDdDW2yhe9Hb6ildmJREVF6kc9Ucz+x9G8tg/Y54+Gj0aAIj
         nZ7Wh1GMsUPHFytII1hs7VxLNaA1AVmf2EJsSJnFBzR9dRCv7RYAwq5WyzBUde7NyjCZ
         VGlXpPBSXBb0YuxBGvLTiIAMxH3bPrX1YJgJH/huPJ92c1tdrJDaZZqo2jchLUoBuKbR
         xjpQQOlmnM64VLx0nDiDJ9kjqnla3ObG5LQLy/Mxzar1NB3mu3XPBYxiR8d51GPDzj6x
         BhpBCmlXIiUabgYaR+SUOpMyJSv2oDPPioD38TskT1qDKwdhhEJL5LzS1r1ZM4HUtVL1
         lLcg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=null-ptr.net; s=google; t=1798693689; x=1799298489; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A4sYmNg2IM/uzercDe4+LLnZ5k+SSqFKJCYbLX6wZrA=;
        b=oaVIMHiylIcrnwiDa9BNxNyp7M+hFpFh1e4bi1gRgBlR85HENZl0W8He2hLmSnww0k
         E9AwkeU3C4QOFfFb97K/WFkwzX6yl2t6/BufhIyAPPT5THXuazEcgCzuKv2WOfw9//H+
         HhxTE0NpijbZFA3EMQ3RFamvxqI5eKXRtnx2r9SB8gh57nvnUdqRPXyUdfsw2pEF4jjR
         dCmcZIZS1HZSt1Tx+W1Q55+MieK+4p2wvgaDWcVgZbv6w/MS3ovcYSwKqiJYz573dDHT
         KVtdd1f3UKxF0dINX86W2+VWHxo44p+C9T5jQ9SZ/hiED37YuOkO6kpVlQwTe6fIDtw0
         aS4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798693689; x=1799298489;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A4sYmNg2IM/uzercDe4+LLnZ5k+SSqFKJCYbLX6wZrA=;
        b=0ITlKVU0KOKpihqtNgSltGudP0ogJ+0k4y89tio9u6Vri1dLNJ5l0hEEEl5iKp70iE
         7NPnFqkwEBeeqdhXuXctI8E7yU1YftTn3/tztDcSHfqsET/gp7NNy40HgJuzFUan3IUx
         oxSxNaUmtnf+/jhju6V1ZxSjnERqHArNzja7PcKlBTLYwMDKgU07WozByXJ7IxsVfbOA
         PV5cE+K5XwEfKJ8lgAZIw6q/7Fc+NCvzwtcqjCKBp7JN0dsuYkl1ar7PhzfkkB4UhEd7
         7Ji43QLueJfrYo3thO1PM54cYa+3NS+h+Eta/oIwuCqI9OMngsJBgnDDn864GjJNpisD
         6wcw==
X-Forwarded-Encrypted: i=1; AL+hErEhLDFFu9fHYYBazWEPb+uNPtq81ptaqlfOxvRJbuaLZ5zBeNjKZ2sRwdSRAyR0sPnnB7RWpSjydceH3x4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHz+S1Tv59jTsaRxlDua0sR5FQP/S8cjwXzQvCrqJqw1lWmlZqm
	WAz+5bYELJf3JGGp+uz/6sP2yYFSba3ArmBXIvmNwYONm6tuAOCn6uRPi4dDwgUuVQIlsS+pjLK
	M0IdimAwOP7gaxEJWABYXxgy6lG/Q6VtgJNGmzb6daswBpMqGFnYtcQwN1A==
X-Gm-Gg: AZFdTZfswqVeWZGsaFZwD/q864H81R1bKVPtuR67L1F2Cd73X2xIwfTvUZkp36tbIFg
	C8NMTYZc5GvtLrcqhav1PVjkBi88N780rMfmoPhiAEOl3II+8sMAM0VchaFiOBEA32DxDzy2igh
	SXQRmXQZzavWozJTHNU/48puSPpbdLG+eTxEAF6Kv6rDVP6njeq0FErH4VJu6Uu834hTf98RXYb
	0hCPeLUhxE22fNIHG0ogEe7U7+1srkLtj6M/mBQDHak1aPnwzcZ+4uaQxbkO/mof6AgukJVBDx5
	PvEe46pUxgG3jBgGVPYw0uPrHIyy2LzCW4IiJxVrqT20c4ecpP10S/k7reyUjG0gsogfZ4wP2Ro
	qFm4ZPLXmCwLdw6Y3SDhwoGx2IX3UE84IrVNQHGRK3I5j74Um8b0vBY54jNrHHpOQCAZFLQEW7r
	2ztpxKQrPzQiKi
X-Received: by 2002:a05:6122:2984:b0:5f1:d88a:d905 with SMTP id
 71dfb90a1353d-5f1f2486341mr6702852e0c.19.1798693688954; Wed, 30 Dec 2026
 21:08:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1794666330.git.daniel@makrotopia.org> <20261230113702.1817047-1-b2rancourt@gmail.com>
In-Reply-To: <20261230113702.1817047-1-b2rancourt@gmail.com>
From: Dustin Lundquist <dustin@null-ptr.net>
Date: Wed, 30 Dec 2026 21:07:57 -0800
X-Gm-Features: Aa3M54qiFasCC7imk23rgk4bT-Pcs5xEgt886SF1L1lStKkJT_am6Xi3E3WLQWg
Message-ID: <CAM=UhHtsjbFM0Lo1AHZWs3MpGdQ9Y9oLZRziGWaJsH2Wo422WA@mail.gmail.com>
Subject: Re: [RFC PATCH 0/5] media: rockchip: rkvenc: Fix and extend encoding
 on the RK3566
To: Benoit DE RANCOURT <b2rancourt@gmail.com>
Cc: Daniel Golle <daniel@makrotopia.org>, 
	Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
	Detlev Casanova <detlev.casanova@collabora.com>, Heiko Stuebner <heiko@sntech.de>, 
	linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Benoit, Daniel,

> Patch 1 probably matters for the RV1126 as well, as Rockchip's MPP sets t=
he
> bit on both variants. [...] I do not have an RV1126: could you check it
> there? Patches 3 to 5 apply to it too, and are not tested on it either.

I tested the series on an RV1126 (GL.iNet Comet, GL-RM1), on top of RFC v2
from OpenWrt commit 5dfb7451eb7f, with a 6.18.71 kernel.
I needed a one-line build fix, as v4l2_m2m_buf_copy_metadata() takes a thir=
d
argument in my tree.

I encoded 10 generated frames at a fixed QP of 24, decoded them with ffmpeg
and compared the luma with the source, at 640x480, 1280x720, 1920x1080 and
2560x1440, from NV12 and UYVY, in H.264 and in HEVC.

Patch 1: the RV1126 does not seem to need it. I made the bit switchable at
run time: at all four sizes the H.264 streams from NV12 are byte-identical
with and without it. The luma PSNR is 38 to 39 dB either way (the source ha=
s
noise in it), without decoding errors. So the bit does no harm here either.

Patch 2: no change on the RV1126, as expected. Two runs on the same NV12
pictures give identical streams at all four sizes, in both codecs.

Patch 3: YUYV, UYVY, RGB24, BGR24 and XBGR32 work at 1280x720 in both
codecs. I only compared the luma, not the chroma.

Patch 4: the parameter sets are repeated before each IDR picture in H.264,
and ffprobe reports constrained baseline. I did not test the repetition in
HEVC.

Patch 5: confirmed. With 1920x1080 noise and a highest QP of 32, the first =
I
frame fails with the default buffer size. With sizeimage set to 3110400, al=
l
5 frames are encoded, in both codecs.

HEVC wider than 2048 pixels is fine on the RV1126: 2560x1440 decodes
correctly, 38 dB as at the smaller sizes.

These were short generated clips, I did not test live captures with the
series.

The tests were run with the help of an AI coding assistant (Claude Opus 5.6=
).

Dustin

On Wed, Dec 30, 2026 at 3:37=E2=80=AFAM Benoit DE RANCOURT <b2rancourt@gmai=
l.com> wrote:
>
> Hi Daniel,
>
> You wrote that you would test the vepu540 variant on an RK3568 board befo=
re
> the next version. I use your driver on an RK3566, to stream an HDMI captu=
re
> in H.264, and these are the changes it needed:
>
> - H.264 pictures are corrupted without the "cross lines" bit (patch 1);
> - the motion search uses the RAM layout of the RV1126 (patch 2);
> - packed YUV 4:2:2 and RGB input (patch 3);
> - controls that applications written for other encoders expect (patch 4);
> - the requested size of the coded buffers is ignored, so frames can still=
 be
>   lost when the application limits the QP (patch 5).
>
> Patch 1 probably matters for the RV1126 as well, as Rockchip's MPP sets t=
he
> bit on both variants. On the RK3566, streams up to 1920 pixels wide decod=
e
> without any error although they are corrupted, so the problem only shows =
when
> the pictures are compared with the source. I do not have an RV1126: could=
 you
> check it there? Patches 3 to 5 apply to it too, and are not tested on it
> either.
>
> If the driver moves to the DRM side, I expect patches 1 and 2 to remain
> relevant, as they are about the register values.
>
> The base is RFC v2 as found in OpenWrt (commit 5dfb7451eb7f, patches 183-=
03
> and 183-06 for Linux 6.18), ported to Linux 7.4. I did not find that vers=
ion
> on the list. Feel free to fold these changes into your next version, or t=
ell
> me which tree to rebase them on.
>
> Tested on a BigTreeTech CB2 (RK3566) with Linux 7.4, by comparing the dec=
oded
> streams with the source, at 640x480, 1280x720, 1920x1080 and 2560x1440 in
> H.264 and in HEVC, and with live 1920x1080p50 captures.
>
> Two problems remain on the RK3566, with or without these patches:
>
> - HEVC pictures wider than 2048 pixels are wrong, from the first frame:
>   2048x1152 is fine, 2304x1296 and 2560x1440 are not;
> - for pictures wider than 1920 pixels, two runs on the same pictures give
>   different streams. In H.264, and in HEVC up to 2048 pixels, they still
>   decode correctly.
>
> This work was done with AI coding assistants: Claude Opus 5.6 and
> GPT-6.3-Astra.
>
> Benoit
>
> Benoit DE RANCOURT (5):
>   media: rockchip: rkvenc: Encode H.264 slices of several rows correctly
>   media: rockchip: rkvenc: Size the motion search RAM of the vepu540
>   media: rockchip: rkvenc: Accept packed YUV 4:2:2 and RGB pictures
>   media: rockchip: rkvenc: Add the repeated header control and
>     constrained baseline
>   media: rockchip: rkvenc: Honour the requested size of the coded
>     buffers
>
>  .../media/platform/rockchip/rkvenc/Kconfig    |   5 +-
>  .../platform/rockchip/rkvenc/rkvenc-v4l2.c    | 120 ++++++++++++++----
>  .../rockchip/rkvenc/rkvenc-vepu541-h264.c     |  48 ++++++-
>  .../rockchip/rkvenc/rkvenc-vepu541-hevc.c     |   9 +-
>  .../rockchip/rkvenc/rkvenc-vepu541-regs.h     |  26 ++++
>  .../platform/rockchip/rkvenc/rkvenc-vepu541.c |  25 +++-
>  .../platform/rockchip/rkvenc/rkvenc-vepu541.h |  21 +++
>  .../media/platform/rockchip/rkvenc/rkvenc.h   |   5 +-
>  8 files changed, 222 insertions(+), 37 deletions(-)
>
> --
> 2.56.1
>
