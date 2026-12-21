Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797848651;
	b=aDvz35yQYXdfiXccTP5Wx4dsjhIj/2ovmdsN2rn0v3LSZyXRKlynktAeu6u3WMy81VKr
	 3bk07WGBCzdX4fzQbQJP8vYrv6PDa0EOa3RX7PsYiDT48VU/ny4jsy9ZrMn9Whdq94Frk
	 PTo4mkx7WdJtUkUb+nY8hBqcpqr9R738k7aAlZr/ws4E/uKrlDIEJhWsTtrBoIZDrR7Mk
	 X471r2fPsRXqSTyx5mGomB0ftLHIyehKSAGDRgsV3xZlrPG1dwXxk2XLgd9o5Ov9jEHUZ
	 JTq7YEpCysQ5ypF59CtxdofqfN/z3Zsjppt5wrphubD66noSIplOoZ8bIN8Wz6QFUAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dTIXa9EXDb0jX9fAzEEBpBuABSwE7V8ogZrg5J4fuqo=;
	b=wDjROlPfpBEwrBoajBRoo77E8cGCN7DdxGfYVnRD/SjD7uIF8SlllIkCZbdCRsHa8CFt
	 6MIqG3icZlPsx/U/ugmhtlmD5gMsFaXB0FRjip83YpZWwcr03dosSeGFHkBlP9wmb3w0O
	 4dOLmk2CJJyU7JFhRl1t8XVvzB3o8bzXvO2oHdnox8YHUn7ab8h2AZaLN/33ePM3V9UuM
	 SMGX7EjX9ZHLYXt7W18LlVdC2jSczhy6zxq9SA1SkXnFJbCua6qEtwELVuuI3EM5Zj/Rn
	 eZPo4aMEpGu4DWCXHX31ij49q8NrpJJFvQslK3ojRNgjnF/os9mBwx05X/L8RmkXcXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IbwS5Hof;
	arc=fail smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51369606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51369606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IbwS5Hof
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-680a8ef2164so4095949d50.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:24:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797848650; cv=none;
        d=google.com; s=arc-20260327;
        b=hpR5n1QvzTQxMStS8jgCfW0GStNIAyscLwo1YBFa5vi4OvI2jhojt2nFG7PY6csNgl
         OwwqpJlNm8qiO2MlYwIts3iDEa3r8Zj611Dw+3mmV9zIHNtWkl6QNT6vKLViKzAAxgMZ
         4qaiH3P9dVmeI8h4VriJF9t7ljBF2b+EyU22V14d7gRGP/rjw3RupTYaSdAOrytRh3Z6
         pmSxZ5PhEwp8Py4ihO23MtvokvcIQS8SRO+U957veO/bBW9mgU8af4qZzVv1pzRpR1x1
         lrt2zGQ4fRuwYoy09+MdiW0xbD9jzI7Dd15nFSh0VsOwQyLr7woDYVeXJWmfDtDd0YIn
         pDnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dTIXa9EXDb0jX9fAzEEBpBuABSwE7V8ogZrg5J4fuqo=;
        fh=YXGsTeEHfuPUmFtTK7GUCe8pCWFkGj9Xm4AHJ+RpBRk=;
        b=bevwemD2aEri9crPN90NgNr+MZSn9j4UKBDPWr/HptigZfTT00lpE7I6W+iOCofIQr
         locqEpd9Ji2f7oFYCiGy9VPH/oqPZRanRkJGfxjkUG6bpQTt9PSWGvWap4/v2kkYhrwj
         ssnSYzbxEbHs8+NIfSwFfPxWHyKgZ8W34LXN6VkkIaeUmAgFb+k7x8aqX3f7YNLI4Urn
         MxdN7Y5XNwThSK+e2cCHykG1MheYgZEFfxmXQDLry1I6mYFlBvuFbEEjeazF/HPE37fn
         4PbbsgFrAxYT1FdcrJ229ZybqNycuBbSkRvTsoe8vka8Cl/uo5L0Hpu18SFtLLJeh1X3
         UrYg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848650; x=1798453450; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dTIXa9EXDb0jX9fAzEEBpBuABSwE7V8ogZrg5J4fuqo=;
        b=IbwS5HofRl8piob9Zg6HoEDcg9tGiS9jTue0zenv96t0JdZfkuBiSTjUEJZbaZDeuz
         aZxvrYnkJfB3Av4m0GU5LsLOUxJPElTy2/Nm5Be50Pq02REb1y9sT31Qm/KdBSD6aQd6
         VNyyv4A040nGdu2XtO9jLHg/L/S5jEMdfH7Ne10ZqfgeGPACwPIuGZw7Q9m+qb4eCkCr
         spOLncHLMxl2Bq49Pe2v98CcnMeeuxp5tYAbmJGYgBoMV40MFAMbhl2sFePRdxkS2zFH
         nr2q5Q+zhCjtl6y9KMnwkHY+Tz2DlJU925QEqgz1ZiF0+Q5f9bQgQ1p4SrgyODu5b1sy
         56iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848650; x=1798453450;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dTIXa9EXDb0jX9fAzEEBpBuABSwE7V8ogZrg5J4fuqo=;
        b=vULUbf8C7GiPS8IK5y+0o1ZBw/nhpe2WISMbYAxwlNjzt0u6chsRUS9pm8rfqqECAH
         Lzmh59RCXP5gjmShUpQA5r3RGhYfx8SLRDgjckW6hUpbbMc06G8jtAsRLJllqP4CswCa
         mKbZCxH2ekpQuIjLiaQOOI063jI2Llv0rL4A7/95iXYShD3GJyU36KGduQjEWauipieA
         L6AxD/sknK75YRhJydmakNDzP7zA48741ppns9OhNpI/Z6n5mJEDPckxYnQZ4AEO6ccv
         l4QYUzj/O1zXUFqZI7Ccv+WEoSN8eeSvPJF7UulY3buev7sjPRKYz9x+wBV+V4aSRk66
         1x+w==
