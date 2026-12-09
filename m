Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796838912;
	b=LA3j4XMFM2kLLoGH4K0hITdTIc1STcxZ/tsazuo8Eikj/mtKpJu+i3aupE70lagjela6
	 GcSZpLOsc/p8r4aaWpgN9I7aCUZRBRTqKJs1AJalk4brs+GJYXV/D7yQrzmoqNk55u9Vo
	 UOB1hB8rQ0fSR4vMbIpw95bPIdcHCtr0FulomhfcIq5HaMcKPtaVHEC6cYbi5yMJDZd1k
	 uaK1W4adDvGMaM383TWrFamF5A8GBP2RI4ro5jlG9pasOPU89r8l1ifBlqgKgg1rzg2my
	 Ig8hEJ6VSMWAHXUUMHPwvwsygChG2PrOH6QZ4o+O05UexwUNtUQHLYpE3sxunoRe0jg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ax3iugVF45oOePAVo9FqgnWvx03SUlDQRRARZoeS43o=;
	b=FPQVQUUaWh24eVA9XXCa1c1npnWiCYSLrdzcWYpZU4Lj6UJagN3BBU5Gwf6RsO/zOzUT
	 OHfOTUBrr+dEZjeCPCfylWvZb3dLicsEPQQJobNX6G7ZILm300pejbRJV3+2mbMaJOk5Z
	 fywJiuZtOcUrGuSbyr0oUz7SVpRlOzm5zx2PKeB5E2DOlRZPcBa5b+Fx1n65KJwLjWUWs
	 sh2t3TidHFi9n/Esuity7V9welyikZkELXPKV4DfcENGiqk05Qx10fw3NW6pZZ6D3DOok
	 M3jdcY9yiII/Ux5rlgsEtzfQwh9Bpuohs81nITctfq6KJO3hzi6vsmYfyeUREa5uurw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gZ+Ku2yr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 893D4606A327
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:55:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 893D4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gZ+Ku2yr
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so903513f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:55:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796838910; cv=none;
        d=google.com; s=arc-20260327;
        b=NaKNarCYL6mv4l2IusgQ23BAzcwfXWYm9uaAWATMYpOF0eATp1Agulgu6v/CLc/Qt/
         UiBJ2AHZXqQoXJW6OWbyayuJUSEHPzCtGv7O1s1Z9U708Bbj37yIjtCuPh8fCVACXdfj
         COQED857rdN3tJxBn+L16lLtWWRaYfB0A8hbMyQ7RXakLMXh+8gPclpsO6z3WKPx6f1e
         JBsVBGSw4lpidX+MoO06/tRbUncC7dxkhFklg8g03TE0Mu2GfhhqQSQhESRXgTlieEnM
         M5wvWRtDv5ZCU9ZGsT8PlyEBaDUU7ZInD+p6wVKw2b7gxp/8920MjFOdE5h5BkkKWieN
         0dIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ax3iugVF45oOePAVo9FqgnWvx03SUlDQRRARZoeS43o=;
        fh=aHDvJGEpXGFdGF+ivs/KmKqxez2ZDSA8auWWZhgVnm4=;
        b=kcWNIQgO/0/kBYNUwXEI/3cxqoEjYUzKe3eiXOrzg0nMNUZG9LdHboSIp3irqTcEs4
         vmAzFX/fnlno+KerDb/ki2EQwTvSw7kxkeFgjy6jsmQzQ8ccewfzUGFI4b8IvwEFuc2B
         MVMfdRF7JJkbBgYwaHNPpPxLRlL3uxmzhdg34wkJn9ah4UxlFNHVzJBVGQGiW6VQNh+9
         RChcGbpohsccoiKq8V1nSlHitskRV2PCcAsUTuS04Tkv3nioP5nN98OQybRkv0YGu5g+
         kwj16jTMQHikb7reBpUDOPTT/cNP+lI7g7msSqlgb/HsRDKC7xjyjePhwAP/dy36CMjG
         0eUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796838910; x=1797443710; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ax3iugVF45oOePAVo9FqgnWvx03SUlDQRRARZoeS43o=;
        b=gZ+Ku2yrvazLuO41DIcXFyQ2aQeA1DaMhyEedZrdfHBMFb59a9ybjCLkzCWzGtj2KU
         tp+QT0pJsHbTOJ0I12gjXMJ1RDuwkrBvzqJ6aGj4TWu0v76b5ezr8LasxtgDsQE3TtNQ
         X9HdcfgTf6zZPUknkiES6Spu4e/n/rcqbywzUwsRxAY4LpVihCXEWMfGF+TvI7p5L+P/
         J1y86XPeAoTSXw0HL1oCwqE3Z0RkUD3l0stmDZdED9+QUkKm1vpiRVrK6GLTrXDycEOh
         kOuB1RUApm1InDlBggWUyqW67TpMg4vEUKMGb64wpk5ZZlbTzpghXlbfZjMx+V2QTvxI
         2wUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838910; x=1797443710;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ax3iugVF45oOePAVo9FqgnWvx03SUlDQRRARZoeS43o=;
        b=rCuFsyQWSoG724V0y+OMLROjzCDnQzxX2B3hRo2fLCaBsPlGBbBih4flT6mlhXrqI/
         8jejH4/B3mlO97P0FXzsr/3zvd8hO4GvKQ09EXfSXwC/X1Wrr3nkp8ow3B1uGBP6T6lk
         RUJTN1FK6wnnBcNVeNyv44tKA8YwyZ9ZvS4G4groqchdhhuQ8CGyX454WPNm0SpWgLHz
         hfsiyEKV4JnfV9shiSihifVIXILOBBMtUi1BWDcoMKYNCogGAwK0YPwZLiZLQ69fTvwQ
         Dl2edS9SHo60LK8vvsVejFtvzt1XI/k/Dlq58c2dL/dNditUyCDPOMsfKqEAoaghzNb0
         vCPg==
