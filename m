Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797009666;
	b=EezCYuYWYMEzmuF4NIvIxp/0TxBPS0Ts5iyp6e+uex6VwfRa/5GIPcO7n3HcbMu46DJD
	 FQtFdDCAKE9UNgbZqwIz0Nlkf8xzrEo8C7Wh+dDNGek5Vpol5dldLJ3DBnKYYULYd9t2x
	 LL0B1iOrISGgn0+XGjh3RLE8LlOVx3gjyQ2NBqNooL4x7nNC+fI3ZKrRVbPI2JN4DU/d2
	 2wkAjZoP6/YrUOcoUpPRIcqjIMGpsUBh4Eur1r8mdo/X7yidvUVUPFoSxvvTUMa++vWUF
	 8XKFdipOLyvrl8NMbLg/uJrY/Geug2cQTSrpU2sFvHwU6VELhx0+C/atN//NL9prUjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
	b=wTGRYs4zzc/GJvus8cxcvQOOu/HXIgxfw93Pc3Q8fAEbWsPZ87djmSJPeX/FV/g9rsf2
	 VoKyeuCDk8pB+v7GkCfeQZBR4MEaaVvjzJSzlsgcruYg6mqByfnzQXqFrHVevh6Dn+dzj
	 pbcgiup8xc1WfvZfBQ+BNOOtZ2U0+gmgNpcE6XAabVsnIT6aiMB8QzZrxcWAydF2XiKTd
	 eZ7ZPbNrK/5DNFO9F+avA+s0hQKbYOHZREdtEkKzwDkR+2LSBeGBrwl05b0ATXK5jG/5T
	 eJgFmE3+5ATTkaSgNQNNuWnYSDkllLHOh6pBcB8PWZdEKNoLMKjHmlAucgvwteQBnZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nVPyvtLZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB288606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB288606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nVPyvtLZ
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c559cc3d4a9so190053166b.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:21:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797009664; cv=none;
        d=google.com; s=arc-20260327;
        b=J1w8uhK2lwFrRSS0BjHYiDt19N5UhckeRJ7tLUWI48sWYBDnjeK3nzG7RE+oVNrvZt
         pKQk7jKxs+7+dIFHMRg5eGpZoERA2YB46GBYjYZwm+Zp0NdwgwL9J/YYCEkxtAUw35h7
         hfr/Scy6k+7B07VHMrHKMUyGpbr0KRgRFKHymZjn35XOxfzoN6JhGGwfrgh+rVAeDePY
         GBSztMT08qxG+iT1qhpNG1zVC6Z23eJXqhElArWIMdnJ7cQFogrY1bWaYBozIyfd2X30
         ykUIBSudAto5uEZPddaJCSyii/GBLRYVqcbSVNZbm2+YdH597eNjJ/TwUWj3RgWsaDLr
         msmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
        fh=XmGYIlsb6s8ukv/xl25+WcmXHenDsfdHoy8t36NXpSU=;
        b=IHri6Q/C0SCSuoQ93rjybqKpklIjVDASX3Ab8apK3820AVqXktvirqwNwLh/DqM70i
         w1eTyy2Yf0HyfpL1WctkySoPggw92FCbzmlXmpF6FwktZQIfXtu+UIzWL5TO/Xz+N/m3
         N3CufL8xDglqmm1/iNrloqyF2Y1EzQvg09dx3Efs+9+moosyhQ0p62c0zXub0xAmHzZj
         54Bn6vET/uDQgIbqKi3+EGLCFw9CpdhuGp2owcsvv0rGyTXUhzAcQ0cyx0Xy6M5P4izi
         FyTf7R/UQ+Yu/eJ4yIQdTokadgh48f1EJRtexQfr3AvqeMSw+XnxnGGh+Xe/0CZsHjkt
         hGKw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797009664; x=1797614464; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
        b=nVPyvtLZwdidl3yU9FTvZPZSrVTx8GyReQ0r85GRohFbyfgcCQWX/6sorhOdRVBUuM
         fHaU+lKbaM24W6AuXcMeU114WDlHGuMlWu8tep/PGyXRuC753b7ADCbLtd4zP4jpMGAr
         UW9hyzJKxtp0FA62997qGVpxAO6vJmWWgj/zJvpShHm2E4EElRNGxNxeH/x7lwi34Zvv
         QKZ+2ceKt/UpvaGS/RoqFiGaUaJ8J1vyyOWwYVBNJxytG8pwgV5XcEmXo+4urRFJZSQe
         HXAbXe90/G3cOk2s9DADQLqATEMuiE7TnxGK0ASYC3/RQuOIqo85WzrIW3eza+U6zMl1
         nn+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009664; x=1797614464;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
        b=QZTCr9VpfXiny3ocYDwvgte0tyVFgwasQ4W/yNd+2SXFfCysa4pLOWgZC/g/9DUPNr
         jDxhRRvdqlyLr63MOHtFT7Ov22sCM45/oSd9BGwWmMe3WvIcyyT0XbFMtMXVxQ0JMPks
         d/g6ANdKElkNbTQXZu+eWYdr1XNbFk5WR7VhgoYHYqr4dkSQNR9Jo6AB4TzwoOVGoHTP
         aK/QWoz2lsTbEH5VYWz5Bd1RzawuXMq3C8eYqcmc7W7nOt7K/MTJ+fZkdbXgvZ2wjUdX
         JKCjEJR/FCnmWFoBC7mFxV+tA/2WdqWKqkTeRBsVrM8yJoMIzT6JO/er8IPvHUauj+pf
         4aPg==
