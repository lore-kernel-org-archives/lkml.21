Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269815;
	b=SkuffD2m5prguk1YKJTSrmlAGHL02nsc2wwH0/Xv/KF9CWpFz8CNdEeN3i1JMSBgYfNN
	 E39FQ6eSxjabsZjnz1iCYWy51niYBl3APw8+g3kgCiqFqtRBB8ACB9FHfrbnR9+lvRrru
	 acuH6dQXIXi9l6OgpCf06mrdcwKwUQLjKcSoZxF4WvuPosxwFJK/IfOCEp+9+QaeK0L/G
	 bFBe9xScAZsyE7jmX566XW4JrREV4M18ZWoo41ekh2d9aLbOuUSwN2NQRhkjV3DWz/acI
	 03tCz6afSshm5nxr1PJGhb3kMWKPpU4bduhDfFG5b6QN45RYxWL752KleOKz+/d1A3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VOSMdp+eBoC8XaEEEP2DlGVldS8vbktD39RXX04fpeE=;
	b=nnBh32Z4pHiPXKyNEFDf4U0x87upBty58zJv9AXSwUkW9CtI2b/5hhbC9aGsoqak0tYF
	 YTlGO3lo9aSIbyrba0YxpiO3oiK9FWTKOAA4OUUtsgIQp47FDX/5jSgdprflfFdQ5b1F9
	 60KDFYHnHSrI9XEoohmt3iHJCWOh4hcObe2L80YKQAUJSIYkB8rBjgN/YHxJ0eHf4KQPN
	 kp/rnH5/bw1NI52+CFMpUi9Vh2+yAk/HTu9WnzWzdstSjxo3K3re7o/b5SrIKVR22Jn+c
	 HZ0et+8RB8GpO13kHEOHbx3UoU/3xfsFRvwaS/x1YuSaX+/qB4zYYPFckXPZtpSmQAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y8l8lhQR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 788A9606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 788A9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y8l8lhQR
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b51871c5c4so3251187b3.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:36:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797269814; cv=none;
        d=google.com; s=arc-20260327;
        b=QN9tKzRqvFYJSXXHXnhemicolLytkRHkkAINd2o2sMq0TIw9LERMWJDdKtgsPYOo6n
         Stif3aqAoT2ur9ea06ARuYjtq1ohFMn1yABhifER92g/j4sYSSSNCFWPfdB07k6BuZ1H
         lvVAuRBoSle2IUD4uZ/tyhLtfNpP6YUTSMclir9Vj6iG/FXHBmly2fwfUh71v/QixK/f
         hSHmVVJuJUffQ8P+t1tNyC8nKI4tf+G7zuz7jlqJq3v/dLBdx8KhY2uPWlxPI+WG0EXN
         VC0ttyHsk//dSuBBEKa02ZU+6T4UyK3LMTQLQbXBoUuByIyJUDhNKZ77msPp8+iD6Lo/
         06dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VOSMdp+eBoC8XaEEEP2DlGVldS8vbktD39RXX04fpeE=;
        fh=Al/P7FsHWyA0gVC8czOQG2gKv81p8qt6jQk11jW8RgI=;
        b=AiSY5z5v+nKEGAulNxhwR6IP27uj2vsF5PJiHAYRzyFG65xWSG4j2fDCUdV4g7ujTg
         xWrcQhmgGvVQCRv/L0yUNdIqCdzLTK9YGfHCj4hJyx3zB+fRIr9l9qvtzhE7OTb34q+c
         umxvc6JER+d9sp81AYU6dw5Rdgjqy8zBsztFyd0h+TntgVJIJfIJ+n4CAERQf7pNFTVh
         u7IZGx1kUYa0TYheBDWEx4JwkBD2ram6qx9sdBo7XrnKfgyDsjUWkoG6zotFn/ZZ8pGa
         YKILisRKHX0LGaj2B2rDX2yp9KJNk0FB9be52c+NjV/M8FoKa2inYkuGoucl5Ynq5Gbb
         e/tg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269814; x=1797874614; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VOSMdp+eBoC8XaEEEP2DlGVldS8vbktD39RXX04fpeE=;
        b=Y8l8lhQR3JR6ZOwsbJWWS2b1m/fbg6aFQFO3DHLbPHPkFWUYBEZkoG0NVxyNePpEbF
         tBY1M0Lzkb3QxlJjs0lUt2wlAbfp9TF6X0MgsdeRE+EbDk5whPSUQlIHI1FbD50uwOni
         xhOCL4RhLphtvdptGm1Z6lizBJ9OTwhD+9BF2/1GzZjlXrWn6yFAyr/mZlP9n0wMqsjq
         HKjasANxaVoXfQxF/Q+9p5XlOr9ISVUBRNLn35INrYgy3+5e9PYXPdhdztrLUuOGMwo1
         Oba9HvEU7iAZ4jYb1XULrEoEvwtjwAZmbl1aepg1S7yjC1D/qdZfAnelHV7RDv75XCev
         UoQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269814; x=1797874614;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VOSMdp+eBoC8XaEEEP2DlGVldS8vbktD39RXX04fpeE=;
        b=wn2ihhxJltpO3k0P/iKjLe2nH+tECmnLwy1ip1Y4Od5nnF8P8CxiTb6yQ7ZnyNqF4/
         UW0abSXwMeAtpm/FmzE/bPls/2DkqoxIqLamECsXf/ad6NgEda3ZcVb4/1n05GMMbfK5
         o5nkRBSFm4n1Pc3Bhr+T7tFX6W/N6NdaCdNEnpzSDhAXcawWxMJ1UKBo6JAzb0lW8FXn
         k8uLvIRi/Pbw1URY1pOc5wSe7hTZXqrCWUEOu2QewV7Xx4NmsEzwGxowgtzq9ZCR+aDI
         LrYitsWnrQXtRXX3E2IkOD1eOLj+oX3E+gdlo6GdbLCfJKYKOnEgrHO8+OKzAdA3hqZ/
         SC+A==
