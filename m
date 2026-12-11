Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003186;
	b=QO0BV5Zdm6D6lKO5x2d3J7vYaeRn1C5UaOOft182sG+gpS0zH0ON4Ez05CQn+8eqhIXc
	 sJpNJh8D9Ur0UWf/vggudt4lS44DAjcPSFTdnOQxxiFmE/ewH72Eiig8b1KyANVmp8ezY
	 RH81PcDVqC68Ks8SiAbMy4cIUAmdLYJzGQVR+fVIJxcQDyqPKnOCLOSPpE1uxc2ZGvhzI
	 YrWwGn1Pj0/l4JFV2Xuzej6lq2AbxbGQ2fyxIiyHKMxs/eGQ3govQJtms+F1pLjzh8vzx
	 3dgNuoI38vH00LBLsu4SaDPg5BEp8YbcWLDXoe70MiJzDY8uTb1hZvdxmNJu4UDIp6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
	b=osmDl1CfHFEnPSNHHN8VfJUV7uzon0ViDaNCwM602GZTuEza6pyGIXXkmJESrfm0ocp+
	 SkNmdv9Qc3kigjElEfclf11lT+E29z6MP7RD9CnVFc0C8Fx5NGTfv7YT7jhT9wnFAnB2f
	 1qaskSzMDp46MWs+PcyvOBoqd2gMc8JOlZ9HpnP+FKIJUdAWeV2mEqQbpYniKM9DnLQxt
	 y0ZUFpk9y7vHr0vdRW0Ee/mp/1CkZ+bo0FUWQ9j0MpvMxA+R7ghpH4rWheDyvxLUMp7Zy
	 83ULhtJge1Z+g7PJ1/dJdOhq557S28Bj1EZmcgk/D8tTguqvum3grjcA0QsfNgGBNBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F1Blg80i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9A7A606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9A7A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F1Blg80i
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c55b2b09e44so174634466b.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:33:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797003184; cv=none;
        d=google.com; s=arc-20260327;
        b=L0BpV0RAt+W7Vi8FllcKJk6L+dYhkHS9CDPStZWiRc2gEkTf8HMZpXH30JocretM+C
         Ghf5orhx6Df0CrwKnnvMkVybw30VqVy1Tq2xgcYVscmjJF3EKRWjNvLKCFvtuv7LHO1j
         5M6uM6/7vhwdU7PsdkRmdJRwJ9IYiIE0V9/zy5P7jdk2h5t2g/6AQ7ww0Ek4CWu7cwpR
         K2DMUvYFQ/bnZLpUfC+WngU6FOfH+Bu1cK9pbPYZEJ7BwOkAqFn+RvsoOjELM0Yd6WFQ
         wrbJFP6zSXZQFvC9BKMAYkpuzlkagaCuaoYnu3vygmUjrB+GudElticGuN1PBWF8y9ta
         51Dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
        fh=k1d03oPPvdQj8BdXd6IyfSEKfw6kwF/I2HcokGzw8Eg=;
        b=cHlviasIBAjs+4EHV3zD/WWmKMBtAR8L0DkUkRapt8rBAdjksy564o9KhTRWZOpP8S
         8tF6+qa4TGEkKXYZhPSdbTVDVYIamGtxnA6GoFHRtlf1hWLeU3EzLKMQ7tbZOZgNtDG7
         S+1dnhi6wGjW0lOKfrVMMEE9bDO26brtIgP7+jEhAseHEr309HumTfmvNDflFqnzEVbs
         lwWi/KTI3o6Zf+LPoVnlF2x4rj6E7nx+EgwQ0UTSZW9O5nVMv3aEBQKiPGkPdQx6TZ/v
         2+CdKRSQzA9fcrZjMTvAs1giKvU2j7xCOkwEJyjzZYmJuQl7eGQ6db6Loh1+TJ1MeMCi
         LYVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797003184; x=1797607984; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
        b=F1Blg80iZFR8pzuqWYTeyOja/RJafKBOt/ibgM6YLtZWOc02R247H6vKj5Fk9tzEtW
         CHTUVmTAcpMhB1XGdBPulmC+Qe9zJfZAKKd2sq3rVd35i84ZbqTVArIKpKUHUQuPYHo1
         r/zHNMNITXaZ/RX3im7f51v8L5V/e95Z/10vYykXLsHdNVzMOraBOPFU3wnlrIPY2GGo
         K4c0REyVy+Dg7DdEQfwqc5i+NUiZgauLZx/9kypA2dpSr/ZSZAjwp4MYPcC0m473GWzl
         /+F6FkgBC97eA1jETPRJ/340eTF0+tgKDz2q2tPg2GBhfx9OWZD2JzZ0A5WQvOqU4zxQ
         cbww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003184; x=1797607984;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
        b=Vp1xovOVppkXHtFroV+C41j8RHcY40HRV1/YBvECyfw9unfjrmY3jYR1t+tIGVxzGW
         Hiz0L3LqSl5YuGEJMxr7mmsXD9OFdPxwFqG0LpVlJUkgCT7KWGrth6+HceKOG9G18vJl
         ulBrBnLAkwK6a8tHUt2YjbFYLJA8k6VsgoAQz9VqBPNjHgodMNTL0xWM9x3pugCt5E2Q
         g1eQYEANJNyJxS5bcLa7/vtwYN2tIK/0RSaUPY+V8xXbul98Ppnw5aTFwsATCLVw2CUu
         BMn5rFCMFVXGnDjMMP4sxGtJkDIVT/dc4PEhyxZLmK/BqDOVlFWMv1jEu2FYmDE4eDmp
         M0rg==
