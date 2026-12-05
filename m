Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796440373;
	b=qwf3Duh88JtD8Q6fdbx30DHlR56XZPuQGdOoHmQDTt3syJF+rFaK80rnxF44vwk5+k0/
	 cMDPP64HS7HyKTS9BSiAFa3pjHwSE7S3fLLv1iI/oHxxbWLWu47oO+BJIOz8W1r+eX1rT
	 I8Gf4Rzx9DcIWz3uUmVZFte2vo9WW7OKITQ8n50MHK6fzDXs5Mo4A4E9fMmVD+EtYg802
	 BGUTRT4DKSEtwnfyDGVjh4VcKqtdXzEG3jKWHYEGJge2NNB6IH+Dp/iJ9JAvsp14eE8pc
	 3AXTKnegbFazgv9KxsbCkYsga7vpD7XYFPm2q4NbV5px5udQ05XV48r9d0L31fGpjtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796440373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EmajhGSdpAGpR/jv5w+SkKhBS4xJYbESeDQ/WZRdpK8=;
	b=I81EznjOMv0Grn+VelYW5etuoXMz60JlCKrk4gxv2X3NLXoTHF03npWUpFiExQWZflk9
	 PlwoXi97phzEojWl8Ec9Yi5X1ZYP0uIDmmSmeaVQS0kTNHwePJ5SxkUgDkmS0QWS/GOgy
	 1vbPStlCpZa66+G+LeT+pcPTPxOK5gGBrEPNGxv9DEduBng846+ll132VJq3ogiMF15Fu
	 a/uF75/fJ2K21cofCHeBm9zNh2wmCjIj72DFsAsklhrgSwBqZ4P+MFIcGw2dwcN7zCu80
	 tf9N2Lgm1A5IhbLJQSYDALSdsXhocYb0vj2tP3iGovvblzbz5ZTaF2qno6yxZ3giYZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KG8u9+tI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83CB9606A332
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 03:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83CB9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KG8u9+tI
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bc48670261so4186503a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 19:12:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796440371; cv=none;
        d=google.com; s=arc-20260327;
        b=GaoM2feLzd8fL7wKGG1KniL4jj0Waal8OZ4NVN0VlxP4yJL92qW/JQxoH6mknEV8I1
         v4khzZEEdZQdEcEPs8sWtvzHT6+5oLmhAhO+w0rPjjXvhcf2BqXWyv3J+7FIJAkgdVUV
         OWGUMyFk4nQ+9VWn+/b0S8U3rmO6qX93erGKcwD0JNUQoGtYwAx89FibINCF6O6nTuD2
         Qlo3CBYlROy2RFGbyd/xtqQLqJPFKBBhTyO9xCBxXzHZv4YiSS3oJ5ow8klE/yIeOr0M
         Yq5ecgg6y8ymMLiWwcLyHxWh5t5HOv6/kEP+jdejMbs4jYXKPkcEVhgI0ldfsUeIrX9T
         d1Lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EmajhGSdpAGpR/jv5w+SkKhBS4xJYbESeDQ/WZRdpK8=;
        fh=vD7Kf7WuXSsElsd4UsVY8bCoMUWYYdbovLS3GOYEhu8=;
        b=jh1pc43ZadWriZ0QwvYACU8Us2Qz+e4vXpYmACKiSMpUY6QcZfVloHWy5irfuhfD3s
         gfJVETnBY7zgMpLMA425Nw9XK8hantMe4L3PHdVFd3Tb4pUtldldBaguHDgfsXyWtHNH
         AjhUP4tGNL38OPCUfEa57VP1wTiMAr3zL67/bM2NrM7o/7yEZMx3Ab5a2f5qyZFdRFwG
         yh3W0ozJMXOcx3T22GESaVlgOucCh7PhZT1Pse24R1u06DbYfRU8ATEY+dGjjMno0ZAu
         Ik+4jiLS5zsmWn+XBDMmNFylcll2CpI+qh6edRr07ggZfcNup+ZmzS4vRnIjnf9V/Zq4
         ZJfQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796440371; x=1797045171; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EmajhGSdpAGpR/jv5w+SkKhBS4xJYbESeDQ/WZRdpK8=;
        b=KG8u9+tIl8oY6J1j0WqpMBu7vUWSxFAfN1CU/bqxu/KSlC3JEpprYc3dNuoXQm0ghE
         1kBGqVnj2NrzMFQoQsNBnlcHGoWqD6LLM+N6PSF3Lj8yROAKyZ5LPCvg/ImB7j7i2wFv
         DJZyNNv9uGsJkPkTxfZ7mNP9+Z12rJX1/eghD2Gopp4+lzD02ZMch47nx5Y71z/gwIE/
         zk9Pu5wr1BB7wxvMURuRb5sTFYeDIXOdZeML6BAwG3mh+Vez3BA/0rWoFLO6q0/lUw0+
         nQ+dSJDLVqX0n3GMX9E+eoOt2wvXJtVM8sh+rUwKnoCgflcxT8sZDlg2Po13mVoRUD8f
         zbtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796440371; x=1797045171;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EmajhGSdpAGpR/jv5w+SkKhBS4xJYbESeDQ/WZRdpK8=;
        b=OkvwY3j63FE6DSHB1616vp4D+JtDR6zOT5RC0Ipff+mlKVP1PSk+tkkaY1L66Ztokw
         4EhLjaPubPZY0K1YbvBV3c+BuHOGDTccF3hq3LL3QixOkPFc6UirKqZ+RBamCZd2vQbm
         HZbI9rsEx7YR5msIyq+DBJS+CMgjWgf5fGmUtiIPMS9S8/8u74UqPVIpUhiGRw1iiUEk
         fVdfa1pJn6oyMxQojYtYek3mAAfpqAJV3izT0bdozKhKGtTiUWx10smBuqqigVVGLxy1
         PjafLi8qPFIU7nucqec1grIEAA9EpTxk2fWllKi9+Rw7FPBR8j3p1oqRTUFwss6M0pbY
         CHBA==
