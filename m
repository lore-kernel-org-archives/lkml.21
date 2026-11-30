Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796057907;
	b=FVW4nVrKLXeQ3lyHMvDKt57p5ZUoeSEUIzw+6rW4BxYh3NoFggkUTqzzamnVejyqCjj3
	 RgU3sgWog1Bwx5O51hawilE3vDHNfDfPaZMD5e5z5xo0PUteZBsuTMsLbZCvnHcUwk4aH
	 Jr6wu317gn6wsygNIzHC5XSGGjY5FcQ0hfufrV8yOgeYlBUwbi/phI9EpLGAHwyg9Pxiv
	 eeJF3gq5KsndpG1sNtcY1hvcHUEeG24yzW5u+xcG+tYJlSijDPgKx0nUE0ERhbwyuGa0p
	 R8KjxP+Td/O70XDe3rT3Du4Nyc5jIC9uygjfUp4k5wPMZetTrd6mOFF/75GCThxVmpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yT4tLJoT/XHQlb41LRY2G/PNNgAKTmXa7CWSXYDNAVU=;
	b=GwHiVOVyUexyuNO9nmkzZWMyNVuCKp8Bx6UUMl8K8wKWtc+MHdXyXxWxcF0iMd4c8gQc
	 ER9WtGgZwuVZ+tTQ876R6dOn8z8UiuuznH4ymKUJ0gwIWN4sZ4HJn7eWh7IBKOHmHn+Na
	 HOIkpfm78tonFN50Kwf17k9fFQHGmdR2zUsZPNknfjhMXwjaLGowY6c80tYJj0Ng8DooC
	 xe0kxty4eiCe0ldNjJT66EAxxf781Itde3ASHhdFJPeYvgnv03iNhveV44ar03dAiFVlD
	 UlOyQULrMC4vUJ6p1FvtE5Ll/m7l8/k0C3kTh08I1DsKyknxT+FFQl/Uv+qQhgQYDhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aNLoS+9Q;
	arc=fail smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23F0A606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23F0A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aNLoS+9Q
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-4af81963f35so7650277b6e.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:58:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796057906; cv=none;
        d=google.com; s=arc-20260327;
        b=j3vqNrAv3oe4SRj/6VhGFusBJbhi+4sj+VgNZuvapmWFYnReWXYBVRNYvXuHchfqmV
         CPfgsaIF7pO5XlodjfMPJMMjRf2Fpd5MsVx27+RsjPRCZ0zo9RJnIMlUTuLS4LKgHvwx
         7NpKFOakrmEppqnBMB3u7Og0GBVTR3n9HMnywmyliNusFRqfa10uEoVhLAoexdXnarT4
         xTdqCWhDmHcG0QlJBGV+7m4bZoXi8cBFabGfS3RUHjxlc6lE11B2Vqy/WAQ0IW3wj5tF
         dFx3lJPD48+XMQqakreErS37l0E+MyTKTovhtgRZjMzRezlcAxq0zUhGaDbwQs1wFqiz
         uGRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yT4tLJoT/XHQlb41LRY2G/PNNgAKTmXa7CWSXYDNAVU=;
        fh=KMXXC7SybhEDXb6vahWVhlPcMhHCr2pVXGjJBXSWzzw=;
        b=p4ZwOplqrSeQJRrhP6rIeR8QfU7yLhcA0L+2s+qvcyPE/L3xQ9piY+Z+kenyXc56CI
         FfnrkEAPFyj2mt5CUXkqFntScDvb+0vslfUICxOJU7f7RlPTmO+xslhSga342eDsgO+c
         DuZNDPARfLSs68IHL9rjEc2A9QF+kZftQic5iPmBy53jsl/DZt1X9CWq2hgVG3dYgmbF
         kqqGFVrK3FsB8jITdaoHJ2eo5zbHJeTxm2hKQE8JsFwzbOqAflznkqw65fDNnIqll9EG
         CL/DG50NWltooGRmR9BhqYWzMOk4Ycxxa9GxQXCmvMrTznEjjb3lp3zKC0mG9CVuKIBx
         84eQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057906; x=1796662706; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yT4tLJoT/XHQlb41LRY2G/PNNgAKTmXa7CWSXYDNAVU=;
        b=aNLoS+9QFrAdPOLoED6wL2VwrGEaHBAjata6dz1Ov9DG5i+lzfFNOPOaNwiNBsJ/fE
         Du+VOq2TDgUberwnw2wvTpubdliByMpYiv/+MGVJen1DQxj5eOmzx10qQxOdyrajWsN3
         4XGkZ6xkocDt+n43e1DCGFR7fzgHs7W++p3Oqv6houg1ROMBS6uiaYl/NtJWA0gAa2Qq
         O8OEry00k9LAK7GP37dkAs2DEGz0hxiISLz0lLCl+rOksIaca659MLTMUAJU3jziwW8R
         4aIqvbTarTSacKZaj08mknG0tcun9xbCpJiqKx5pWH0GSo0ZdLM/0hvX3Y4ezMLQ/UUv
         GHHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057906; x=1796662706;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yT4tLJoT/XHQlb41LRY2G/PNNgAKTmXa7CWSXYDNAVU=;
        b=YGd9ZUDPEePAqLk0HJZkszjTdLLjlDgTCCgcx59L1hTQWccRZB1OfdeJ8AEls9iorE
         9SpQt6yktXvPX+VYGgrUrJo6rO72jjQG6kjRrwCk7gKve27rXkMS+PboQg8A+jhMwXQO
         MBQEy4dP4SZaOeHhTTaBET6Wt0zY7/PyQ3Ci8cZdIUCYOQCby39ExIQVXty9BleAexL8
         S9osFCxudtGkYAqRPLAp6BXUnpd7zvwdlCMc9c7zlGpdeQAkptIz/3fcLeFOW+DZiB2o
         /U6jfFcr/TzZOi6EWhyPB3w9ePqrAx5KFtwlPVNjhMn8nLxO7IXaA3+jjcrCq56k5W3R
         pNtg==