X-Forwarded-Encrypted: i=1; AL+hErEE7L3CumHTMMWiZaNQNfOjmUDFZvgWLSNo8aVwQ6GB4iNXgQi/BPdAT6CV/79gvAzS4P7nmmClgAbsv3s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFg5dQikTO4cOqyJRNls1AtHBPcf2emX//VMxxEf3P6wxZj7bm
	P0FK14kIslbEycLrmX2Jf/UKD3lklho1qROHaJyWMMLroFEdj/kWrsbgBuGnK+QLXOwDKHDEleQ
	FT1SSI3Ey6Tb7iYTQR2YKdbcd8WqGx+WHTuGb1OwZ
X-Gm-Gg: AZFdTZcuGKm7fBxsomPcudcQneib5mKJxNE12UHkMER7lBjIfQekYVNdeC/uw3FFLdX
	oFvFWLIeot15HSpSoo9xdCuUJ8MnYh/Kjvc2A3kPHRFGkx9l52LKNjp1GEiUzH1eCMiDQKK5Fc+
	ROV1QNF9Etnqr0bG4GWUL64h2zDPLGuX30SIf8vIhY3ubhF0HqRbMKusOeklc34rvoGHZnwCGz9
	+IYFN2hazvSXdrGh+45tiXCUXWy2GZnOOx+fdc48OVxvYBst+qXQFRxRRq5mYw2yN3I2f9Top/O
	o3NnTORUF8BdhJhVJ+SEV/YzDvb22e3qRRzn9iWFsKX3m64MjS2rFtaGj/kG7TfxKCRqLzw4W50
	45WTc79JKvp+IMz3CPt5bW12POd2L6uH5HXAc2jN2Y2BBdv7AYC7GB6ijpNTewsCItE7WbJZVc+
	DLmFKU7whtiP76WFkrrjjtUS3D+iiLrFUMSwXezRBPAJDXxRFCF/qy4ZkFzEMk+JmkFN8mSmwvH
	D448IrCcQVq+DaAqt4PTnaMlrP/mflzd3Z/J/nV80gUsukko5Cqy++gJ2toLQ==
X-Received: by 2002:a5d:5958:0:b0:48c:4f6f:62e3 with SMTP id
 ffacd0b85a97d-4e04879880fmr4679264f8f.18.1796838909501; Wed, 09 Dec 2026
 09:55:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-bindgen__counted_by_ptr_fix-v1-1-28c9b78d6773@jannau.net>
