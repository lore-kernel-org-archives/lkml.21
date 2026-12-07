Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796658497;
	b=sTBHw3xI8Uqr1LJkqtF5EtugK9JCB0zcVLvCJBEW1FHC4kkO9s9Z49udiTH5k6cyRdZz
	 VkmcLOgW8NgXXl2ONCgUsWEuOZG7NweMKFjmrncoTwA+5plGnLaqJek0wHIcauLg3j8Kh
	 Ax/4gG1w0kCWZSZHA9daW+9ODRMqbt1IT+DTFxBvYkznXLEnUYejGyNotMxHUhQClfDLk
	 IkeXruDQbi9OskvvBdzJPQqB0dctKE2d1tWCTRn2yocw7tWOZ4k+0rfLuWzyPQRTn0yxI
	 LXQqas9zknp+3gKuu/Hh0vVXqX+IyhOdJ5iXMgKWSOFHC13pew2/8/QU4THKhqfqS1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=QAz1GvZK/ejpkWqjnjCBnydLspU19zwbNrbMfoYl/a8=;
	b=mzUZfh3tXrTWkqTiIZQMoB+u6/aG+Afc8fUa10qqWpJRLUT8Hzkbv5QT87w1ARB+6Ei6
	 eAxcj5UcgTyBEZxChZx64RpsaPQq2IGJ6qHTGKI2Bk3+afdsBZJQS1D/GoGJCiYvKFAUP
	 ncTB7u3iAVF7qh/m3vnr5AvzqMs7I7RUbMAvykKxJFOfzUhnyQAmSMzM/E/WToFkZr8Gi
	 tfn/2ZivDVwEaNv/NIAkVr485j6SJhu0CTZRnhnm/VY6rP8BHDhF4q5syxGqFODYfPz4e
	 wgTFjqbqD2kQ2fmd8APwlhCJPxp7PpM8zac1C6Uhn0tjHnWjOpfsdQ0dOs/LI/2VuHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AwoSALs4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05141606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05141606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AwoSALs4
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so490151066b.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:48:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796658495; cv=none;
        d=google.com; s=arc-20260327;
        b=SGRdfO3vS18ctgTuNvYnDL9Tsh0DFUfCviN+L5JnEHfBH2Wqb1Rp3p9NmhbYO6zN+n
         KLI/dCRZ+vB9GMtk3pC4ZbNk+Xd3/EOb1jYKt35d6NEwlp7VJGU3hKKjqYehsqDtZVsK
         GEhPe2Sjq7zPg391+v9ULsG92o9ZEqO/woyoe6MnaAmVgKdUVT2qXxSKk/Dyj9IEI1LU
         Jx3irWEDm/lcwHurwrjt3ECkMvR7IsnGk3O647zU6ghVZlEF8Na1kbsSvxAh/cRwXlh8
         PSpRwjPK2nCPLl7iR90PekYzKV+2peg6PObD0gO7vp1LA2fKt30BQl8x11VNw0yiXjlP
         G/Hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QAz1GvZK/ejpkWqjnjCBnydLspU19zwbNrbMfoYl/a8=;
        fh=eYG9dAhsTOSzoCh0WNoR8Yb08XS99ZGaxGl1VhfqkIg=;
        b=YLa6kMNKOEk36YSB/OiYZ85dA2KM3+bUwJSGGLczwxuXm53Hy+NbN7s+LJAX6F/ZI8
         HX+Gwa6PhNz8XeodYg1BTKzO0+EociTLJqqbF6qm5aaxYU976EoW2Gu1lnSz8+yGPOWF
         NO1ydvPZqURSdB4oC+sYAWjRUPh3o1uz4euRwWR4BqnDFQe23jIwguvVk6CkNXZ+SQx5
         hNbZjxyIj30FrEt4eLk0C+gEQbBNr9p0kZWF38CUhvZ6q3k6f0ruesSKNQ/I5V3C94hN
         DuO/8JQWiJ6G4a/uEoN+1MRX0iJWuSgaK7/8926t7MVg54yQysQzSxf0QCaBxiJQLtO9
         VqYg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796658495; x=1797263295; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QAz1GvZK/ejpkWqjnjCBnydLspU19zwbNrbMfoYl/a8=;
        b=AwoSALs40koQ1HdXiPXG4FQ1yqEZazgbBp/rC2mtMYzzno/B+SZ/HX/vM+T/ImVZIU
         17/MPKN6iScuJ2jKs/RXaD5x00GTb6j1UrAJ8PjmTpayP2t8SlyMZGGN3/ry9GCA2hdd
         xuHYo0Aa49Z19F3OULk8jdrhzBKgXXkU8v4hcorNougpEiiX1penfUEOiuh1b6zJakB9
         Pr+xSr2B7gHkIqK/jnIFoKy1R/IJGwiXsnNG9r/KSKUH72d82wngoFbnkgr9Cz66Mz1N
         uPri5FjxQQgMFeeK4oHvnrC2elx3522i+aIYudKonB66xNKfVKSYVrITL4beno4DKEsm
         qWHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658495; x=1797263295;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QAz1GvZK/ejpkWqjnjCBnydLspU19zwbNrbMfoYl/a8=;
        b=0HL2lXv+3dHQBSv3lZ7v1BVQu0gXEKTlBT0RTL+x5BXU2veXjrW8zpqVD78UcJQblC
         gA9iSUPMho9AhBFjRX5CRhpRv70dWv41XmUe7e2DWMO69JbnWMpbpz6xeAkU6Z66Zo37
         lJpH8IMf3zPSYAedUthEW7UVLrxFfKK/zUpDNf2V3xjwly6JkS8qGx5yGTjvhrOwT0U0
         5KtVZ/UN/4C8tduDHKSDnrwAPytGIfvAGGDFiQJX2fQ0k8W4V9YkbBzjuPvQ1PGbzxPj
         3FR8q8vchAfhefC9Q3WLXgx8+AlTZZKkyoGCVtjqyLp76SKjBNKYjvTG6ie2WF6jC/XJ
         yPxw==
