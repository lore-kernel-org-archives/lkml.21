Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797278211;
	b=riHSQCycpjN25BTpXMSrctMhUuai1MMY+yz9Za4LqwUU7LJv84M9lAKX6oz5EY52hrCj
	 yv+Nlohn22k+bM0kJnAYVD322R01Xeg09DMmZKDEFQRwScStupIfxunuUkM2VsFfYBqtr
	 BoPpT3HOQ8LymbbvamZL8QdslSDNKh2nDCzZb8u8aNY/lm93S/fEwmFTk2YyKi6Y/PE5A
	 isb+RFjmbRNyvtq6wG12fuaGhx4HRvXMsfQTZ1g6njqRNNEzHuMGMv4sY79lCCSN1ZgXe
	 zNWzw/LV90zEfEJRS7ST74mRn+BdnFokGVT/vQFjMfdnLjpe6Oae+C0axA8l6a20o+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qipcRdvYTxYXtZqvfE9kGlKoBbnCoy35AwTsm7yfTBY=;
	b=sxK/BubdMRm+NTACa7f2GJvhIec6TPv8UxCqH1CYLUiN2fwIU8qcQ6YzSX8M4bkCnZvo
	 g+0HrQLSADRGQLYQ/JhAx/195Qe5lZVqInxUiku3vPQG7UPpZtIM3g4DK5+Rb0VhkwSRb
	 b/b4ulUasrIr9OOV7U53DHGgrkSsXTWDPsRjIJEdyyNYOQEMfIm0pVzu3+EaWknaE6txY
	 0soF2TQnt7Yp+uFzKA6SNRQ38k/wVDVf5xwpSw7OzJVF88LkRgLm2jcZT76/xaTOf/OkF
	 6N8mDDZd7IdFSkE4Fo7qLhCs+mRT7tCs1JphFNyYZDFUfLjUdW3unpwmPUBi6k7nC/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aoLqMGoS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53DF2606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:56:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53DF2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aoLqMGoS
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-491846221ffso2665003f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:56:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797278210; cv=none;
        d=google.com; s=arc-20260327;
        b=nGVMTWY8uqrUZKmTy0Qs5/U/eyhnwr7LEQFG1HfzsRzqTmo54p8pPVQ1xk68meWrTA
         I9Tv2r9c8354iBrROT3MoC/C8Xzkanhr3XVq/nTIeVAOOEAzdxH1COBw78Zedyx8+JL5
         2Bn9/4A0qgxV5/830M7KI7X4EgmhLo4MEXDSBttR9ZvO70jZLJKj8LrI4NReAf8RdBDs
         2l6ngysELQlZCAprFufzdxrDfPuwpFdFfUhaQbwXTr2hn4NuIYcP9+VaeE1l1aIrRf6u
         5AcBR/dVRxOnRS2usN3GJ3iZud2V8QcKlutslutiLU3AKCUVpFJBAS3swA5plEa2SKDN
         GfHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qipcRdvYTxYXtZqvfE9kGlKoBbnCoy35AwTsm7yfTBY=;
        fh=xuoMqMt9shTaB5bo8R7Dtag8chBb4h89eHr8gvLV8Z8=;
        b=TlDG6cxbS1FxspNqhIo9uoKvNPJr17I+S3Q5t7aJRX+Fhv0r0JvvDYHOPQyPswWVBi
         jGT2BYScoQrAyEyY2QhlEdObrPV1WhfM0IQ93UJ0NeDgK+xg4LWZPvWVtR4i7ahUZnSs
         t3PDW8/IADhV9zlvsr/Kds4o4TIMqPRtYESQxR/zRjgpvNVPySQO+TsyEN0DRDoGtjvB
         KRtS8fqGlakZ2Mf1i4NCZvK9S6fGYeN/+fMCou+NpCwhM5M/x2kMuFhGKv/Bhio27pVK
         JAiohw5OX1u0afMEj0J4J0sQt/TRQTtYqx8Pe0iGP2KU8gE3+KzNg5VWqPt5GSbvbGW5
         PK7Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797278210; x=1797883010; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qipcRdvYTxYXtZqvfE9kGlKoBbnCoy35AwTsm7yfTBY=;
        b=aoLqMGoSuLyHHjSMHISXwaRj3fE0DqOh4DiX52OD5QUFHZIWU9qPRm+uBD0xl5zSL9
         M2ViTpnUW4+BlBzrJCCCp05wg5iS0mNTgMoaFyVQKSbXhdTSUSsEilFn4yAKYxsUJbPb
         NoCHVU0xrxd0Y7FZ8SZu43pDnKC7tCjU5sWADjC/tkZ+dA+O2j+43p9rrmQ5+vpfu4Je
         qNfyR9PIehdrSLALMf19b55zIzyazJN5nBqtVqEfJMnH2saVY2aub784HtncMBv4r6ej
         n6WCeILkMZOBBUnWKXduY5zSuG6zkz2bi86ecvYw77e2j/mva5w7DCmIPpthjZReDEF2
         wUSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797278210; x=1797883010;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qipcRdvYTxYXtZqvfE9kGlKoBbnCoy35AwTsm7yfTBY=;
        b=kiR51qhxZ3f6Ca27ckP+GLwE38MoEeHHD4c064urBe8jmkHIWXLcIm0ekvzvBtoNtS
         ht3Mj+v2Lgx7iU0yCOptQgZLuMUA/cN0kF/EGbhPMZe2eIx79tM6vpl91iPStW1/QP0Q
         5Fw3OBWS4/1HAWQidzT6TlSzSrBLj+H2mDYk4BtlM5lZ1unI0kP0Pg2qg1/JWMRG8d8H
         KPpTbb9vq7BbXCrhKYPnuHKzJ0fCq47Js5ok7QBd4IGIvLG+FjsMc/AIBsuUeSODZnUA
         KGHbXUmpW/GRY04J9nbhhEY+9CbDClC28ehxfsd9gmiqQTqZZnJ4DbDKaT3JRdej/+xN
         jKIw==
