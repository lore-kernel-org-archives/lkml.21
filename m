Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797529400;
	b=uOt5KPMrkPl5jd79sa39VmfuEG8s2xDO6MYlW35E70f5wlfbZbYt6Viay2a+I4vdSu/f
	 TpGjuFk6psKPZxu0e6AorPcLmqt1uvSp9qDYaiAzshv61fLyT1h7ZvNOCkayojpYXkXDq
	 buH5Mj/a1bbKA82T6XgzM1CYsTq4chomLPT/LJUfwrRL5N+8PqESudE1e+ZFjcjWEBmqu
	 pfRdLqlkx+J6OxKHcHy7FYG/HBSoMa6DVI8J19VGTlJwV3m3hfp59b/L4C/VJ1wlcPDj8
	 eGqN3d/tceP7i2cEKlYF6UYVRS38eDszFjG0ku1dfjSycMWsOwWWx/Ih2BWDQQl/34Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/RJrAPG8kMwldujzJEckNqf/YKrJl9VVK6j6SQ12C7E=;
	b=XRyoKtxu2uQR7C8PYwvdv5bSVDDS5rqwu59Bw9uMN4N2ab/+JL6GS318F8MdbuaMaPS2
	 EpYHRAiRIkeYPZD29quWEm6HeshJI3qmJdX+eGSnkHSiLRloS+xFZ4ShYh4LyzIuj5ORt
	 8WHTMMaq5f/CI+5mBcX3nYh0xD8ulzv4T0WF/t51luQKJNq2Pnfvhjukq/SuRBUDFbRzL
	 q7aWAS3znyCNyIpa8YEEvwXeCzyhx9i0aJt+YTSotL08J+3FDind3/Kjj9iYh5CDw6zVs
	 C6NRaZMwlxIklinGx9wr05Ghd5Q2d9Ywqz+gyijLZnL6Kt2OHnzGh9JVoIkXfz5odlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="AoNWq/Ff";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02BEF606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02BEF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AoNWq/Ff
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so8106205e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:43:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797529398; cv=none;
        d=google.com; s=arc-20260327;
        b=UK95uAj54wLrp4j0t0tMB0G11u4E3sIx9f2adPRh7N6mrH/jqo/66/aOOJh6Zbi0P1
         wtYW0LHRlr9r82dd+Tni0g7i6ooQps7iKNMMNaYoSgqVPDol+FQdtyOeXCQ8kvMRjl1m
         vP5/d0zVbroHdkHNHbInWQyJScI6FjLTp+q6+L0Aa+phooYLDWOK0lfmfl+tBpob7Mi6
         mklr18pB5nw7FL+02PUMi7McHbpTP9ivjuQPiPOWZEfFyMdsniYutkyXhGyCRX4SkQ61
         m+ceJs5DdmH0Gp3V7sJ6glbTpAVJcSa92W87yDTxUtSchzo10OiLQ7ihC7EbO5s1c8tc
         h8Bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/RJrAPG8kMwldujzJEckNqf/YKrJl9VVK6j6SQ12C7E=;
        fh=m20sGr9O9e1TnMtttMcWxoJggTM0vqLRlb0DYPjStWA=;
        b=jz4LwvjOG+L2aEzUzoBiTmylJ35Z3K+DN8wbG8i7Ytkj0sN/TPHAR5x3o1Y/sRvt7h
         zZ4sJQKGpwOEXE84VbpEq5iI1L5U1HjMLpEA4AH5mDsYgpoTZCmpnSyS5zOWBt+8z9qJ
         8d64PdGmatNwxdx8a0scMvVDcb+J4SyWxGMe7Jm2LL39dDwrSKeOOb7eOOwMKbX+cm3I
         FBrXTCanYOFZocARB43o2dySkl70p/XwNJF4tZc9yWwRSYiQAuqc0D8v2VjY0ckYBtvo
         vVQVZSwGd2+ek8N7ZvCYZmTM4VRU6yppxU19BXsRYPI9ccJhPRGQ3ZIgIQk+wXpioCp+
         kfeQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797529398; x=1798134198; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/RJrAPG8kMwldujzJEckNqf/YKrJl9VVK6j6SQ12C7E=;
        b=AoNWq/FfvsyH8Z1E8dvEShddohiDY9PFoFGBHsFFLo4GH3lKcfi3o3UAzvsAhT22+0
         BBMqtNZE88nLI9MxSerqlW0t8dRPiiGRCANRDVx/J7rDsJs+4dDg91hzNY0VE8v9bJPg
         c/HVl4mQh//0TImN0u7URYU9magE0//Tw9pk9MJ+qcB5mzQStTMtaZn0elahBEMB1dWn
         Mq8wSzBQESA/0KsxiNh4GAnVi01W78AEayhsbAJ6q9reRoqlHOPAiZKvdvsCU8UokImx
         GLAvVmdQOw03JQWDCLzliKrqrVMHUz7dlp2K29+tFtvdIZgFCRuISThpG4+JG++nliNB
         v2YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529398; x=1798134198;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/RJrAPG8kMwldujzJEckNqf/YKrJl9VVK6j6SQ12C7E=;
        b=VqsQaG5ZHe62TyeF87Mnuuhw+VTeUzWexI7IY0cldY8obNePEi9BQZnAqy/W4UaZMN
         44GxGSDx+koKyEDpBajeM93RrZHxbOLvo102jQpRUyOJUooEiOA7yWIby3wWe4/4qOoX
         BmyK+9/AHNkyoo6mPGSWyvbhnj23EfXrgd3vXzArtCpZrq+JhF5LPD64+shnT4aXGtTb
         pUifde1H0/pMK8YEzV4f2zy8ldkA2f303sPNojHs1gQLh+vsHj9uP3tW5U3LrzKaSpeB
         wwEpxmX392fZpwECudN1uaPMw6N1oiVvExDg7GYvvxf/7okrPCq0UAcfY/U52WVKOJt0
         qzsA==