X-Forwarded-Encrypted: i=1; AL+hErHyNFfA95ecDmiY8mBWuo4sbrTSZf6eQC1yw0OWOwVUVFmo0GDTLLd3ghDPZJ0vlB39pl10bENlPnm5pb4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFq9uNT6JU0gUCevsoPdeWWjYVj9VRsrSAuLbhlYQiq1c1rEHCa
	bqv7/BcHyze0lMZc5Z42q24FuK/6A2VkPEXZDGvwwMPUttioqquXL3X2NWgpOgqk4GtHWAB9b0B
	6PHYpZCIqR4VnsXIz1TDh5864OWPuZEIAbUHU+bQW
X-Gm-Gg: AZFdTZdYj+vJYqsU/2RNlWrY4adzOZAjTnixg+PlnXxpfUpQJiRXyT6yNAldAwt7qKN
	jasdn4lfvl3+iqJwGwYij9nO7H/Y2MFnWfhu1NcYTBjq2W1qHe+IFKDSVbVRFbnwvc6j4rfDLzn
	cmm/C4zcxbLrKX/qA4Ze2fVmvk973dhoX36HsW2Ae00FOqLEGP27caJkjpm9X2WUfwfVSXwkXtu
	UMsSO2vDqNaFF/LYbZfm3jlIbt7zxnzVreSlSYfJj1utPWD3jmnQf6Tcy5f7jLY8PxN20E1tRJc
	KMbyXfXTvK5kte4GQd9vxxI83BiPFmzGC+1Ljzf+WtCHYfrwrEn20zT80UWKMUlA5dCvjDBesIk
	XatnHjGVo1T437LJ0S7NfRaHOOO8xj0ViLfkrpfwjkzOyHLeo0kEnYoB/ZMlBuUQ9JBG9N9YZ1t
	qzvko42RLea34AFCcP1RmxoixXg34X3T3yldHMxqTqO8KIIkk/ckxQHZ+0H4HxTfnflSQT+8Azj
	tCwICxQt+rgiuak6AZTF2o8PgY6WMnEXA==
X-Received: by 2002:a17:907:3f96:b0:c55:85f4:842f with SMTP id
 a640c23a62f3a-c55d11fe36dmr222304966b.30.1797009663642; Fri, 11 Dec 2026
 09:21:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-8-jthoughton@google.com> <20261210100636.08ecfdc4@pumpkin>
 <CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com>
 <a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com> <CADrL8HV0hqxHxeVo8iq9OyMu40omNUBMwdW3-smjaZDzttZBxg@mail.gmail.com>
 <20261211163818.108a6263@pumpkin>
In-Reply-To: <20261211163818.108a6263@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Fri, 11 Dec 2026 12:20:25 -0500
X-Gm-Features: Aa3M54qsjHjxTqzYDoAfcbGz-mGBEzhz0uwi-ren1SKLZ8ymQQYO8R77pdsZHUk
Message-ID: <CADrL8HVhn9aTT4v9-QuAfbRbyo6M_iAqBAym0xDwUEtsrUHfSA@mail.gmail.com>
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when
 current->mm is NULL
To: David Laight <david.laight.linux@gmail.com>
Cc: Arnd Bergmann <arnd@arndb.de>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Sean Christopherson <seanjc@google.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	Christophe Leroy <chleroy@kernel.org>, "David Hildenbrand (Red Hat)" <david@kernel.org>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	"schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 11:38=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Fri, 11 Dec 2026 10:32:26 -0500
> James Houghton <jthoughton@google.com> wrote:
>
> > On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> w=
rote:
> > >
> > > On Thu, Dec 10, 2026, at 18:00, James Houghton wrote:
> > > >
> > > > If we could make "runnable without an mm" compile-time enforceable,
> > > > then I could get behind the static analysis argument. might_sleep()=
 is
> > > > a useful preexisting analogue. If might_sleep() could be made
> > > > compile-time-enforceable, then we could make the current->mm check
> > > > compile-time-enforceable too.
> > >
> > > I think I'd also prefer a compile time option here, but perhaps
> > > one that is default-enabled. CONFIG_DEBUG_ATOMIC_SLEEP is usually
> > > turned off in distros and mostly used for debugging, while
> > > CONFIG_HARDENED_USERCOPY is already turned on by a lot of distros
> > > and by kernel/configs/hardening.config, though the default is off.
> > >
> > > I'd also be fine with making it part of CONFIG_HARDENED_USERCOPY
> > > itself, as both the current->mm check and the object size check
> > > deal with runtime detection of usercopy bugs that can lead
> > > to data corruption.
> >
> > Putting the new check behind a Kconfig (that generally =3Dy) makes sens=
e.
> >
> > CONFIG_HARDENED_USERCOPY would be a good fit conceptually, but it BUGs
> > on failure (and its checks are more expensive). I think many
> > production kernels will leave CONFIG_HARDENED_USERCOPY off but would
> > want the new check.
> >
> > So I think something like USERCOPY_CHECK_CONTEXT (bool "...." if
> > EXPERT, default y, in security/Kconfig.hardening) is probably best.
>
> Hiding it behind EXPERT doesn't seem right.
> Isn't that usually used for options that are likely to break things.

I hid it behind EXPERT because the new option would just be an
unnecessary extra decision for most kernel builders. It's a pretty
obscure safety feature that kernel builders won't know if it's okay to
disable.

But if you really feel strongly, I could remove the `if EXPERT`.

> Can't you just make options like HARDENED_USERCOPY enable it.

I suppose I could make it `default HARDENED_USERCOPY || DEBUG_VM`
instead of `default y`, but I quite strongly prefer `default y`.

James