X-Forwarded-Encrypted: i=1; AL+hErGhKYjC6cy5A2pilJjpKt3UXgkG2ev76Apj8SLMARRQd0srlFuUB5UGr1qXFmjXLzMn7nxcUiV0jyTH260=@vger.kernel.org
X-Gm-Message-State: APuU4Z9aEsAylqyvOBzBFaJcrAT0T15W8B0VIF7BDY2nUuXMI/WVWcZs
	vJEGBLOXSM+0xMHOORnQyLN+lFdUMj1hK56fPs55fQCG+37UVgdOMNgMv30fbvBiRdupQ4ceFM2
	q3ceA+Wt+R4A1cLiKJb1PBccq7vwJHUTpY35+X313
X-Gm-Gg: AZFdTZcBLD+S28TyvA8qXwjHfPThEGAB7I5rZCr231mx/BXx0I0U3Ud6Vo89Wx1nN6J
	tQYUyKRvdcnJT4uzeKjxYpeRK3E2C810bkwcYEFwE/1LxwPi8VLraDAl0wSNIf78THzpbm+Yeaf
	64tor7vOmKdjNxfJEnw57vzscogE/gtpk3nyi77VahQokkhCgOVsY0nVyF0NCwR8oLUt5fCME9s
	IoBwj8oPK5gu37vviYIG+SiWuzVThUi/yOdXPNVGZnrNEo/rkGX4aqr8pY8IbFmI5PUs7V82WIf
	SA8+AppfkvgQq6YRRDefu/ATIWIJ8rGJ/E6KaiqZz+j8C9DRrDgQaAgAPjA9MqAGc3WMvclnJSY
	Z697kScZjNVGIRoURzrTeybD4YpBs49xoHvN3QueLQq35fxrUbYlik9MGNJl7PV4cVPaxpYwehg
	PbBKLKwb9axQu0VIzLOIoYy0EgOFQeHMRYytcnDVXiLjc+uNdS0w83iGkjrczGwVjofK7a1Dxxw
	ZyfYBW5oByL0JGO86pKVjMEM8w4QIK8mvFOrpTmOsW8IVl7JtNxe6zFMFjXlqg=
X-Received: by 2002:a05:600c:3f0f:b0:4bd:8835:d13e with SMTP id
 5b1f17b1804b1-4bd8835d255mr39712795e9.15.1797278209171; Mon, 14 Dec 2026
 11:56:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214193703.143922-1-kas@kernel.org> <20261214193703.143922-2-kas@kernel.org>