X-Forwarded-Encrypted: i=1; AL+hErF4Ecfb4q+FXXR7C+c3Cl8d6y2OjvHUzkxJpR+61FluCEYx8S9leJunNowngeOgozZtl88JFmku1djkwhI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGr490ppTNSUDkMvXTy8JohN1wZdTWbdtn0Lvhm9D3koWlnmUsG
	baaAGPkg3W4dxf09X6sF8bMIBNs8Sb8styJExEPohjmKLwahmHStFdZ8KgRVx3NdJ1c6za5zW+1
	gUJMZE2Ms2trcGhNNY5gfBQf624lItLcXUDh1ylWZ
X-Gm-Gg: AZFdTZeJquRIezHIfVmj0WOg4lGMii3HRyJJ58SOvU9sMhct85isLz/6dGlKyN3Jrjy
	R1Isze4bpxb0M9HbC9/+ZHR7hFvxmFGbTZfd9dzaVzIbVqp2OdxVVJtTaG8tMeupCVPJgpEAFbD
	t+zb35q8bYKbqdTjmwwKESPuxFkRcKOk8gfb5ddKWTtM0Vt++UXJZIo/cKKHmq9rEbUXMUsQl8A
	HYMdpA0IV1Rn5n/vYi3SVQKQa4GPkiY5um5S+INhG9KSKSq5tuOfJ1aA7hglOBuC3xJBu+uxnWS
	i9Id4d1DGosaxUlGq4NUhOP/Qzw/I3G+EP8FyeDhF6b94PBcPuA11a3oKJ4t9UR6EuDI1qjtijk
	gNb38bNyTdEZsh+pyvLZOaHd8lS61WPE/79viiOmugCQiSzPVdZnPnkxohBnn9gbFLDnPdXUmP1
	4sY43r4AGUPhBRnrgPTsT8rRFtgUUDYZ5bV5cLUWfVEYY7jbU7bnK/j40c8QNVC72fcxG3hD/CV
	DyHT1gMNyPKIJJSkh8HtD9IE3e81vNOq4VOeoxV7gNTxwKxUQZnNEExKg==
X-Received: by 2002:a05:600c:6285:b0:4a1:992f:d0e7 with SMTP id
 5b1f17b1804b1-4bd9e0bf789mr43380685e9.16.1797529397769; Thu, 17 Dec 2026
 09:43:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217071707.2135364-1-kees@kernel.org>
In-Reply-To: <20261217071707.2135364-1-kees@kernel.org>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Thu, 17 Dec 2026 09:43:06 -0800
X-Gm-Features: Aa3M54rDIQkIFbvDOzkYXXVwD926e9QPyWiqAX_PUS-1hHO4XwSZAy-a8z0YXeE
Message-ID: <CAKwvOd=_KJDXpyMhO2HAXh0zjSbXcZYVOvr38m9p1BMzsCPmAA@mail.gmail.com>
Subject: Re: [PATCH] Documentation: embargoed-hardware-issues.rst: Remove myself
To: Kees Cook <kees@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Daniel Pereira <danielmaraboo@gmail.com>, 
	Carlos Bilbao <carlos.bilbao@kernel.org>, Alex Shi <alexs@kernel.org>, 
	Yanteng Si <si.yanteng@linux.dev>, Chen-Yu Yeh <chenyou910331@gmail.com>, 
	Weijie Yuan <wy@wyuan.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-hardening@vger.kernel.org, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Dongliang Mu <dzm91@hust.edu.cn>, workflows@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 11:24=E2=80=AFPM Kees Cook <kees@kernel.org> wrote:
>
> Remove myself as Google's ambassador for embargoed hardware issues, also
> from the translations. Leave Google's entry empty until somebody else is
> named, as was just done for Oracle.
>
> Signed-off-by: Kees Cook <kees@kernel.org>

Reviewed-by: Nick Desaulniers <ndesaulniers@google.com>

