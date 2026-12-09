Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.221.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796858081;
	b=dKyKhmpuciRXwEWUEua+B2mrgPD0+GfHPAubzGdwlHYP5Z2+wQ5RNbXJYn/hhB1TrGLq
	 mpgIEQzKkCQLHpIdil79oc8RtDGruIsm81xMMeUinFKhlYagxUTfDW06GyFgVdm9BYy2G
	 GcIQ++P4qOzCx3WQnOgPfxM0YC1k2fq6Q02emWjiOJUH/KXKZGVUFS80NWWsj0t+8vzv5
	 of2OTzjehWruTnDzGAydU9krEZHfbJvL7xJ4LjVRUaicB3msMtmr5S2/RhZ0ZD8YrjXL9
	 O4413siuqljBDnHo/Tio0FBuL/zoJSLXdlkJL+W7f9rJAmwnDXXM1T6LKuZegnYDBWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=y+tGoWt2y00c9BQYB0ig+YFN0vngqpYvv5yyJxr1tvs=;
	b=ohfGJaw+brIKqhqhZ/+DbQnxOBvQ0le981Oo8LjCvjAYwdo8bn7CFz4WOGq7AmVDtoe2
	 d8d0WgOtdbEbnmeXsYdeFsrlZlx4zai07l6HN1obAJktsNvy6LHfkZLpjQ3edlQFsMZs4
	 HnGHvs405lbA7tsvzJEO90rdIuHRndiPA0uXh2dpuYOnAskqNW2kDR4pNBl1P2Bg8Sf3x
	 EH1wsrLmVO6qTlGGiMZJcTuXmKtxxrgazDYO3B1113j8QD0fUt/ly8RF1ZGKaSu6Iem2d
	 mqMKyIxY6AslxBigfIv3mim8HQBNMMYdLxCfgwauIJ0uljUlN+dyO4rAn3UyS2E69oA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IsQnFh4f;
	arc=fail smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6BB7606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 23:14:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6BB7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IsQnFh4f
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so27283f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 15:14:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796858079; cv=none;
        d=google.com; s=arc-20260327;
        b=obaw7UAvSkW8oleGSKNBj6rBuoC2l+iXj3mUEGvUT8c2BEv89C6N4ThM+yThrhi0Rl
         GNdOTd0TOtboN+jNYUv3KWip4VP9Y4yk2V9eFYHqkBkXZG6ygsirSfi74iEaZOx+z1x7
         EQO87gzoaAWHU6AqcLS2buV98q4JbgXSWpiS3HRZlXAtHze0hbG1kUKTI6ae2Wf9SJKR
         seYvc/imGkWkfYQZTEyB/+g/Nwd7Zn5Wn6X4xPrgnccxAtEAIZvHUFXD54I5FSCgXwYB
         i4nY4PRafa1SyEsFYKRjZcqSXONfu0Fa5AJz1Nw1e+eaB0xi/PqlKKAr4DYBmGq72Mmo
         el4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=y+tGoWt2y00c9BQYB0ig+YFN0vngqpYvv5yyJxr1tvs=;
        fh=Ncgic9rPv3TUNfR21bqEUhanCEtHxV8ARrv74xcxz8s=;
        b=GMxI68LZQIeQfZPBkUZAwQ/bSf4w9VwAUap6qNnlfP+n+yNo7LPRf4KLR3WrC03gQG
         HcRKlZ9WQG+VEJk8iXetNDN01DH016XggrAS9nnsRcxDIMmMwloGvNliTSVqcL0fcKDO
         bkpDYAANuVoY5Uj9jX8uVRff/sin4v4KHJPVa3CVi5oeMS9kfQ6qTtPFOyJK/xGXYg+p
         DqvrrUB0MdWZrj3dPUY2XN0r+Wg9GaN/BBVcV8fDkiOgcyATqQIhrWHCtzXcNkLjPWT8
         4j4R54RQQpD/5UrLVdxRW8eiVUA2EhzxmaviRzahtDqd/TrykOAngXEEUJFP+TlyFwHi
         q3qw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796858079; x=1797462879; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y+tGoWt2y00c9BQYB0ig+YFN0vngqpYvv5yyJxr1tvs=;
        b=IsQnFh4fgYmw4GEqzbBlDtgPuDQnP4gSCh/7PUYeLapjTX1XSESN/dBXBD3cqe7KK3
         EHjCw0B94IDr0aOCPc2aesNGouoeTgdt9WIs1e2JeS+BHOqpnWnmoogG6EcW3pr3gDxw
         AO01I2HJ10o2oBTHgbaQNADRUZBehFNuADLYLX8tEkjlPDE2UBx00l65pX4HzWYkIVj+
         49rPmHHWnC+Jg4ookbu4selYOjzgUMcMPuirUaKHLJ/RRaXyyyEIM/303u7rNh8Q9Czz
         jS2NQKkUHobY1kvPe+HF9O4ldRxKkyhJzbfoIiTNfXCpNOwlrJJF9IgsyV+C2CPQiL/l
         tGDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858079; x=1797462879;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y+tGoWt2y00c9BQYB0ig+YFN0vngqpYvv5yyJxr1tvs=;
        b=Hoe6h+bv4l+YA1GiFZNq/HE931j5YlcBk0q3jjT2mFcFFjCmlQt8AhSGdwy92IvPnY
         ygvyJmc/LnGF6sxq746sLvNBSCR8ArqoKXRM63ER7yG68rrQ21QCwhWXyS0RRDL1pgdL
         LLC7HRdeWpBqTZpETo12suVL4647Z2XnAYML0/fzdLh98kN9oc41CRcvnK0+lL13lTzT
         /IAklWLuArZqnB7acvfk/wAc/tfMF56ic+vx1AlLIAeVvqvZARqu+ZYGf25xFKoHP2uQ
         wMJXAmjeqM4FV6BnNg9PNCbbnOkK/Boa5WeBKZIJDvWIcrv3YWN/1wrBRwK/t9MAGHMK
         4ywQ==