X-Forwarded-Encrypted: i=1; AL+hErHegnaGJOzcg5YFmkXMQKQqeorFllYFglU2mgQv0oF4useH5GUz7f9UNFagpKCe1fJEAj4Anm/+M9/r8wU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tE9Eaaj5U1LNvjV8igQaw0jDvJc/CSJgOagpZzGGzkaPSW/c3
	nFvRdtnxC/HtQQMUCJZhwwkUr2Owa41vMaI7i8WPP+JqYUYSbDiBXBw8Rt1uf6X89Dd+E8hjIFc
	dpgykvyNKjES+nIA2gUs75NcvPsLTxs8=
X-Gm-Gg: AZFdTZcgPIXYkH+xWry0HBDI5fZYhVp0yQOBk2tONWXaaNOF8exjjVrYNUaRd28QsjK
	GS9CjCOB+4yCOBkRlu15p93Klc4uRJer4qDH7v85TVf00IwsJqpqA+9ewP/L+R/sxv/iP1TCgeR
	h1ZWrjArhnbsIuIXsnI8l5JdqVxO2ql0ZFXdLulSpp6XeDB3T2/0Wc3j7E+TZE5b73zUTsjCZD2
	Lx88aPBkcJCO3xVRs2efMjx9Kjz0sN9gM/DJmaUjQMzWC0D5pXuphgRzPc+odLP4PBVGkq/oWhR
	TPb/VlcFyTVTDUolEv4pHuAxx9z1XEIhYMnScdgcy8yrbZz4GTyXKcBobB4gPb+aQyCeF85CHFF
	JP2AWNIBtMTcgYgy/S0H0ns982ng8Hi5DBdeO8w==
X-Received: by 2002:a17:907:96aa:b0:c55:5185:3a40 with SMTP id
 a640c23a62f3a-c55518543aamr272349766b.11.1796658495313; Mon, 07 Dec 2026
 07:48:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128025224.2680046-1-william@wkennington.com> <20261128025224.2680046-2-william@wkennington.com>
In-Reply-To: <20261128025224.2680046-2-william@wkennington.com>
From: Tomer Maimon <tmaimon77@gmail.com>
Date: Mon, 7 Dec 2026 17:48:03 +0200
X-Gm-Features: Aa3M54pGzmRGvamBrgDbKz87FrDkXoGsRSQ7aLtpUQAKVnFwfDtio7xNRNYTRwY
Message-ID: <CAP6Zq1g3OYKzN6gwBzRpd4XsqAnK=mHHEXHoo836T7JTT9TGCw@mail.gmail.com>
Subject: Re: [PATCH 1/2] clocksource/drivers/timer-npcm7xx: Fix spurious
 timer1 clock warning
To: "William A. Kennington III" <william@wkennington.com>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Avi Fishman <avifishman70@gmail.com>, 
	Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>, 
	Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>, 
	Joel Stanley <joel@jms.id.au>, =?UTF-8?Q?Jonathan_Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>, 
	openbmc@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi William,

Thanks for your commit

Reviewed-by: Tomer Maimon <tmaimon77@gmail.com>

Tomer

On Sat, 28 Nov 2026 at 04:52, William A. Kennington III
<william@wkennington.com> wrote:
>
> of_clk_get(np, 1) returns ERR_PTR(-ENOENT), not NULL, when only one
> clock is listed in the device tree. No in-tree device tree lists a
> second timer clock, so the existing if (clk) check always logs a
> warning on boot:
>
>   /ahb/apb/timer@8000: Failed to get clock for timer1: -ENOENT
>
> Ignore -ENOENT since the second clock is optional, add the missing
> trailing newline, and check clk_prepare_enable() for errors.
>
> Fixes: db78539fc95c ("clocksource/drivers/timer-npcm7xx: Enable timer 1 clock before use")
> Signed-off-by: William A. Kennington III <william@wkennington.com>
> ---
>  drivers/clocksource/timer-npcm7xx.c | 14 +++++++++-----
>  1 file changed, 9 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/clocksource/timer-npcm7xx.c b/drivers/clocksource/timer-npcm7xx.c
> index 9af30af5f989..c7377f30e95a 100644
> --- a/drivers/clocksource/timer-npcm7xx.c
> +++ b/drivers/clocksource/timer-npcm7xx.c
> @@ -202,11 +202,15 @@ static int __init npcm7xx_timer_init(struct device_node *np)
>
>         /* Enable the clock for timer1, if it exists */
>         clk = of_clk_get(np, 1);
> -       if (clk) {
> -               if (!IS_ERR(clk))
> -                       clk_prepare_enable(clk);
> -               else
> -                       pr_warn("%pOF: Failed to get clock for timer1: %pe", np, clk);
> +       if (!IS_ERR(clk)) {
> +               ret = clk_prepare_enable(clk);
> +               if (ret) {
> +                       pr_warn("%pOF: Failed to enable clock for timer1: %d\n",
> +                               np, ret);
> +                       clk_put(clk);
> +               }
> +       } else if (PTR_ERR(clk) != -ENOENT) {
> +               pr_warn("%pOF: Failed to get clock for timer1: %pe\n", np, clk);
>         }
>
>         npcm7xx_clocksource_init();