X-Forwarded-Encrypted: i=1; AL+hErHV/por7Lp65QzHNmWtpUXTbGEL2vXvV64I0Oxsf+PRcT9o0T++HMYt3oBhVfTyI7pFB3wrx3pXdf4f4lc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+Uk2/s/z0FVDXohvy4AbsdNUQLKjUD7QEYOlQDlnPzl+Ww7mU
	QYbMbjm+hJDmznQs7LFbYn3sgyhAI8Auh4OJKuBp/KRGIG90gktI5hAu/q9xHxva9pCTZAaMdWe
	r8zbTCzWJwO3+r5k890QgvpPn4Tz+WUI=
X-Gm-Gg: AZFdTZeCl2h5jgjIAeuVXvIvgLutkoyTR0lNJ5HpC0egV2Cmhpe5e7UNxgFIb8WIGcd
	3dLB3BAePBHh9iGsK0oYzsXXbptCxvucCFZAbJb/j6lq+E2/NP65qKgJO8tPRvI+n+NzB00Z5Hc
	+eqIeNwXPJQmrTQRdtObvgJWDfMNXUnjO0+uyS0QsyU4Lo4dOZMu2KwipDmVbAZsXcFLswRphgq
	EcdjFzk1wQStv5twQGK7Xomnhk8knlsbdLw3ISlUWL7tB7c5IP2Wnh8mRFSUl0wcWst0ZtHmCeZ
	8yabRQLGErpyQtIuQof3llLRWYi1+aJZsPB8Q+24c6qgRSxbpa3J88Guij3GQeNOnNsu4nIZ8g1
	SfvtPFj83Eoyrl5fcX/ef1CmGthiHdcCOdaSjdkHI7tHQ7orfVyKaTctXNx+yZfddyD2LUScfeO
	ifzRc4WsgdZsgxId6Xi0IS/OyP8UOmikzjIgCPwNs+Y1/JqSrandqoCUoQ+qn58DcARLzwenT2z
	ezxpQoJLGyDSoIneDwWGMMzNN2kYwVU6q+ISp5GCIovgP/BaA==
