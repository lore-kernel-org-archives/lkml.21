Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797891765;
	b=k8VH2p7hpC5qhR7r2eWKIywufIshK0TMXPCnfILL2gVnS39AL7HSfOy1FFAyYYQgEQJ6
	 v0PBdDYn0Tz/mL1RmhaWs1lGYGSenuWrU3YOv8r+sP5VIZxrnFWh7+pgbDeree4ritBbr
	 OwEtw3n+obkB7RESqyDVIgYHi9KQQ2KXPFvQRWJCIsvLR5iR2bLvbyMc6Qv+QW9PJ0VSX
	 PU19h1BbIoslxKxJmFWLExEEopZPKuoaddGSjRdAz6tIcRsvmG5NnSqlHdRTIIwtlfSw7
	 43g6f7ykNjRE3fw/3053L19ISqGzU1EeD49A64UoLDXEyBApr0MzMWOrqMAs+uHXTbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8K8K1LejofUF7p38johmA361w8ALg7Y/b+wHWIENieI=;
	b=0blRpaCEkLwSnY7NJsmlZALLNwse5pSxPq4NyUhzmG1scX83pCFOj2lPbwdom83vft3c
	 vbbjzCRF7DAfUUXn4UHfM7nsgNppRUAKKG1v0YYcw8rT0cEpcfXKJcbyfPTN+mus/7+Ni
	 +r2PunA/HPmE50VHeAr6mbN7Bi5X+Pmo+vJB+LEQ19ogoXqSbUNWehnCVpdHvYVWJVonp
	 A7goHWS8FtXAMBAowWwvnK5wKe9c2/NbEeMC6VK1TOPkp+NlRCjQ1h1fC3BD47hVzPFjh
	 vtw2eQKiKKx9/lGQkuztRSyXudKZX+MrfPZnIS1+CO6X4fXASSDPWR195o5WkUCe5wg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ReD8cK82;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E12606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:22:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64E12606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ReD8cK82
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6d155ead749so3804a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:22:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797891764; cv=none;
        d=google.com; s=arc-20260327;
        b=RMOZwzjoQEQV5qmVdDcaqD0jOmsnraKhwWfq4sYZptbdl0VHEseASyNu36TCFnzf9I
         lWeysVdVzw3OGttorGXuPWvFSuoi304Ixx9laPhHth0cpwlcqBPvugjHv9827hdoYxUs
         hcKhN1XBN1j661KNorbFVjpCGY1xgRTNBtpx5HS+aBxThPNTn2Cdo/qCxHhLAGb2ZEnS
         /sjVrpqDtIXT2FIdTyNrWmJGZGeiPpfnYdCwRUTEGb6+UpRR1zswz9KR7A0j0R4912YT
         xJbUn3YkovloDLVXiEaK5s/JNdkjiW6s+KaL7Va9OXWD9JG3W7kqQhWCjtrCjm8qfQcQ
         89kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8K8K1LejofUF7p38johmA361w8ALg7Y/b+wHWIENieI=;
        fh=ju/lBhae2eipFC6K3H6HKNRJAUYTwNVAzPknvJf7ykE=;
        b=K8kbDexP3XlPnrllrTxkY3uwRDhC6UZoM/jrgJdNr6i9dne91XpFzZvY+FWtbk/SD8
         X0X4BL6b+0KtRI3umZY13VdHzzrXJ6JNH+7TzUTg7cl8OuNXiesb2/2IzeunWtTbXoOe
         utSpkDkCiBGYTfzEdz8cE650SGSquee9TZVgjxffKpk6PxNAJwtLPQgio7C3U6kXgC3/
         hZ9GHt/H/RSsgWOMRBvNivNxcqKZl6lkVYqEz96F+zgUEEgWrPw2m1BIYIN9lubNi8vS
         WCG6Ux3uL/SmuwWqROImuE/5O7KiHy3emZULH9eVicKByWX1nNAFK9bm/mgyg+36VsHf
         Hy0Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797891764; x=1798496564; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8K8K1LejofUF7p38johmA361w8ALg7Y/b+wHWIENieI=;
        b=ReD8cK82ug3pqKevvokoOO/fztp3qYHWgKqK6rFJH0evl5tMjNVAWC9aG93xpdpw7g
         iwMI3WxnrH1+4yVfMsHAO6IZjA5uDsJtfem6F3y9KQVKxVWwTcCOOkBEIiGbkk+WjHep
         Nkyq+8e9K0YKRvJHXK3TWGnVpBVLjVvzrEu1+0FHVElvALD9yRoIo++ddd8gLY9x91r5
         OtfvHW2MIRnLvxUJJjSAFLyWYYuQwwC2I5vg7KGl0UqagezI0vlbbzu7xMplx6OuZoJS
         gk3F5LObOJpbHjM3LwiGjcv1DGG9j0fPSYsPIWehCTYhIH73gymTDnU2ZaZIsIGO+6j8
         930A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797891764; x=1798496564;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8K8K1LejofUF7p38johmA361w8ALg7Y/b+wHWIENieI=;
        b=ePXzgnlkmLCOMzr5nzzeV8E4UE7SFvYes+IL0TkNn22Ck0Y4DCBj60VsQT9yG9rtpt
         G1la5z0pK87QdaxBkLrzN6TyJVWZreTo/BArnUkaELASRywFMI3TPqjXaCx51riknpfQ
         3oZRci3urnqv1gpMOaOu+v5Wa+vamyrTc2K1XZtr/qY7qIrEXyIa4bhbq6D34S3uHhko
         2hrQhc/aTkZCEtamoCfWIfqEFFJt/G5ZvJcOCaMtf4TwJ3Os5YqkGibFDTNjVWANJIe4
         DRx5OXh+efD+pOh5FsyUzmzCu6Q+FoLaCpA8+Ghyx3ydKRQFx/DATmpLxAdd1x8IrbCd
         yWWQ==
