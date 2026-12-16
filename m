Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797446872;
	b=tereZ5FMZzbbBgdI3ook00S6kc3lkYlT5p7WZ+ywAxhhHcn1da1yvTl/6VWFY8XY5CTO
	 8edNpjf+EjQ74DX+IrV4qjAPQItwc7x+nux7fsmXW/4kp3/A7YSyghsYIrcXkTJZL6Cvv
	 aH039b0UTnCI17ldDGuUUHuE91mzkLkCnTyhYH6J4lSFx5/xAaqp2RPcDI1JNsyel/t7D
	 tfHwmSSPRl/HHTYWAwHaoG2DrbZylN3HKTwZe0t7hYigb6ZzPbvMb8FNQQkxvqo+FfvU2
	 M2NmMXn9p7eCC6lNoG0/CQbesq+VVMygNsfAD+o45Cb8qxMLJw4fr6rPNwk8+P9+R9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wbtwa59m7Prh3nrPBAF/zGuIO3UqHSnACAYjfcQ04gA=;
	b=tXJE+8afPK0IU19TKAjN2oJnOML/16NHkHVnM0USfUtpFOMmHpAmyy5QnC7yYd90QwZN
	 xT4ESgbJR+BDSoozqEgA/afjj3/Q1AHFWSFXfdIuQcfdKVu1aHOjcmRg7hY+L2xQuFavW
	 rlvVo/k4VJ3OctLY55MBWB8Kul+X2eJ2rdDekagg/rRAy1a+qIH6dYjPfX0Uc/Z7DlSit
	 nTzG1x9pO7Yxyf4zEM7Q1ijI+vIL9gWC0dXvj/9ronrNnvMGBhKkRAJyjLeOVnpfvJiRt
	 KniHDpKGBdcSe7vAC0GXT/Z2bo9H278Gw7fk8ixjG+oGjgZL6m9viDwIi/MJuI8PFHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AixKJ1UI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E964F606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E964F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AixKJ1UI
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so20419615e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:47:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797446870; cv=none;
        d=google.com; s=arc-20260327;
        b=meqRTvIK/0l6g8CuugI4LnYKe3CgtDssOyg7+JOhkqUWqsqrgRYCy/9P3nF2ZeSMLD
         WVcQwo5aFV/hCbT6IV9IsL3Z/Bzo5772rtDMiFQ8I1lR+bxXZOlEVPuGTTrmjzTeMQ5V
         G1OAvsxVE2+p3UDOX2ls56L4LQkXEQchpRMLZav7eiXjO4qQT5gdPf4N+nqpwkN34sPo
         BSQzCXoIAhmFn30oVtSxw4SdizF5jGY181f00OUYuaWs77sE9dKnWa33WxNP6dBuj4aX
         DitWTiZBTqpxZzX5gpq8OUxAwrDqf9swWRcyvdyhG+Hcu2XNd6zuTARZWuACSHslkxm1
         wX5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wbtwa59m7Prh3nrPBAF/zGuIO3UqHSnACAYjfcQ04gA=;
        fh=zURuZqBVtDK4aQc3poY9DG2LIio2oCTCc7hVI5VwYFs=;
        b=OKWe/mUKFlxjrpYjmqeJB5p+FF68/zgceXYWcWdlEI7mTuS9NXpPG/GRUPOJKYyAhT
         kCq7N0HJhcc8XjHVDC/4u+0l5Ieod9uVK7+O6GH5it6rIfL16EbMi2JPYD2l6rd8PTrt
         fstlbVnQILBq4+HkIFxjYWdQPA/zEL3CISWH0LbAxA5etTjWlPwxFVMuV+35mbPbdKzR
         wvUQDWGqIn1RdSnmrJwltHh7tRpd9/+GZmxFPleWazq/qsNMTsGN+gwQ1WsR1KXgaPDk
         jiU4hcFtNRxXhHRxzlkqVqRUURbPsO3VtptTS6dtQ9oFCQCwiM9lU8E7+oc3+X6eynZU
         YweQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797446870; x=1798051670; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wbtwa59m7Prh3nrPBAF/zGuIO3UqHSnACAYjfcQ04gA=;
        b=AixKJ1UIyBEFfWLva7rcRaIRV2FHUQXx8eKZGkueztjaI7QM2BYZjyjxD5Zb67O4Vd
         +Fqd951dLTfUv6wWr0W8hoVQx6Xyb0i7vr+k43ZrqOVDYX2XVCLD+bbZ13Yq9WTd64pu
         dZGL8u2VIIwJqninfJ3z671szusiy3bDfmDkhGo8U/MnWL9f/wQf6HqgzjEyqcYgvg/P
         eUV98sKH8hk/tB+TWLx9L0O0R7bcM5xHGyiNMD/N7LFU84lxvSnTkV1IaUejMo+4AZ80
         TXEhDZ6xmcJ92Ic/9m6JzCSjklVQT7CTNvyAdXiOlOZxQaqLkW2R9ZeO3o9+rYE1aqDl
         k5Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446870; x=1798051670;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wbtwa59m7Prh3nrPBAF/zGuIO3UqHSnACAYjfcQ04gA=;
        b=pSfh7vzX6VrgD2ACi1pXBTD5Q0TeDJbT3Eqzk2IS/TsmaN3kqS+ylqkeZ/3VLdzarP
         5wT8NmdDddhetEuBaD3LCIGlkSw7+vpRioWZDejyYc2TD8kxyPA4fF4d42Zn+Z/zIPD6
         4NwJ2IFXEwjA6Y82dpEg3APBn/rWU0/A356oTcGFfY0MnUTNJkReFI4meR3WeLisCpLf
         Ie+05bacglYkzTYP/5bhGaQCHWaAaOALOgOWDQ8uoxmosRx0BcmMuLA9P0AriIGnimLD
         wO4gI10WcQcXPdvzWDXJmKMn7YPwVCXMQ2FzxyHpUC7My89uu8E4CM9UpR2tnsUg7j50
         ZY9Q==
