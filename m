Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796295171;
	b=fO4QL5CH1X/Kj092e3D4BRQyD+lzCoO8pW8KlvBpLifMUZBtbG1SQItcBmusJ1tFx5Wk
	 TtM3aqEpWJN1ntA7k4YxXdVHVkIzmkGrNKVXBHwB4+g+F22pxzZyBssUqw3EcVvH5yin8
	 Lcz4uuyVXSduLnjczaZ8pbyGUw6LlZFZ6+mUHglJtm8gCzFUheJ2hPdPTcE+V4aST/AMJ
	 +2Hlw/R4zR/I2CGoUgbmEQl4+cwWDgi5V/DguEiEEKCa1qeLBDrHbw3ChLcXxcQCMh973
	 hge0q548iGpf+ONrtYDpVs68QF2r5eeHfK01bckVAwdNvavrIOsVsxW+JFv1oz6rGIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Np4V+bEohT1G3j/zmIWjBCMzMwn98H5YUpu6g1f9uSs=;
	b=Omy8GfrD7mGhOEdXv/X1Qlu4Pvfr2x0nztpMHkxexeL+F7/v+I8p97u0+ypYUGyC7yzX
	 Bs6bnkbT+m0QZJrrEf1UH9NoXTkK9UUM1+Z7rcwfCGw19HZSqlGpsBvoBlbowbLC0EUGF
	 6sHyuIYQqWzTD1xwS+obxAl7HVg41JbTYsK1bWZuAzsHp2jmUEKdbZYDfBb9Qjq82dE4a
	 FrIgj/24T2nYSf2zCI32XUqWCMu1FVKKgNqR+6LhTgGxUl9nlwDSVnxI1M7bn70c8IVMi
	 kRjYChEil3mPfb7xaI1tlm3YiJJcCu2l/9EmiVvKc/Qrhi5JOvoFDHwPnY7C+tcKM1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BDIemo0L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B613606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:52:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B613606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BDIemo0L
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3aff9070f0dso128981fa.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:52:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796295169; cv=none;
        d=google.com; s=arc-20260327;
        b=eB8jI7hd+4ilhVO0roM6BnyrFU2qVg1urA5qRHbkEGu9qHW2amxuZzvetnKslQ85dP
         T1Wg+/Gi7SMUZugZZDHUaYxGz+ZqsuTk+DXbqTTeofi1msNNLpZYlT9vcdbSiGkBUbLb
         UbxAi5W8I/1FKwSv13RuBvk4xJXrB/kYbsxdr01hDysxrdCBPJyoF4AuELoFZM7WN3bi
         91L1gRqkptjhKqSAKXPkhDKRbqkr4dLOoPdpvKRwJTBfZCKVx8+KbIlBuyDKO2sThvjb
         DUUhQ1/ousV9QViVF6iV186ng4GwxLRpWH89u2JVka1r6S64236BkCT/FIfe2O7c1nX/
         yPjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Np4V+bEohT1G3j/zmIWjBCMzMwn98H5YUpu6g1f9uSs=;
        fh=/CuaOGPjjQ8WpPpGx+B7U5lc7RPNQc6odwt8Dka6fcw=;
        b=p/jQEMKoc22raYi6FJLD0W9qTaXO+LVGgRGj5P027aMvYJmI7s3ApNp3UcZUVi6wb4
         Pfl9aJV1nwms3Awj64jt8kO8vWx8RoWcge1HcpZDcXi9cE0j+RPPSzKc7qZ7Xv9Fvn+1
         oLuZDZ0lC7hICnW/JPPvGqMcrJLKYJhizZFI5WGWvqRL5zu3wwrilbgG/jiIpP2NdMhp
         Zd/Fu5Ki9HNf103nPyBTtAEWahIgLSBEhKKoG7wDnQzTUqkUOdVx4TnG5d8umvCi7vcy
         IoJUGC7gICsAqPiFwggS0l+u/8pOKmxFr5XttiJ8A0UyNz0OOXoMr9IUv/rYm7MH4wUc
         Nb+A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796295169; x=1796899969; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Np4V+bEohT1G3j/zmIWjBCMzMwn98H5YUpu6g1f9uSs=;
        b=BDIemo0LObRj2dzwf6FHVrdF2ol4aGuYqPak95tD6Z28wQ4wwd2BvAOXiQOvjWK26z
         HGCGVS10BOmJLSdIVR8ruyM11iTpqccqGUHdE3vjMcGGOIed7mtdiwsVSMaYbPdx4Pzf
         HuHhSRHMWiG6HC1UB9uN9imKaknPpqc1K1tpG61HHNPLc8wFtLrIZKIU0mW7Fqrixh8j
         5cEeQwJwh4oI+CrxqvzDPJzSmOcbJ74jek8GmaEgNtNSaXN994oeM9C+hWJl01fT33p5
         yukDhxaBUsA8nBNZdcUvQPizGTx5K6WhD8leZsi4TiL9zZByR0jA2hVISZ9sFVg2IQ6E
         T5dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796295169; x=1796899969;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Np4V+bEohT1G3j/zmIWjBCMzMwn98H5YUpu6g1f9uSs=;
        b=o7dZfYPjoD2XxsjDdZSXp1Jh7vXW6nQgansSbeQr+VIOTfmSsFFvBUGp5P3iO+4kA/
         RnVI9HVCT+ClgJMoKLUeuMCT3+29f7WGEGXItIAIDOXA+ACjLTcFVZ9Ki+btHk5xQKWm
         PMGXIDumWR5aUy7zsWHv/GUhFw6hFJ1OCc7FFnjlYmYpxXlGUEyoZhwxT/QBi8CfVjLZ
         Ce2OqToDJrIYYInD0uTUro283K+AY518fOErmovoVX9VD/gisW+TzwrjW39/3P9NbD/a
         ihZZTGwcJZoOk6c13vN4T1xko/k2L42LHRIdr+1I5LdWgDLA1r2v69pK2hk2Fr0PHEOy
         Z/oQ==