X-Forwarded-Encrypted: i=1; AL+hErFMb+mPV5hgPefUjkSW7wlhXKPwoClvllVf3Vz0gXHq5SJhMONDWuwsWRm0YqSklQqiDGAeezR83CVpWJo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/CvCtVTbkrbhOtAZYdyZ2YAJi0BgHQWxWGuwVt1eCSQt+Go9F
	hI7nZv6Wo74gU70dmEHYS+ceBcqiVmc64rYoE9xdv5ndeoPHAueVpIFfHdqjWd72dSkJSgYbbmF
	BaO8HDIo/n9qerg/xvvUXiZ7pB0XifePau1d8MaXJ
X-Gm-Gg: AZFdTZe5Z/6sH7rwN5OoCYpSotN64e4FZdyOmBOkkdTZ58SFS0+mIHSwaK7XqAqNPby
	j2aVpctKiYqr+FkG/kKsKy2YsqIJQrW128O+O6OkFMCDYVeQ3gc1QTOtBCSKnH9lUTZjcCMYnsp
	1CSyGZwieCQrhaTNXOEPdmmYUPT2oJ/FIhn8WOT09KdOOFbNDCV3yU7MwFQArqpbTtaWqoecm2r
	diWY3vpqo+ubMxvy5jsc/vvPlMHt1HbyoxBWmuu9ZWEsOLQrVBPX3ql2UQuW0+IzEjZswWOHqcj
	P93dBVPeDFUsa7yyLOUyGYXInoDrXduKsx0chQZyvnquJOrKaafuxUdThIWsjWg3V1ExQsqQkch
	hMtjob1DtLWHkE/m9S3Dt7+iSFYeDQT6L2iVlAKo4PtMoYJS/BKzaJ1dlieO2roNTzkvJ3Y9f9c
	pnz1fRS+3DlPU9epgD5tVaKGUqII6H2D82gfoTZ5iHvOeJQdXM
X-Received: by 2002:aa7:dc0a:0:b0:6b7:91a7:a637 with SMTP id
 4fb4d7f45d1cf-6d290bd1d8cmr24435a12.6.1797891763475; Mon, 21 Dec 2026
 14:22:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218181038.2014416-1-yabinc@google.com> <179762564721.1098332.11013580792314042275.b4-review@b4>
In-Reply-To: <179762564721.1098332.11013580792314042275.b4-review@b4>
From: Rong Xu <xur@google.com>
Date: Mon, 21 Dec 2026 14:22:29 -0800
X-Gm-Features: Aa3M54r8hWkye_9NSvh9iYR7NjTeGdrieOsb5CgELNiPwAONhGmu_nH2m390ApI
Message-ID: <CAF1bQ=S9jdFEtmQyDvVPrNks7mzwn2BmLfzbr8kuE9pdvyZNfw@mail.gmail.com>
Subject: Re: [PATCH v2] kbuild: modinst: Strip .llvm_bb_addr_map on INSTALL_MOD_STRIP=1
To: Nathan Chancellor <nathan@kernel.org>
Cc: Yabin Cui <yabinc@google.com>, Nicolas Schier <nsc@kernel.org>, Han Shen <shenhan@google.com>, 
	Nick Desaulniers <ndesaulniers@google.com>, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Looks good to me.

Reviewed-by: Rong Xu <xur@google.com>

-Rong

On Fri, Dec 18, 2026 at 12:27=E2=80=AFPM Nathan Chancellor <nathan@kernel.o=
rg> wrote:
>
> > A special metadata section, .llvm_bb_addr_map, is emitted by the
> > toolchain when building a Propeller instrumented kernel (along with
> > corresponding relocation sections and, on arm64, mapping symbols in
> > .symtab). This section is needed by offline tools like llvm-propeller
> > to generate profiles from unstripped .ko files, but it is unused at
> > runtime. On a sample arm64 build across 405 modules, leaving it in
> > installed modules costs ~4.2 MB (~5.7%) of uncompressed space.
> >
> > Strip .llvm_bb_addr_map unconditionally from modules by default when
> > INSTALL_MOD_STRIP=3D1 to reclaim this space.
> >
> > Fixes: d5dc95836147 ("kbuild: Add Propeller configuration for kernel bu=
ild")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Yabin Cui <yabinc@google.com>
>
> Thanks, this looks a lot better to me.
>
> Reviewed-by: Nathan Chancellor <nathan@kernel.org>
>
> I plan to send my final 7.4 fixes pull request tomorrow but I don't want
> to take this without soaking in -next for at least one cycle, so this
> will have to wait until 7.5.
>
> --
> Cheers,
> Nathan
>