X-Forwarded-Encrypted: i=1; AL+hErGGSIUWTVzLauM0JPuAdZdxQZHsnzsAahHepg+hPHtJi4J50TC2+Q+WvyKV4SB4apM9WLTBL+jgccmAsQ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdiJHLj12BXquJ74Y5XLLdjEeqs/MPiIxGqH0PktP7ci2n8j3e
	E4hPtbPB5tiq8NmU9tays3jlI8cuwved914DI+dABradMEekrTHgmJ5rn9NBBRWRf7NTMwMR1fE
	hdSD2tryVl6e+dKoT5lm6+2MHSzn8pXYV/+40dMs=
X-Gm-Gg: AZFdTZfB6UTScjeUJ/rEs2WKnYNcXUJYa4eL3OVRxEN63o7aKP+HbCVGI0QiGRM2HNQ
	joB2kdkQr6sxAkZ3Fva/ZKkvjcwy4wWc/D3ltEED0Rng+8obF3ZtBfFwL/W2p433YIgUEwoh1wI
	0gtaUS+H9CjnMQrPU/dD1m7KZGjPLo0NX3FWjeGB+41UlH9mdvAvWq3Y8FAWvpGu/K+MolSpNbn
	o1l+Jyc5tGt8mUnjAD3xwJI+xE9zPFRr4QHrtqA8WiUU+FfpelwD9Z254U9vY65wiB3Gu16iwhl
	bNdYjNflIg8N5F0QhtKK/QI98MVwLy2KXaHzM/xc0tQmG0LsAbsU/Wh2kiOXgeP/uBVOK9rhujn
	rE5mUTjZNWGci+1O2ZJEgTPzSPu7dMZaQzHxK3NhXHfM2MXnAwXJUWnpmV6aolI9ZOSepWsYtCY
	8WQT6U4zC8S7S6PY4=
X-Received: by 2002:a53:bb86:0:b0:67d:a846:6e0a with SMTP id
 956f58d0204a3-6808eb165a6mr220703d50.51.1797269814533; Mon, 14 Dec 2026
 09:36:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-jump-batch-261128-v6-0-3c6a1664e80e@gmail.com>
 <20261212-jump-batch-261128-v6-3-3c6a1664e80e@gmail.com> <20261214124906.GS2668804@noisy.programming.kicks-ass.net>
In-Reply-To: <20261214124906.GS2668804@noisy.programming.kicks-ass.net>
From: jim.cromie@gmail.com
Date: Mon, 14 Dec 2026 10:36:28 -0700
X-Gm-Features: Aa3M54ofplhEc33ohCeVMA1hFP7XRJExCeHRNQIic5WYylrPKCkMgz9fs6q2VQo
Message-ID: <CAJfuBxyCR3HiHX8xqbg-sz_=XY4xOtV+kju22gcnFY0xjEGAsA@mail.gmail.com>
Subject: Re: [PATCH v6 3/5] jump_label: Add static_key_batch API
To: Peter Zijlstra <peterz@infradead.org>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Josh Poimboeuf <jpoimboe@kernel.org>, Jason Baron <jbaron@akamai.com>, 
	Alice Ryhl <aliceryhl@google.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ard Biesheuvel <ardb@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 5:49=E2=80=AFAM Peter Zijlstra <peterz@infradead.or=
g> wrote:
>
> On Sat, Dec 12, 2026 at 03:47:29PM -0700, Jim Cromie via B4 Relay wrote:
>
>
> > +static void __static_key_enable(struct static_key *key)
> >  {
> > +     int val;
> > +
> >       STATIC_KEY_CHECK_USE(key);
> >
> > +     val =3D atomic_read(&key->enabled);
> > +     if (val > 0) {
> > +             WARN_ON_ONCE(val !=3D 1);
> >               return;
> >       }
> >
> > +     guard(jump_label_batch_lock)();
> >       if (atomic_read(&key->enabled) =3D=3D 0) {
> > +             jump_label_flush_key(key);
> >               atomic_set(&key->enabled, -1);
> >               jump_label_update(key);
> >       }
> > -     jump_label_unlock();
> > +}
>
> > +static void jump_label_flush_key(struct static_key *key)
> > +{
> > +     for (unsigned int i =3D 0; i < jump_label_nr_queued; i++) {
> > +             if (jump_label_queue[i] =3D=3D key) {
> > +                     __jump_label_finish();
> > +                     return;
> > +             }
> > +     }
> > +}
>
> Strictly speaking this makes the whole thing O(n^2) when enabling a pile
> of keys, but given we're bounded: n<256, and the real cost is those
> IPIs, this all still works out I suppose.
>
> Just something I had to note.
>
> Do you want me to take these patches into tip? They seem fine.

yes please.
thanks for the review, and the guidance to get there.
