Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796862390;
	b=0lu+cX0dE48hCsaGM1e7MIxO/djhJjbbhBiHVgSLSO/ODndCRwvTW6Iokl3i4/a1b7Cu
	 o5IcAkQrh1OJWMbiQDhfbIj3x9MOQ5rxrLVAWaRefDEqAcq7nNPng0D4XmpIUt6fH5fM7
	 vKnfHKh/3Nd018F41r5nRskTQCujVXDEW+6cda9Aw+GEyJ1B+UVWEjbymq5UxC6AtHs0c
	 EsrkmZVVVKtIB3lPvaOfg4JMlDBp2ajIIDC33hPBAHHq53zqIKHc0s73/sI7Gm2DhKxMz
	 H7w9DHGI9EV4Vwzm0eLeMBdtlm03+RH+4hoTU/URSrfEv0BydgmT5r/JSmErAoPpCew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UQcWXgUblH31v/GCI2mbghLs2OKnaMmiSnDvg8Vy9XA=;
	b=RKi4q3u3zTl7zBzOMMolXa+noe5ZXHpihH2zIm0rajdWJUaHf3AwSZ88Q81X+OlnGfUE
	 aXDKQSdRntUyu/lU1PGFyl9vh84Rui8PmOTAspkwuLsJXt+OIDCzFQtgjA71FW17exNYP
	 gFDD+4hq8aZVt76FkUWTlnyIluQu6f+zCpo02pS5OwvwcZMy5ftRMXhgPpvSagw/+LiW1
	 IQnO0qdWyDS/8yZcJ6vsXpDDmpqDx7En696OmgMqShnldNpqMo8dbrYRtl0gfSRjpge4r
	 ocveAa0p1S+ydX948YPOjpqRsSeHI59nz70dpSizm4GZmeZBpu0IIYqIlEVz/3icwkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RnLjTwB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD1E0606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD1E0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RnLjTwB
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc0b273d2dso11412775e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:26:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796862388; cv=none;
        d=google.com; s=arc-20260327;
        b=YqWGGVUxrrN05FdjAEMwnPVr1IH1OqcOaRb9P/R4c1srsqyVEIDjQfLQ5SffWuiRkH
         m4EYzNM6ruQcfJi4DiapSPmouckwZA3hzSxKXTIJbbPJieBOa6yVXyJdSHCUVXMJRcuT
         FPSICFcNly2rot3o84SLkRxf/jvT+E90/kPIiTdukk0IjXKYy3InyUESihJSpgFvpe+t
         StoRZScWFUFsuhIl2x9KM/5J/4XSnJhNkH2b+0oBtMCcR1xy3d781ryAWLl1x4gM9YRD
         0WZu4Xj7ssHs4E8Ps9oH44d7artGdj4fv5ZcrY1Sc6iAEcsNatB+qR7qZ4+qaXFz5Q1g
         a2bA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UQcWXgUblH31v/GCI2mbghLs2OKnaMmiSnDvg8Vy9XA=;
        fh=A2I1v0r/2fkKB0nNRCWIV5U9O/AxHMJG+tnHUSdILR4=;
        b=JOPlG04e2Va68WGoSI9sJhLpz5W/BA5H0qDe+6KAMzxMMZRRBj1YDcgsf4xBhAgJGr
         ifG8GzYT3AxwT/jlSGPuirLnkm1BHceNmmA830Dm/QKFiNEPF97dpr2M6XEMwu/kaGWX
         bNH94dmBThqgySB1ghnu7b0grenDY518tPj2fC88lJulq2SdxBe3G4bD6QwdXTMAk4w7
         /hC9e4oP4TQgTR0Zuhhw/qZIXrc/e1k6lLXYlEr+JQoqN68T2ANJTwXBSKHF580f0Brb
         BMOhqpgOQ9xpAbkPIivRV+IYOouHqvlRMAzdCNzDGS31GF7uwBUARDbSW4Yw5sa7re36
         YmFg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796862388; x=1797467188; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UQcWXgUblH31v/GCI2mbghLs2OKnaMmiSnDvg8Vy9XA=;
        b=0RnLjTwB7hK3NGOFJk8q+9ilF+q+vnssICTlTUWp5UPvBPhDlwW6y90mZWjMLux/qb
         TepGpKrkHTNae02PxeXncsl/sI/As7/DYaK3BTYetJUfm0gn8w8rkN4NtEZvDu8VqSBY
         w3NGrw2ZtiWn3s95ON4rOpAme3YxA3iMREJ5yWUJ52wwjFIoH0Zvpc33biqFc1oeCmIc
         kBIQUJZPqMFedIAAQknBZG4DaT6ehdgSVNFuPMjiI+UOUK8OWAB02aVHDu23gz931kI0
         pDWE1SSCsw+aULBUYVTUF9ynBs7yXpoCj3ow+8yPNTZ7tJ0mRxXxDrCYLwfa+1AZpIfe
         nyWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862388; x=1797467188;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UQcWXgUblH31v/GCI2mbghLs2OKnaMmiSnDvg8Vy9XA=;
        b=etkDYrOEcp9TmXCMx4fKizo1kmo8boMBJ2CAThK9MBQUztca+/bDaAndwsW4PgHEyK
         JXaA0oLHlR2VP8F8RpP+Tkh7FL5XSMEHvlt7cQLiHSJXBD+eSnWbcmX8reAXxOEjAeUU
         /cS9l/hHLJTAoqiNQCEWH5mLBQYnmvLJjmzOKeIMCLsbvbJyKfsurYN0SLHGn/wHTmfU
         QMj7MjfZyy4iaXCQDZqlHSNZ3iUI+G0wCSGvpDnaJgPQaW8vXnEgcjkQgWEXDwcN1hAU
         cf36Ocni8ROuG+rZiLBeumFQVqn6lzdsCofz10nNkNjNxOyEZbsQhHm3sw5IoBQo5Sh1
         z8Sg==