X-Forwarded-Encrypted: i=1; AL+hErEkt5c2T6UGUyNXlPITXRTeunJr/V5kMsa3vgjAijRbWfB8+ARgp2fEuZBmOO8QkIkVrQkRJRuipBNZyj4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpWLkV+5B3QMxtmekEx4NvH04crYMYnDYXWn/Y+NTUOLWgWLgr
	XkuqmSbAN4EvhrAj/01b17v+kBl0sOwPVAeHKmyX57/3sputXVqD3FFrIY6hvzx+O4oEn2XNzeH
	WES21/Ud9GKXo80+PV/09OfXdhxziQps=
X-Gm-Gg: AZFdTZdkcmpFMkopT5FHO8BKe9y0PK52BtK37lIM8A7rFvCa3hi+zeZnCT6qgQFKo4Z
	iOkFwuCPZxp/TIdhm9KJP0xIkPJWbHuiR0l9KQ6Con26Abwu17bfNIPXDGR89IRjy9F2B5bSd8J
	q1OQ4/GpXcd6kqX5fO2YZEE2l0/1r7YDMuZMcTINoWrHiKdK6bMpUDo1n6T1A5/143LIIovDgqc
	ls7ccahBvRG0ABjb/xYzgU2MHAwmHUZFyPSz4hQpFoDhQrg6DZD3HOcm4Jro+xWgQ8lFnx+68e8
	36G8gr06BUMVCiOqiBTXXVpVzhTnbzm4EaD5groDBTDcfB3xOHVVYiIfMOnAJ2ssdyS9NEHaMXU
	sflg7JiI69QqcSCNLUoIWy54wAenvH9jSakqHmdqbU0JiwTt4NUCIGEKcWK6euDJGhbmrDifc/O
	cJwp14QviiGbwktdWfJdDshuWxHRxJ9o2XiqLB9r0Q8KNjU8W9N0FVdr/Z9kD9A3WOaeCmTkhVI
	wjdYb2e+MgFw+Qbv6zE6ccJZjj7kaZnHmWRXn2Mg/gatgkJGRh0uJppOi2TxEkB75FJtmvMMG/9
	YLQcbnc=
X-Received: by 2002:a05:690e:1090:10b0:680:c3a1:37c4 with SMTP id
 956f58d0204a3-681da787c20mr1549498d50.30.1797848650452; Mon, 21 Dec 2026
 02:24:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-kernel-fix-atomisp-u-digit-fitting-v1-1-1d015f77614e@gmail.com>
 <2026121713-congenial-lustily-ee3f@gregkh> <CACm3iL2WLwagvr8upgBZbe0FphyQB-y6306ANiD8zg8tN2HNkw@mail.gmail.com>
 <CACm3iL0Vp5ZYvJ-NGi70dYHPJFu9EOu8Q0hq5obBwFmqD8dJOA@mail.gmail.com>
In-Reply-To: <CACm3iL0Vp5ZYvJ-NGi70dYHPJFu9EOu8Q0hq5obBwFmqD8dJOA@mail.gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 21 Dec 2026 12:23:34 +0200
X-Gm-Features: Aa3M54oOjP_-E9o7mFaR5rt7VhfN9shTKALvzd78v5uiRHm5ja5p1-kiH5jMaYs
Message-ID: <CAHp75VduJDpiC=Z91gJGpypoE0dpCwxOg2h+3a-1Sm--7PLyZA@mail.gmail.com>
Subject: Re: [PATCH] staging: media: atomisp: rename uDIGIT_FITTING() to u_digit_fitting()
To: "Jessica H." <thedirtypanda001@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Hans de Goede <hansg@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Andy Shevchenko <andy@kernel.org>, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 11:36=E2=80=AFAM Jessica H. <thedirtypanda001@gmail=
.com> wrote:
>
> Sorry, I checked sh_css_frac.h again after replying:
> there is a signed counterpart sDIGIT_FITTING() right above it, so the
> "u_" prefix actually distinguishes the unsigned version.
>
> For better readability, I'd actually prefer to rename them to
> unsigned_digit_fitting() and signed_digit_fitting() (or just keep
> u_digit_fitting() if you prefer a shorter name)
> .
> What do you think?

I think that even if you go for this, do it consistently. There are
other macros named in this style nearby. But note, this is not what
the driver really needs right now. See what others sent recently (last
half a year) against this driver and what was accepted or at least
reviewed and hence confirmed the wish to have that contribution in the
tree. This one is quite a low priority, I wouldn't spend my time on it
at all.

> On Mon, 21 Dec 2026 at 10:14, Jessica H. <thedirtypanda001@gmail.com> wro=
te:
> > On Thu, 17 Dec 2026 at 15:30, Greg Kroah-Hartman
> > <gregkh@linuxfoundation.org> wrote:
> > >
> > > Why is "u_" still needed?
> >
> > Good point! I'll rename it to digit_fitting() in v2. Thanks!



--=20
With Best Regards,
Andy Shevchenko