X-Forwarded-Encrypted: i=1; AL+hErGxmGUaaz3xwM7nr3NcMoEZsSIpfce+h0QGjeCNTiRzDgO87Yzt1lP47Hid5AC5D2U2q7eLL6hY1TvIVJc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8HMlaShQA5S19r1SYq95Wtex4/nfpb+5puM0y5uo0DBklWf5kR
	C8up3Wyq8VZaBwe5gnO2mesGHROavoykUWtuxzC90uWBwNuMQD1MNaFDns5AeEgMI5ePUYMo3Is
	NrSL6nPxZGWkNZp9iWBoD2BFwS64zSGw=
X-Gm-Gg: AZFdTZdQxPQwvvapqGhnU6l26W0TFIF7SnvGN1xRX//oo2HTPIu/I0LmPZlLUFV0dT9
	ER2vTr9qouo5eiaQT1mOGgZy369090THYSgn1Gj6n+fkER3syvniG6SbNmeP++HS1EqZzgyNqF9
	/p3MVh72sBCVs4Lnp3MyfdvND+Di0LHltkbMm4Do5wuSHD8YRm0t9RbAgIRaoKRs6sTpBl0WC3R
	Us2ko95fdYo456e+PiYXtLxMbYwg8wm8LJO8ax4Q4A/WwobVZlQ5vEVtEz4WXQ9K15hS14wyAQ7
	+ZVlZzUWgTn2hzoib7W9ZM3GDs5a+gszr5gNDL8Um9mmEOQqUCUYPjuZLfuajBe7x6wjFPyrhwn
	yOtEbUD0bN5PiqH0QyTvujrDpHlFC48H+wl3Bc7guERPKs11XOV9+BMAzZOkjOTIQQEp6DzDpLm
	RwvutPh2850sc5lPhhe8uejcqeJKAK9dvhdYjBpbUxtM17hvvGeI+rpg==
X-Received: by 2002:a05:6808:151f:b0:576:b73b:f273 with SMTP id
 5614622812f47-57a0a404fcfmr34881332b6e.21.1796057906139; Mon, 30 Nov 2026
 08:58:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109153510.7161-1-hjf3108@gmail.com> <20261109153832.7377-4-hjf3108@gmail.com>
 <CAPx+jO__nDQsK8wQecJ1A0q9aBUifptVQb4r0pRdT-vL9KG-Jg@mail.gmail.com>
In-Reply-To: <CAPx+jO__nDQsK8wQecJ1A0q9aBUifptVQb4r0pRdT-vL9KG-Jg@mail.gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Tue, 1 Dec 2026 00:57:50 +0800
X-Gm-Features: Aa3M54rt-EShIQwdeWcf8oG2JdZ7axV-_XEVu3XR2Go4DNw1_1Mx-oXmzh-R19Y
Message-ID: <CABOQOSWk=zN=s7XbocKCV7=_Am=Qbh3Mh5OSKeC025ZRZ6M-=A@mail.gmail.com>
Subject: Re: [PATCH 4/5] memstick: ms_block: keep the power off during a full msb_reset()
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Maxim Levitsky <maximlevitsky@gmail.com>, 
	Alex Dubov <oakad@yahoo.com>, linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Hemanth Selam <hemanth.selam@gmail.com>, Yifei Gao <gyf161023@gmail.com>, 
	Maoyi Xie <maoyixie.tju@gmail.com>, Andrew Morton <akpm@linux-foundation.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 30 Nov 2026 at 18:49, Ulf Hansson <ulf.hansson@oss.qualcomm.com> wr=
ote:
>
> On Mon, Nov 9, 2026 at 4:39=E2=80=AFPM Ho Jie Feng <hjf3108@gmail.com> wr=
ote:
> >
> > Keep the power off for long enough so that the card properly
> > power cycles.
> >
> > Fixes: 0ab30494bc4f ("memstick: add support for legacy memorysticks")
> > Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> > ---
> >  drivers/memstick/core/ms_block.c | 3 +++
> >  1 file changed, 3 insertions(+)
> >
> > diff --git a/drivers/memstick/core/ms_block.c b/drivers/memstick/core/m=
s_block.c
> > index e373eaf92530f..66672235a4584 100644
> > --- a/drivers/memstick/core/ms_block.c
> > +++ b/drivers/memstick/core/ms_block.c
> > @@ -740,6 +740,9 @@ static int msb_reset(struct msb_data *msb, bool ful=
l)
> >
> >                 msb_invalidate_reg_window(msb);
> >
> > +               /* Allow enough time for the card to fully power off */
> > +               msleep(20);
> > +
>
> Why 20ms?
It is just a random number I picked. I can change it to mspro_block.c 10ms:
https://elixir.bootlin.com/linux/v7.4-rc2/source/drivers/memstick/core/mspr=
o_block.c#L867

> >                 error =3D host->set_param(host,
> >                                         MEMSTICK_POWER, MEMSTICK_POWER_=
ON);
> >                 if (error)
> > --
> > 2.56.0
> >
>
> Kind regards
> Uffe

Best Regards,
Jie Feng
