Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797755826;
	b=tLtJ/GLHEHvRPSpKZDYgotfhMoUpD4aOvJy4pWk8jiaN15ErKKxSyUJMX8X+0aKrCpjb
	 LIQy3/dJSOkObii7v/qCv2b4+cyc/knliT/49aqkIyZ9Ah4T5V/jAEVdoeMW8GdZR3hKc
	 eZw5DD/w7bmAlrhUPmWlFYgEX5P8VlrHUu/spsAlvWUWkQaejhs7wROWEfIeDZxhWJ92F
	 NA9/sPRSTpwD93vgVmN5ghAKyWqMKr7v//WOQqMLIZVtjvNONhzjhoqsx9ck1dp3+g6Ik
	 /8YZ4XzUbl4lbw+cuplHMSe3hMgjReQ4uVEj4M3TkwPlNZSLZqPAm+HlyVT9NQOEsLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3SX8C35JYyBiOQNLzeHt3PPmxca2c1fQNilLdw1j2nA=;
	b=cDODEaf86Vrq+qFMT85mbUOBYmar+yhNibpffkp8r9wsAr98GI2NpdmrXkc/OD5xwCKC
	 oG3xQcp7jMg3RM3FwcBhinMhshSgA5wwiqlqBbJq/9XyeALMr77/cGtNDLE9/s9J/8Tu0
	 zLcmHdC4P4wVpeurFO3DJyvSY38g2r5Oi5DXgp9r3jFZf0tqS0Nk4Xg9w7I4CN8mwkRuk
	 SesPlESJm1JKQByx79seKiFit1i2xkUAYqW03DjbMEdQrptmvl88jj4GSX5yTbLiveLrS
	 r2NMNJ+REnj8ESwfXLZKoP/mB4qneSNs/iTJoiu8O7vKS+g5E7qDdKNDwW7+KITsrkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pw4OjSu2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D807D606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:37:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D807D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pw4OjSu2