X-Forwarded-Encrypted: i=1; AL+hErGxiHHvWCBi28cZ2usvYyvANoVG1uhj1ZVsIHw6DdYUNZ/woB8vB9yxr7c0MYZPKGvW9Brame8TAo3UEsg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrXUiAgrduzbVuagr8hv27/iTubbGvGNmkCs4/Y2nIXIxiiH2z
	HsrpGhbQt4kPWCgpAlH86IZe9eeX4X4zvGP+PrP4jfDsX7C8QO23TJIeiP7SJuanNMubwcmPt64
	0MLOxOS0V8X7mji7K3cSfbFDfrn1PJ7lllFCmPLU1
X-Gm-Gg: AZFdTZervbHJPyeGvHL8p1/YCSg1zCbWLMjsOE8FDRkBRxNWPO5TndVR1OVY3mwTzDE
	RYc8cpzuataF9OS5mzIWncGjZwurGd/qldJzoiUpHCtsoV6aHst1hCHXXM244wml2x2fLU8LQLk
	EmjbI1JsXNQzIv7GD6wrwCd1qTdrgwrqFeaxVb8zxE/ChYtLnWXZbmZU3BxZ6F8llG63mPorSpk
	o0zuIhYxGlEG+FlMYtxb7SJL5YG1slNJ8f1pVTusS7NkKXAW1ZVEEWpB3PT55LNDMZB0mLWPduR
	5wCKpVpheXl6bchIzwOMGaHTKp0rOaCYUiv9NvCWDCHZV80X8I6XgY8m5eZzfmIpMZbVCVkr579
	TviHR+47POhw7xCJnpbp5cEOF6kTz9NwSpvtap33a/RX+KQBguDlueGxx4Alu6+RzJd8VujGGr9
	WFr0kYvqC+CObxyTyzS5+7XrG6DjR3yvCKCyLdbYsBu4oLh3ZGT5ekWPtxvVJtZfWAfGbmZEIio
	wnKn3HkfTUeiH2Scz3/7jzkGOtfVD2ULyGNb9JxBISpBDH9SAxj2AEABW9w
X-Received: by 2002:a05:600c:a47:b0:4bc:3399:c9bb with SMTP id
 5b1f17b1804b1-4bd936bc304mr65763815e9.14.1797446869807; Wed, 16 Dec 2026
 10:47:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216152913.51fb22c6@pumpkin> <CAFULd4Y_Abca0Jh+xy1rn3aNux4c=0wGeHvHaTgY0atm9iMXNA@mail.gmail.com>
 <20261216164631.49f6b255@pumpkin> <CAKwvOdmLAOceGAu0SjxzWDfYYU7ps5XqPNQXCit4xPNO_5eR8w@mail.gmail.com>
 <20261216183410.4e29c3a4@pumpkin>
In-Reply-To: <20261216183410.4e29c3a4@pumpkin>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Wed, 16 Dec 2026 10:47:38 -0800
X-Gm-Features: Aa3M54qlvmTLDBVkk2gHxxv6UK1xgx8x0rNEFMywg3Dbrw_dKiKc3KGdtR0XP-k
Message-ID: <CAKwvOdkeGrLaamUGcO2pZe+_qdnWX6dhK-YZizgP3Jf5=B=v=w@mail.gmail.com>
Subject: Re: gcc sometimes spills the value of asm "m" constraint arguments to stack
To: David Laight <david.laight.linux@gmail.com>
Cc: Uros Bizjak <ubizjak@gmail.com>, linux-kernel@vger.kernel.org, 
	Ard Biesheuvel <ardb@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Nathan Chancellor <nathan@kernel.org>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, llvm@lists.linux.dev, x86@kernel.org, 
	Alexander Potapenko <glider@google.com>, Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 10:34=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed, 16 Dec 2026 09:57:07 -0800
> Nick Desaulniers <ndesaulniers@google.com> wrote:
>
> > On Wed, Dec 16, 2026 at 8:46=E2=80=AFAM David Laight
> > <david.laight.linux@gmail.com> wrote:
> > >
> > > On Wed, 16 Dec 2026 17:07:15 +0100
> > > Uros Bizjak <ubizjak@gmail.com> wrote:
> > >
> > > >
> > > > I will submit a GCC PR for the issue.
> > >
> > > Thanks.
> > > I looked at doing that but would need to create an account.
> > > You'll make a better job of it :-)
> >
> > My hope is that one day, kernel developers just start using the issue
> > trackers for the toolchain bugs they find (rather than cc'ing folks on
> > threads and expecting them to deduce a sensible bug report).  Christ,
> > if creating an account is a bridge too far...
> >
> > Is it a matter of "I can't be bothered to leave emacs" kind of thing?
> > One wonders...
>
> Automatic account creation for gcc bugs is currently disabled.

https://gcc.gnu.org/bugzilla/createaccount.cgi
>> contact gcc-bugzilla-account-request@gcc.gnu.org to request a GCC Bugzil=
la account.

c'mon
--=20
Thanks,
~Nick Desaulniers