X-Received: by 2002:a05:6402:370e:b0:6b8:b0d6:53e4 with SMTP id
 4fb4d7f45d1cf-6bcc0c2cab3mr2280750a12.3.1796440371308; Fri, 04 Dec 2026
 19:12:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203205606.3905705-1-lee@kernel.org> <20261203205606.3905705-4-lee@kernel.org>
 <8d62ea51-d733-4720-b6ef-96ce81a3cbd6@lunn.ch> <CAKxU2N8KdVR34K7nM68D8m5UMHkE4bpsW4OkCfYJSAdGO2ns=A@mail.gmail.com>
 <765b6606-a22b-4a03-a308-f42336fef91f@lunn.ch>
In-Reply-To: <765b6606-a22b-4a03-a308-f42336fef91f@lunn.ch>
From: Rosen Penev <rosenp@gmail.com>
Date: Fri, 4 Dec 2026 19:12:39 -0800
X-Gm-Features: Aa3M54pEaX4wq2O5baBblMhmfaC9clj9ZAbMMYHKNYo-7zjTRdydCjTS6ZD0u04
Message-ID: <CAKxU2N8ysHQPssqPfAsO3DNE9J_7g7KV8rN5nUr373PayMv94w@mail.gmail.com>
Subject: Re: [PATCH 03/10] gpio: mvebu: Clear chained IRQ handlers on unbind
To: Andrew Lunn <andrew@lunn.ch>
Cc: Lee Jones <lee@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Thomas Petazzoni <thomas.petazzoni@free-electrons.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, Arnd Bergmann <arnd@arndb.de>, 
	Jason Cooper <jason@lakedaemon.net>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 5:17=E2=80=AFPM Andrew Lunn <andrew@lunn.ch> wrote:
>
> On Thu, Dec 03, 2026 at 04:05:36PM -0800, Rosen Penev wrote:
> > On Thu, Dec 3, 2026 at 2:11=E2=80=AFPM Andrew Lunn <andrew@lunn.ch> wro=
te:
> > >
> > > On Thu, Dec 03, 2026 at 08:55:01PM +0000, Lee Jones wrote:
> > > > mvebu_gpio_probe() installs chained IRQ handlers pointing to the
> > > > devm-allocated mvchip structure, but neither sets suppress_bind_att=
rs
> > > > nor removes the chained handlers on unbind.  Unbinding the device t=
ears
> > > > down mvchip->domain and frees mvchip while mvebu_gpio_irq_handler()
> > > > remains registered.
> > > >
> > > > Register a devm cleanup action after installing the chained handler=
s to
> > > > clear each bank IRQ handler before the IRQ domain, GPIO chip, and
> > > > mvchip are torn down.
> > > >
> > > > Fixes: fefe7b092345 ("gpio: introduce gpio-mvebu driver for Marvell=
 SoCs")
> > >
> > > Does this bother anybody?
> > The issue is, Sashiko is enabled in most places. If not merged, it
> > warns on other unrelated patches, preventing merging for small
> > obviously correct patches.
>
> I'm not saying it should not be merged. I'm just saying it should not
> be submitted to stable. The stable rules say:
>
>    It must either fix a real bug that bothers people or just add a device=
 ID
Counter to this would be that it would get backported anyway as a
dependency of some fix.
>
> I expect this patch to be merged into gpio-next, or whatever it is
> called in the GPIO subsystem, and then into -rc1. That should stop
> Sashiko complaining.
>
>         Andrew