X-Forwarded-Encrypted: i=1; AL+hErESugSDA0ti4UwaXBXc+2p780vSK932TmhpYpuKQ+CBxy6Vw+feqzAIoFpebDm2hyleOeZ2fJbA/fYa78o=@vger.kernel.org
X-Gm-Message-State: APuU4Z8pJn/hu9d+U+7fUez9mNkwpRi3HGEDyoip3QBF6rHqd4yJhQt+
	I8mf85wkYqjkuKVqBfjpTAv33J9CIBYw2YldDuqKTIFLZgSHkVxYv3Mjdas55HzGEbdGly1dq0V
	yE4+3S8cxUAOJ/WpZfHvEyS7HrC/EyYU=
X-Gm-Gg: AZFdTZf5Do75+vVSPV0cXzUnWW3F1DGAugoLyd3UoF0dSDh0yK9G4J/2ceGhdcReKvK
	xICWV+7bGRk1BWMI0+cijMti0fWhi+O9+2IljsfXRu82S3sZ0jrlb2Y2N7IvCANf9u8tRO/8FyE
	t2T5xpjD6pu7sQqSP/iuWU9wKcwvEGuUbieGXeODRriayH9iLnIXTVjivBNs/t8XYTW22Gplj+C
	ybeGTjZjyssr/Ms/g0ZeIL0W6RBxq7sNbD0nMNCed0geDwotfMxpadg46xQc8SkIGSEU754DEiR
	21RnnUFAaufFpFJS2VXIYHOHrgfE39+OxzQfRhcVNCQnr0tNp6ZNK7eGWvop+NGTJcBjkElBssb
	vi4OW9CpnSGwbRQVJDcZej7hhd1E1IQ0cv7gyI3EykwUsL9CLAnBzvBiHT6bwUqXpGMAHH/7b2z
	LkXQ6bp9raWvVLbQY0/44nT9OF+Y8fH7yy7TYPHf8=
X-Received: by 2002:a05:600d:8:b0:4b0:a307:46f8 with SMTP id
 5b1f17b1804b1-4bc0ed408dfmr60160455e9.10.1796862387971; Wed, 09 Dec 2026
 16:26:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
 <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
 <87jyli3tda.fsf@oracle.com>