Received: by mail-yx2-f4.google.com with SMTP id 00721157ae682-8b8ef652c9bso2762527b3.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 00:37:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797755825; cv=none;
        d=google.com; s=arc-20260327;
        b=PsPPi6eQQbAwIT+W7P6jDr7PGLIIjR+67iZMiICRjLtXAfOZrKsWtQJE1TBNMDFiH0
         ZT5XasDvBEi/w4q97Q9lIV2IqJ2yl4jh6+bwijUa9xhv5dWrb/ycZ1I6Kn0DejrUer3h
         pZ0wyKIaRFAuE0YCcTm4/s0SCafd0VdJgYXIXYOCacTbMafUe7fQ2JJZITUfHDuYOB0B
         EdXVX7q586MqiEqQeqziQTdXncXrHP01J8OcW67eYNRK/mNi8fN5EtHJwefXBDsVAtRe
         w2pE31YLD+y8jmDqm6FmBFlENqWVgKEsXaMHXC+Y/bKSQA/zOvWOTQ39M+Z0N4GFiXPw
         h7EA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3SX8C35JYyBiOQNLzeHt3PPmxca2c1fQNilLdw1j2nA=;
        fh=l8eb66VLdtrO3Ns0o32UUehwqh7Q1ySTskYljFLSspQ=;
        b=fpSQsogBYY39Wf6ffbbIvLV/C1NxVLckhV1v3Aq0CXDGuGdsFjoFWwoWLVfeuJ30N0
         PlxVnbFwrv6SUPieZAXk59apaHrp4uOP1E0y/QPrLVjrhD4u3l9RWBm5pTMmZUglf7qc
         xFiRfMM7nnwB8brBD4r8WdftHn7YBEa4FP2jPsgwkIJsHGrLh5OaQMpMuKqG0B3XC+aD
         ifwvQICnO2xAHn6qr8J7nnUN7HGFwF6JBmt2bCvjKmSdG2BJt102j/15mzaUFdDCczCy
         0SY5D7R/bXGy6v2Li3nOr7e2jGowV+B2jbtIt7Xlk3EaNRKnOIpCrHOrAzXMoXMcwXtd
         1t7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797755825; x=1798360625; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3SX8C35JYyBiOQNLzeHt3PPmxca2c1fQNilLdw1j2nA=;
        b=Pw4OjSu2WdRvxY8B+AIPkUONJsrQaCvZu741WzpeRAXRgHAOUZv8wVVPXcBMUFeHCR
         alNmhrkn8EaIhtGjX0WNSanxaOL+l1kQuojE1rrWiRIIg/Dqr/W8amSXW1qZvMyt7uQL
         nz5E498Eyfe4sfyTsevzXdtyM0UDpSYOtv9Sj1eiC1Jthh9dksVMECAkEPkZOr0yzV1I
         sh1FDNDWxVBNJm8Cfh8+F/jJkKjZgZ5wosQw+pveDVJVjyZVAH4F7Wjg6xO4H+7r+TF5
         /jJbmZKe8eYO9c1ghpkN3qFlPvtQmtWcEsgSF1IZhztVIJM9mCBEnfJ4xmX0PaciJp+9
         f8/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755825; x=1798360625;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3SX8C35JYyBiOQNLzeHt3PPmxca2c1fQNilLdw1j2nA=;
        b=0fKMeTz+qkotek887YfELKvU/ycU1Ux7bKwPCmbrIrZoAZWNiJyZ7F9BNpbr2Fw35a
         JTFDm3CTzn/BL4BNuLWc+fACadN6oSyMhvWpYR1Z8BrwonftLEn2BozDJ4M8ywxWX2je
         RUW0yPhTItHCTR3MswuGDLn2ZaUQiUy/kTeZbCyvWXY+/7c1rHaA0tHKNpGsWSXQhDhB
         nfF931mYOqM37GQIPRzdrdwQhUQ1X7bWfwBiixAxGD+B9ZJRUwloYiX5ZgyhvSoP9XQC
         f3pi4VQfPTyOz53XFGulEk0feW0pMDrkylpLmB9hPFYxBSkHQX54DC2LpHu6KlqSzOWE
         SD7g==
X-Forwarded-Encrypted: i=1; AL+hErG8NMV0UWxTox9FKdQ3mcWWkcIlJlIIgZAbvPviWSxvBm0eaeZTPYKN1q5gvsUPWknRExpGNMYznIUC5wg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhOI5NHsAgevadAHstvW91J3+GRB/wKT23luMFq/Tx0ooPhcDv
	cR8zSWZbeL9myR0tt4w7/hMsU4AlhCC4LFkrymctdf0J7ilxcyiWMbTOriQwgivSxRE1HeAddfd
	8yDKs9u7LRMUrA5DBmDCTLZ3QbmIyJqY=
X-Gm-Gg: AZFdTZcWgGVYyqLBzuDVUqmW8eRGHbDCFGMasTaKULNXhAPu75fj2GWuNgUOlx1RVrt
	29Ec7Mk83R10B7rnxeJ57lKDAkk2xHXpypSV8AEg+mUMFOFSG/RM+h456isFh4DJwlp67uU82Fy
	X+uuqWjobBcJUEcRy3OrvuesFQaFG8EydsVLc1bERw2KT6TUpmIPBs32aOHcA1ALbcZ5GlQxHdU
	68EPSWNrEoy36TWDcx0mecNntf/2i1/2WffDqldrUolHulDMMLIF355pErTw3eytrj2Kk45Y5nQ
	+txesAKIS3rmQrFWQ5zNkI7zmYqPJSyUuAG+Y20Ra/aNRzxbXxHBBT2elPmUkAEwL/DDyYDDuKM
	Iqv4rPdNQrrx8/Qc9flXZqddDTOZ7paALCERpNcoTRWM1tv9Co5+S324h9uw=