X-Forwarded-Encrypted: i=1; AL+hErHEej3NGpRqKvpHwdMAb9afS1/RYl1sNDESlKcKProyN2yKAMbQSh9phF5HXbziNUxuaQbKPn/sNSdgMbc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8rLBh6FwmPcGEQP8tNIzocdiY61YV4tMD9rUNNpsrUw+WL4S2H
	agDwETGfqx3DCvMUPzsG1r58XzmaPLPDB0PfoUUzGuXz2bJSn/U4ovaU7Aqm7+eOQk5CGB0Ruq/
	TgeORJh2GJWO2OE8zSfmp/WDFTjIHpZNhhUMaxQ+k
X-Gm-Gg: AZFdTZeP6WLJF1p6IhdoOkSkR2GeSO1Q+R/qfv4Zzmf0+yvARHEVHOdE5D/9X/IyAr1
	r8X6Up7QrH6urq0+FuZ/VhhmL/R2y9ggITfq1WrJrw8SAl+gW4H9OK6ksIVAaZDI+QyjpRjigUZ
	eWl3U4frOIGh2rROG5kfkquchIjWcsWvI80CZj6kx9hm5gWH2NFqGINbYqxDD46oxhw2gbTg2vm
	QE2gF+wVM424QdH+T9kjhZ095/s0rABqnT/fX9KxP1Q6BQu6Swtn2QjAWB6zJl6+b0DLjPJyHV7
	CS+IOyUumXo2EWDMgYqtf6iZI5Z2d6CKo2W3+keT+OB+jqw8NSrtfQr4/xpvh2iCsRgWPKRv7K9
	bljRVAj9DsykKaSB6bHX077Rf6Eb//0xHZC/nMQKtn3mfcpxP/B597Q0VfTUAlVYnFAN+weAu/y
	QQz3VfLdaoa9WFUIsxEUvEbZN6Fvqjm8L37XVusLJN3QEslv0dw2EulROMQNgQzkWxa6U16LDr7
	4RrCmbPVabQdIwNGMCBYj0Rzj0CIdKcZtQOCuEvxlVnq2aZDYlCR5ta
X-Received: by 2002:a17:907:1a91:b0:c4d:2f6b:435 with SMTP id
 a640c23a62f3a-c55d1145e06mr243311166b.18.1797003183654; Fri, 11 Dec 2026
 07:33:03 -0800 (PST)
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
 <CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com> <a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com>
In-Reply-To: <a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com>
From: James Houghton <jthoughton@google.com>
Date: Fri, 11 Dec 2026 10:32:26 -0500
X-Gm-Features: Aa3M54rLwQmb2uP-F6HoUOIM-gJLZPjvobrJ2xVT-fVDfcC_IBYqb-kTx2tAHuE
Message-ID: <CADrL8HV0hqxHxeVo8iq9OyMu40omNUBMwdW3-smjaZDzttZBxg@mail.gmail.com>
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when
 current->mm is NULL
To: Arnd Bergmann <arnd@arndb.de>
Cc: David Laight <david.laight.linux@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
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

On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> wrote=
:
>
> On Thu, Dec 10, 2026, at 18:00, James Houghton wrote:
> >
> > If we could make "runnable without an mm" compile-time enforceable,
> > then I could get behind the static analysis argument. might_sleep() is
> > a useful preexisting analogue. If might_sleep() could be made
> > compile-time-enforceable, then we could make the current->mm check
> > compile-time-enforceable too.
>
> I think I'd also prefer a compile time option here, but perhaps
> one that is default-enabled. CONFIG_DEBUG_ATOMIC_SLEEP is usually
> turned off in distros and mostly used for debugging, while
> CONFIG_HARDENED_USERCOPY is already turned on by a lot of distros
> and by kernel/configs/hardening.config, though the default is off.
>
> I'd also be fine with making it part of CONFIG_HARDENED_USERCOPY
> itself, as both the current->mm check and the object size check
> deal with runtime detection of usercopy bugs that can lead
> to data corruption.

Putting the new check behind a Kconfig (that generally =3Dy) makes sense.

CONFIG_HARDENED_USERCOPY would be a good fit conceptually, but it BUGs
on failure (and its checks are more expensive). I think many
production kernels will leave CONFIG_HARDENED_USERCOPY off but would
want the new check.

So I think something like USERCOPY_CHECK_CONTEXT (bool "...." if
EXPERT, default y, in security/Kconfig.hardening) is probably best.

(To be clear: this Kconfig only applies to patches 7-9, *not* patch 6,
which adds the current->mm check to the nofault helpers. The nofault
helpers are meant to be callable in any context, including without an
mm. So the check must be there.)

>
> > +static __always_inline bool uaccess_should_fail(void)
> > +{
> > +     return uaccess_without_mm() || should_fail_usercopy();
> > +}
>
> I'm not a huge fan of mixing these two concepts here and think
> keeping that in the caller is more readable:
>
> @@ -114,7 +145,7 @@ __copy_from_user(void *to, const void __user *from, u=
nsigned long n)
>
>         might_fault();
>         instrument_copy_from_user_before(to, from, n);
> -       if (should_fail_usercopy())
> +       if (uaccess_without_mm() || should_fail_usercopy())
>                 return n;
>         check_object_size(to, n, false);
>         res =3D raw_copy_from_user(to, from, n);

I agree. I'll fix this.

Thanks, Arnd!

James