In-Reply-To: <20261209-bindgen__counted_by_ptr_fix-v1-1-28c9b78d6773@jannau.net>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Wed, 9 Dec 2026 09:54:58 -0800
X-Gm-Features: Aa3M54o7liwidqvVlmLzTuyzQ9kqHXxlQFTdE3GvoBYtyVvGWXBJNXbXh7zKPl4
Message-ID: <CAKwvOdkdfKomtSU-m_fbtAx=Cx2CsUJ1OTXoeyxffAKB0k9jyA@mail.gmail.com>
Subject: Re: [PATCH] compiler_types: Disable __counted_by_ptr for bindgen
To: Janne Grunau <j@jannau.net>, Kees Cook <kees@kernel.org>, Miguel Ojeda <ojeda@kernel.org>
Cc: "Gustavo A. R. Silva" <gustavoars@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Nathan Chancellor <nathan@kernel.org>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, linux-kernel@vger.kernel.org, 
	linux-hardening@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	llvm@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 6:37=E2=80=AFAM Janne Grunau <j@jannau.net> wrote:
>
> rust-bindgen fails with "use of undeclared identifier" if the counter
> field is declared after the field annotated with "__counted_by_ptr". This
> became apparent after commit a1b818879100 ("iio: add __counted_by_ptr
> attribute to channels in struct iio_dev") added
> __counted_by_ptr(num_channels). The num_channels declaration follows
> channels and results in following error:
> ```
> include/linux/iio/iio.h:663:56: error: use of undeclared identifier 'num_=
channels'
> Unable to generate bindings: clang diagnosed error: include/linux/iio/iio=
.h:663:56:
>     error: use of undeclared identifier 'num_channels'
> ```
>
> This is not the only occurrence of __counted_by_ptr annotations followed
> by the counter field declaration in include/linux/. Work around this by
> expanding __counted_by_ptr only when __BINDGEN__ is not defined. Bindgen
> does not seem to make use the attribute.
>
> Reported as bindgen issue in [1].
>
> Link: https://github.com/rust-lang/rust-bindgen/issues/3570 [1]
> Fixes: 150a04d817d8 ("compiler_types.h: Attributes: Add __counted_by_ptr =
macro")
> Cc: stable@vger.kernel.org
> Signed-off-by: Janne Grunau <j@jannau.net>
> ---
> This seems to be the least obtrusive workaround for the bindgen issue.
> If __counted_by_ptr had a #ifndef guard it would be possible to override
> it without source code modifications with `-D'__counted_by_ptr(x)=3D'` in
> bindgen's CFLAGS.
>
> This currently not a problem since the problematic pattern is not used
> in any of the headers bindings are generated for. There are downstream
> drivers which use bindings from linux/iio/iio.h and there have been iio
> related changes submitted to rust-for-linux recently.
> ---
>  include/linux/compiler_types.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/include/linux/compiler_types.h b/include/linux/compiler_type=
s.h
> index c5921f139007..99c1c24e03b2 100644
> --- a/include/linux/compiler_types.h
> +++ b/include/linux/compiler_types.h
> @@ -388,7 +388,7 @@ struct ftrace_likely_data {
>   *   gcc: https://gcc.gnu.org/pipermail/gcc-patches/2025-April/681727.ht=
ml
>   * clang: https://clang.llvm.org/docs/AttributeReference.html#counted-by=
-counted-by-or-null-sized-by-sized-by-or-null
>   */
> -#ifdef CONFIG_CC_HAS_COUNTED_BY_PTR
> +#if defined(CONFIG_CC_HAS_COUNTED_BY_PTR) && !defined(__BINDGEN__)

Why aren't these guarded by a __has_attribute guard?  (Guessing the
kconfig check guards buggy initial implementations?)

>  #define __counted_by_ptr(member)       __attribute__((__counted_by__(mem=
ber)))
>  #else
>  #define __counted_by_ptr(member)
>
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20261209-bindgen__counted_by_ptr_fix-12d0a13be21d
>
> Best regards,
> --
> Janne Grunau <j@jannau.net>
>


--=20
Thanks,
~Nick Desaulniers