X-Received: by 2002:a05:690c:c95:b0:8b8:dfa9:50bd with SMTP id
 00721157ae682-8b8e3395bbemr14416867b3.33.1797755824658; Sun, 20 Dec 2026
 00:37:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219082233.735061-1-l1za0.sec@gmail.com> <5ad3e3b0-e072-43ab-b2be-fea9d42ebee3@app.fastmail.com>
 <CAAwbnpdG2C9b6hb9xmLMYkfFxxUoyqCQHTan_wvYT7qrkxbb+w@mail.gmail.com> <93e943cb-03dd-408c-91ae-ccb36e5ca69c@app.fastmail.com>
In-Reply-To: <93e943cb-03dd-408c-91ae-ccb36e5ca69c@app.fastmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 16:36:53 +0800
X-Gm-Features: Aa3M54qCqRGRNybGs5zWZVmSnT-JdRY9I-gshfXHOj2cj3W1g1cjYtlzF54QRrI
Message-ID: <CAAwbnpeQ1_UVcx6EMko551hnESmTJy-FFxioa+hJ7e9AJ5qZ5Q@mail.gmail.com>
Subject: Re: [PATCH] efivarfs: initialize statfs ratelimit flags once
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Jeremy Kerr <jk@ozlabs.org>, Anisse Astier <anisse@astier.eu>, linux-efi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 4:22=E2=80=AFPM Ard Biesheuvel <ardb@kernel.org> wr=
ote:
>
>
>
> On Sun, 20 Dec 2026, at 08:27, Li Zao wrote:
> > On Sat, Dec 19, 2026 at 9:45=E2=80=AFPM Ard Biesheuvel <ardb@kernel.org=
> wrote:
> >>
> >>
> >>
> >> On Sat, 19 Dec 2026, at 09:22, l1za0.sec@gmail.com wrote:
> >> > From: Haocheng Yu <l1za0.sec@gmail.com>
> >> >
> >> > Setting ratelimit flags after every rejected request clears the inte=
rnal
> >> > initialization flag and replenishes the budget on the next call. Set=
 the
> >> > message flag in the initializer to preserve the active rate window.
> >> >
> >> > Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> >> > Fixes: b2326338dc68 ("efivarfs: Rate limit statfs() handler")
> >> > Cc: stable@vger.kernel.org
> >> > Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> >>
> >> Queued up in efi/next, thanks.
> >>
> >> > ---
> >> > diff --git a/fs/efivarfs/super.c b/fs/efivarfs/super.c
> >> > --- a/fs/efivarfs/super.c
> >> > +++ b/fs/efivarfs/super.c
> >> > @@ -96,12 +96,13 @@
> >> >       storage_space =3D remaining_space =3D 0;
> >> >       if (!sfi->mount_opts.nostatfs &&
> >> >           efi_rt_services_supported(EFI_RT_SUPPORTED_QUERY_VARIABLE_=
INFO)) {
> >> > -             static DEFINE_RATELIMIT_STATE(_rs, 2 * HZ, 5);
> >> > +             static struct ratelimit_state _rs =3D
> >> > +                     RATELIMIT_STATE_INIT_FLAGS(_rs, 2 * HZ, 5,
> >> > +                                                RATELIMIT_MSG_ON_RE=
LEASE);
> >> >               static u64 storage, remaining;
> >> >               static DEFINE_SPINLOCK(lock);
> >> >
> >> >               if (!__ratelimit(&_rs)) {
> >> > -                     ratelimit_set_flags(&_rs, RATELIMIT_MSG_ON_REL=
EASE);
> >> >
> >> >                       spin_lock(&lock);
> >> >                       storage_space =3D storage;
> >> >
> >> > base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> >> > --
> >> > 2.43.0
> >
> > Please hold off on applying this patch for now. I need to properly repr=
oduce
> > and verify the issue before resending it.
> >
>
> How so? ratelimit_set_flags() does clear the RATELIMIT_INITIALIZED flag, =
which
> should not happen, right?

You're right. But I have only analyzed this issue theoretically and
haven't tested it yet.
I'll follow up once I have implemented and tested a PoC.

Thanks for your feedback.