In-Reply-To: <20261214193703.143922-2-kas@kernel.org>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Mon, 14 Dec 2026 11:56:37 -0800
X-Gm-Features: Aa3M54rTNb4n9FqpypZ0QfHD8ygeCgC5FQ_eF5xp30XAzH0ev3XGyF3F8hIN06s
Message-ID: <CAKwvOdnjOJwdMn1x392u_-k+khRumQP4k9r-TUzOTqpBbkFFxA@mail.gmail.com>
Subject: Re: [PATCH 1/2] objtool/klp: Demangle Clang .cold subfunction names
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
Cc: Josh Poimboeuf <jpoimboe@kernel.org>, Song Liu <song@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Joe Lawrence <joe.lawrence@redhat.com>, 
	Nathan Chancellor <nathan@kernel.org>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, live-patching@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	Yabin Cui <yabinc@google.com>, Rong Xu <xur@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 11:37=E2=80=AFAM Kiryl Shutsemau (Meta) <kas@kernel=
.org> wrote:
>
> Clang does not mark cold subfunctions STT_FUNC.  elf_add_symbol() marks

Oh, hey, we have a patch out for fixing that.
https://github.com/llvm/llvm-project/pull/237893
Please help review that; then we update this patch to have a version
check for fixed versions of clang and link to that PR from a git
trailer.


> them, but only after demangle_name(), which skips anything that is not a
> function or object.  When ThinLTO promotes a split function, its cold
> subfunction foo.llvm.<hash>.cold therefore keeps the hash in its
> demangled name.
>
> That hash changes with any change to the translation unit.  The parent's
> checksum covers the demangled name of its cold subfunction, so every
> promoted function in the unit that has one is reported as changed.  The
> cold subfunction fails to correlate and shows up as a new function.  The
> livepatch carries functions the patch never touched, and if any of them
> is notrace, klp diff rejects the patch.
>
> On a ThinLTO kernel, a one-hunk change to __filemap_get_folio_mpol()
> pulled in folio_wait_bit_common() and do_read_cache_folio() this way.
> folio_wait_bit_common() is inline, hence notrace, so the patch could not
> be applied.
>
> Mark cold subfunctions as functions before demangling them.
>
> Fixes: 020b71dcafee ("objtool/klp: Remove .llvm suffix in demangle_name()=
")
> Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
> ---
>  tools/objtool/elf.c | 30 +++++++++++++++++-------------
>  1 file changed, 17 insertions(+), 13 deletions(-)
>
> diff --git a/tools/objtool/elf.c b/tools/objtool/elf.c
> index a791f4ea6ec1..9bbdcd87d6d1 100644
> --- a/tools/objtool/elf.c
> +++ b/tools/objtool/elf.c
> @@ -538,6 +538,23 @@ static int elf_add_symbol(struct elf *elf, struct sy=
mbol *sym)
>                 entry =3D &sym->sec->symbol_list;
>         list_add(&sym->list, entry);
>
> +       if (strstarts(sym->name, ".klp.sym"))
> +               sym->klp =3D 1;
> +
> +       if (!sym->klp && !is_sec_sym(sym) && strstr(sym->name, ".cold")) =
{
> +               sym->cold =3D 1;
> +
> +               /*
> +                * Clang doesn't mark cold subfunctions as STT_FUNC, whic=
h
> +                * breaks several objtool assumptions.  Fake it.
> +                *
> +                * Do this before demangling: demangle_name() only handle=
s
> +                * functions and objects, so an STT_NOTYPE foo.llvm.<hash=
>.cold
> +                * would keep its TU-specific hash in the demangled name.
> +                */
> +               sym->type =3D STT_FUNC;
> +       }
> +
>         sym->demangled_name =3D demangle_name(sym);
>         if (!sym->demangled_name)
>                 return -1;
> @@ -553,19 +570,6 @@ static int elf_add_symbol(struct elf *elf, struct sy=
mbol *sym)
>              strstarts(sym->name, "__pi___cfi_")))
>                 sym->prefix =3D 1;
>
> -       if (strstarts(sym->name, ".klp.sym"))
> -               sym->klp =3D 1;
> -
> -       if (!sym->klp && !is_sec_sym(sym) && strstr(sym->name, ".cold")) =
{
> -               sym->cold =3D 1;
> -
> -               /*
> -                * Clang doesn't mark cold subfunctions as STT_FUNC, whic=
h
> -                * breaks several objtool assumptions.  Fake it.
> -                */
> -               sym->type =3D STT_FUNC;
> -       }
> -
>         sym->pfunc =3D sym->cfunc =3D sym;
>
>         return 0;
> --
> 2.54.0
>


--=20
Thanks,
~Nick Desaulniers