> ---
>  Documentation/process/embargoed-hardware-issues.rst             | 2 +-
>  .../translations/pt_BR/process/embargoed-hardware-issues.rst    | 2 +-
>  .../translations/sp_SP/process/embargoed-hardware-issues.rst    | 2 +-
>  .../translations/zh_CN/process/embargoed-hardware-issues.rst    | 2 +-
>  .../translations/zh_TW/process/embargoed-hardware-issues.rst    | 2 +-
>  5 files changed, 5 insertions(+), 5 deletions(-)
>
> diff --git a/Documentation/process/embargoed-hardware-issues.rst b/Docume=
ntation/process/embargoed-hardware-issues.rst
> index c588a71402930..284b21005be38 100644
> --- a/Documentation/process/embargoed-hardware-issues.rst
> +++ b/Documentation/process/embargoed-hardware-issues.rst
> @@ -306,7 +306,7 @@ an involved disclosed party. The current ambassadors =
list:
>    Red Hat      Josh Poimboeuf <jpoimboe@redhat.com>
>    SUSE         Jiri Kosina <jkosina@suse.cz>
>
> -  Google       Kees Cook <keescook@google.com>
> +  Google
>
>    LLVM         Nick Desaulniers <ndesaulniers@google.com>
>    =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> diff --git a/Documentation/translations/pt_BR/process/embargoed-hardware-=
issues.rst b/Documentation/translations/pt_BR/process/embargoed-hardware-is=
sues.rst
> index 4fdae43d99215..7b8fbf948131f 100644
> --- a/Documentation/translations/pt_BR/process/embargoed-hardware-issues.=
rst
> +++ b/Documentation/translations/pt_BR/process/embargoed-hardware-issues.=
rst
> @@ -310,7 +310,7 @@ A lista atual de embaixadores:
>    Red Hat       Josh Poimboeuf <jpoimboe@redhat.com>
>    SUSE          Jiri Kosina <jkosina@suse.cz>
>
> -  Google        Kees Cook <keescook@google.com>
> +  Google
>
>    LLVM          Nick Desaulniers <ndesaulniers@google.com>
>    =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> diff --git a/Documentation/translations/sp_SP/process/embargoed-hardware-=
issues.rst b/Documentation/translations/sp_SP/process/embargoed-hardware-is=
sues.rst
> index 15084a29e51e9..fc9e590a74243 100644
> --- a/Documentation/translations/sp_SP/process/embargoed-hardware-issues.=
rst
> +++ b/Documentation/translations/sp_SP/process/embargoed-hardware-issues.=
rst
> @@ -285,7 +285,7 @@ revelada involucrada. La lista de embajadores actuale=
s:
>    Red Hat      Josh Poimboeuf <jpoimboe@redhat.com>
>    SUSE         Jiri Kosina <jkosina@suse.cz>
>
> -  Google       Kees Cook <keescook@google.com>
> +  Google
>
>    LLVM         Nick Desaulniers <ndesaulniers@google.com>
>    =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> diff --git a/Documentation/translations/zh_CN/process/embargoed-hardware-=
issues.rst b/Documentation/translations/zh_CN/process/embargoed-hardware-is=
sues.rst
> index c87d2ecda7d82..8fa47572e7b70 100644
> --- a/Documentation/translations/zh_CN/process/embargoed-hardware-issues.=
rst
> +++ b/Documentation/translations/zh_CN/process/embargoed-hardware-issues.=
rst
> @@ -190,7 +190,7 @@ CVE=E5=88=86=E9=85=8D
>    SUSE         Jiri Kosina <jkosina@suse.cz>
>
>    Amazon
> -  Google       Kees Cook <keescook@google.com>
> +  Google
>    =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
>  =E5=A6=82=E6=9E=9C=E8=A6=81=E5=B0=86=E6=82=A8=E7=9A=84=E7=BB=84=E7=BB=87=
=E6=B7=BB=E5=8A=A0=E5=88=B0=E4=B8=93=E4=BD=BF=E5=90=8D=E5=8D=95=E4=B8=AD=EF=
=BC=8C=E8=AF=B7=E4=B8=8E=E7=A1=AC=E4=BB=B6=E5=AE=89=E5=85=A8=E5=B0=8F=E7=BB=
=84=E8=81=94=E7=B3=BB=E3=80=82=E8=A2=AB=E6=8F=90=E5=90=8D=E7=9A=84=E4=B8=93=
=E4=BD=BF=E5=BF=85=E9=A1=BB=E5=AE=8C=E5=85=A8
> diff --git a/Documentation/translations/zh_TW/process/embargoed-hardware-=
issues.rst b/Documentation/translations/zh_TW/process/embargoed-hardware-is=
sues.rst
> index e8248217e5b04..306e3f354f231 100644
> --- a/Documentation/translations/zh_TW/process/embargoed-hardware-issues.=
rst
> +++ b/Documentation/translations/zh_TW/process/embargoed-hardware-issues.=
rst
> @@ -223,7 +223,7 @@ CVE=E5=88=86=E9=85=8D
>    Red Hat      Josh Poimboeuf <jpoimboe@redhat.com>
>    SUSE         Jiri Kosina <jkosina@suse.cz>
>
> -  Google       Kees Cook <keescook@google.com>
> +  Google
>
>    LLVM         Nick Desaulniers <ndesaulniers@google.com>
>    =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> base-commit: a0ead7121d71c55e27bf89e312f26903315c3864



--=20
Thanks,
~Nick Desaulniers