X-Forwarded-Encrypted: i=1; AL+hErGY+G2dhvyVHsBLA7Mq1rjgeJkxLGs5L2Kl7TShd/6oiVojqtJs837yYj3LDfaRd3RB2yEPTGK8X+nDhTw=@vger.kernel.org
X-Gm-Message-State: APuU4Z81S5pMdh0qbanB5PcG5pkfZN/B9Gs4wNWK871T4ZEdEe7yheTW
	H3jqw+8JwhMh3Nb0aqrIl3BeLMPRXz2czcim1GVpDPvkZMqSS3URYoDIAZwEB2NNa03JmEQwmP4
	8CZWNRGl/D4qSMcWToHZtYPYUtbZpqlc=
X-Gm-Gg: AZFdTZeeAl/2cQF/as5cKJy59iRA1DfO8gf/zz9CADX8r5F2Ir905zmnXOi6SjexDQQ
	zAU1jg5Bssd7QfgZzx2OINE4S8+y/FCvPq585153pGc3G3rzWHmXVk+KDaOmA1PsxxB8u3QqTJX
	TWwhG0+I715VGn9VPNE9egcrxNV0S7y8e/34v2Om1L4xEenFHr+ItE1aICKD8e6pYgmtdfEETqe
	wyNMrf8NghauorbfSkR5kM++BViAlUqpfxLkUQBjUb701gI6cglWPpdzVrS6gnSCmeTwLFqJE5w
	N1Y9/CtxZodeJ9P+qR5spz94EDlYKCUrgROI+C7fW39Cc/tYzjwS82uOv2GoVxs/8SzL+UllDMB
	mj2JOcqMvA3+z+9+ilewABMuSNP+Rnc8LOiXM98jD39F9xnbQNstkMcoIqFrMBPt7M+PPncWkct
	GD6odCRMiiuNig823s1CpuuQ8iazKP5Lxl15Ry2KFgMs/B6n2wZUFN27IVP3Yvj3fa9b/Ivr6qu
	jX2O3gSGfIaA+nILa+H9ecvDZDb2KoHWPVfQXTUBukOfihVjeYhRdeUh88ikgQGmx+nVA3FNtHR
	eFLLrshbAGTjMhyQAA==
X-Received: by 2002:a05:6512:3b86:b0:5c0:da9:407b with SMTP id
 2adb3069b0e04-5c37b2b31dfmr515528e87.5.1796295169118; Thu, 03 Dec 2026
 02:52:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-rust-x86-rethunk-rebuilds-v2-1-ea701ba5400f@weissschuh.net>
In-Reply-To: <20261201-rust-x86-rethunk-rebuilds-v2-1-ea701ba5400f@weissschuh.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 11:52:37 +0100
X-Gm-Features: Aa3M54qxmUiUf_d24KT64s8eU-wNTy5bLKzrXIFineK4dM7jQAPROWcrPoMLKK4
Message-ID: <CANiq72=tNpecNcTgYGE5+nn9zM7z9JiZBsPUGQ3Do6k2FX-QEQ@mail.gmail.com>
Subject: Re: [PATCH v2] x86/rust: avoid duplication of RETPOLINE_RUSTFLAGS in
 recursive kbuild
To: =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 10:38=E2=80=AFPM Thomas Wei=C3=9Fschuh <linux@weisss=
chuh.net> wrote:
>
> Currently the initial modificiation of REPTOLINE_RUSTFLAGS is an append.
> There is no initial (re)set of the value.
>
> When kbuild is invoked recursively, for example through a top-level
> `make pacman-pkg` invocation, then the inner instance of kbuild will
> inherit the value from the outer one and append the same values again.
>
> Switching between recursive and non-recursive invocations of kbuild in
> the same build tree changes the Rust compilation command line and Rust
> code is rebuilt. While this is harmless, it is slow and unnecessary.
>
> Replace the initial append operation with a regular assignment. This
> avoids the duplicated values in a recursive kbuild invocation and
> therefore also the spurious rebuilds.
>
> RETPOLINE_CFLAGS is not affected as it is always reset to a fixed value
> further up in the Makefile.
>
> Fixes: d7868550d573 ("x86/rust: support MITIGATION_RETHUNK")
> Fixes: 1eaa31fa4112 ("x86/rust: use `-Zindirect-branch-cs-prefix` for RET=
POLINE builds")
> Signed-off-by: Thomas Wei=C3=9Fschuh <linux@weissschuh.net>

Applied to `rust-fixes` -- thanks everyone!

    [ Since commit 1eaa31fa4112 ("x86/rust: use `-Zindirect-branch-cs-prefi=
x`
      for RETPOLINE builds"), this is not harmless anymore: for Rust < 1.91=
.0,
      the duplicated flag is `-Zllvm_module_flag`, which breaks recursive
      builds with `CONFIG_RUST_INLINE_HELPERS=3Dy`.

      For reference, the error looks like:

        module flag identifiers must be unique (or of 'require' type)
        !"indirect_branch_cs_prefix"
        llvm-link: error: linked module is broken!
        make[2]: *** [rust/Makefile:806: rust/kernel.o] Error 1

          - Miguel ]

    [ Reworded for typos. - Miguel ]

(I reworded for typos because one was in the identifier name; though a
Git grep would have found the other one).

Cheers,
Miguel