X-Forwarded-Encrypted: i=1; AL+hErFkCXwV/n6rM+Tfo+6oN5Gyx21+sYgRSN19Hm6Jt3bQQmuGMUt3SgoH5vMozYSeWAgwf90S9IOMzmUrRVM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEj7X93n0du8q/IJ4Lm6dBEPpMvrWrgUCPlJjx9kGVdPsBkhbCM
	DUIfv5TeHS6VqggcMO3vQcihcljyPpAwtCQbw+pSv/HYos+byNB7Clc3Vrhr+N56GlojNgYiT54
	iIXa7arpCOo2S2oywatXWQe9b8jQLSdI=
X-Gm-Gg: AZFdTZdi0R+/0dNsvjwcXHkQ4oHy5/grK0fwRTNiwM538wo9a8le3goe4x+fHR996p0
	r+u0/d2iOtEwtSJt/pDFWly/sp6EGzD0fZJng+bcaQUx0VYb05ZMAZAuMNjq/kHTHAuZevqGkwp
	1nW7urIXaFXMo6gdJTM/zPrGyOb3+O7B2PRSLRiAfijqtzCtUCfHmU8R2tCE4it1J+f1dsxcd2O
	E2mpglL5hod7sa4TaH9gKVJZIaIBGC0y94sZ10omc9xBg9WRtR9ebhgywyalcZGSqTXQuBMiBNu
	hlcKgENdSPL8/R4wRb+GorRGXJVYnIxnAb5pKnuYMEKndDZ4hUHykON/Gn9EeP4pfgZqpzqUX3Q
	QRbuWJqeS0qTviCD8Srw+GkZcDJMiyZ6ukix3VTDsrzY71+PsgRcznlCo+hQc0Hez9kO5dg7vPX
	tHQxY7kYiGUDYszZzcYLy+Z+gQHHVQmIlDLmlxK1o=
X-Received: by 2002:a05:6000:3106:b0:4a6:a5f0:be41 with SMTP id
 ffacd0b85a97d-4e04a82cc13mr6640890f8f.54.1796858078930; Wed, 09 Dec 2026
 15:14:38 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com>
In-Reply-To: <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Wed, 9 Dec 2026 15:14:27 -0800
X-Gm-Features: Aa3M54pYp2FMtLyGNC2mWNdFX6kh5z4cPmZmedsrUlsJKQxy6A8NHh7vt2ds3y8
Message-ID: <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux & module BTF
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Stephen Brennan <stephen.s.brennan@oracle.com>, bpf@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-debuggers@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-modules@vger.kernel.org, Aaron Tomlin <atomlin@atomlin.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Andrii Nakryiko <andrii@kernel.org>, 
	Arnd Bergmann <arnd@arndb.de>, Daniel Borkmann <daniel@iogearbox.net>, Daniel Gomez <da.gomez@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Luis Chamberlain <mcgrof@kernel.org>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Nathan Chancellor <nathan@kernel.org>, 
	Nicolas Schier <nsc@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Randy Dunlap <rdunlap@infradead.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 8:17=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Mon, Dec 07, 2026 at 05:03 PM Stephen Brennan <stephen.s.brennan@oracl=
e.com> wrote:
> > Since this extra BTF data is not expected to be frequently used, we nee=
d
> > a way to have it enabled without costing much system memory. We use the
> > same tristate approach as was introduced for BTF inline call site info:
> > a new "vmlinux.global" sysfs file is created. The data itself can be
> > built-in, or built as a module which is loaded on demand.
>
> Let's put the VARs into .BTF.inline instead.

two different data sets for two different use cases, is it really a
good idea to lump them together? I'm trying to understand what's the
really disadvantage to separate vmlinux.global set of BTFs, and I
don't see much. why not?

> vmlinux.inline is loaded on demand already.
> Then no need for the 2nd tristate, ko, ELF section and sysfs file.
> The kernel code doesn't change, and the next kind of debug info can go
> there too.
>
> Also drop DATASECs. kallsyms has the addresses.
> Without the offsets there is nothing to dedup, nothing overlaps, and
> kallsyms can stay where it is.
>

for static globals name is not unique, so having offset/address would
allow to disambiguate them, no?

> The cost: a debugger that needs only the VARs loads 11.6 MiB more.
> The name .inline doesn't fit then. It's new in 7.4, so it can still be
> renamed. The diff doesn't do that.
>
> It replaces the whole series:
>

[...]