In-Reply-To: <87jyli3tda.fsf@oracle.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Wed, 9 Dec 2026 16:26:16 -0800
X-Gm-Features: Aa3M54rAI8W6lsM1EYjBApgjRD6LHXAZ_t_hChrDmLj25oc9EDM1chcosSu6ZoQ
Message-ID: <CAEf4BzbLi_0g=xPp9BkpzUkCxKiv4uFnz+T=YdV3K8R_v=ZQBQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux & module BTF
To: Stephen Brennan <stephen.s.brennan@oracle.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org, 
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

On Wed, Dec 9, 2026 at 3:51=E2=80=AFPM Stephen Brennan
<stephen.s.brennan@oracle.com> wrote:
>
> Andrii Nakryiko <andrii.nakryiko@gmail.com> writes:
> > On Mon, Dec 7, 2026 at 8:17=E2=80=AFPM Alexei Starovoitov
> > <alexei.starovoitov@gmail.com> wrote:
> >>
> >> On Mon, Dec 07, 2026 at 05:03 PM Stephen Brennan <stephen.s.brennan@or=
acle.com> wrote:
> >> > Since this extra BTF data is not expected to be frequently used, we =
need
> >> > a way to have it enabled without costing much system memory. We use =
the
> >> > same tristate approach as was introduced for BTF inline call site in=
fo:
> >> > a new "vmlinux.global" sysfs file is created. The data itself can be
> >> > built-in, or built as a module which is loaded on demand.
> >>
> >> Let's put the VARs into .BTF.inline instead.
> >
> > two different data sets for two different use cases, is it really a
> > good idea to lump them together? I'm trying to understand what's the
> > really disadvantage to separate vmlinux.global set of BTFs, and I
> > don't see much. why not?
>
> I can't really speak to this. I'll let Alexei explain his reasoning.
> I'm willing to go either way maintainers prefer. At this point I have
> both approaches implemented and ready to share :)
>
> >> vmlinux.inline is loaded on demand already.
> >> Then no need for the 2nd tristate, ko, ELF section and sysfs file.
> >> The kernel code doesn't change, and the next kind of debug info can go
> >> there too.
> >>
> >> Also drop DATASECs. kallsyms has the addresses.
> >> Without the offsets there is nothing to dedup, nothing overlaps, and
> >> kallsyms can stay where it is.
> >>
> >
> > for static globals name is not unique, so having offset/address would
> > allow to disambiguate them, no?
>
> Yes, though this isn't as helpful as you'd think. It does avoid type
> mismatches. However, unless there is a way for a user to specify *which*
> static global by that name they want, the user can't reliably look up
> that variable anyway. Most of the time we lookup variables by name, not
> memory address.

user can at least enumerate all of them and have their type and
address. you can imagine situations where what you got is address and
you'd like to figure out which global variable it overlaps with (if
any).

also, why can't we encode CU path in DATASEC name or something along
those lines? or, you can have decl_tag attached to each VAR with
file:line info, or something.

all this is super custom convention, which is why having it in
separate vmlinux.globals would make it a bit more palatable, IMO

>
> Drgn can disambiguate variables using the filename of the CU that
> defines them[1]. This works for DWARF, but BTF doesn't have the
> necessary info.  It would be interesting to add such information to the
> BTF, if feasible. But I don't think it's necessary for this to be very
> useful as-is. Oracle currently uses drgn with CTF, which doesn't have
> the capability to disambiguate duplicate static globals either. It
> hasn't posed a problem to us.
>
> [1]: https://drgn.readthedocs.io/en/latest/api_reference.html#drgn.Progra=
m.variable
>
> Thanks,
> Stephen
>
> >> The cost: a debugger that needs only the VARs loads 11.6 MiB more.
> >> The name .inline doesn't fit then. It's new in 7.4, so it can still be
> >> renamed. The diff doesn't do that.
> >>
> >> It replaces the whole series:
> >>
> >
> > [...]
