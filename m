Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796822532;
	b=hrfAqdvz/ZFSkKA5qGckg3phut5QWqkrnj4NwLqExgUp78wsZL+hGOWWwt7EED2rXhJv
	 eGhTNfCkayqdKjwg9LWdUBTql9Row2Tig3qu27CpQhIOR4OSaS/BkKHUnRlHo87F2FMEj
	 xDkMo56mrHZOfpDyWQfAriyUqzws9l64wUdD+/bKcyNa7BsAUwogtEptuURTgB+yn2p35
	 +q6G5an1WrhvWAx831Xjno1TqVuBexnvklYY8jUPbdSl57myucAUNGv05EHCdCbHo3PC1
	 bnbtteVY+AGIbRlihIpXroi2ucqSAilunUEoKo8euXPR5oMNmHln5N3RO2KjUnRXB5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Tnw3zlTNbBGaj/Or6VPpv7E2uTRtrjeAjFGhm2KFVIc=;
	b=xhmRazIzjDl7HrRcX+MEtTdDTx6iA6CHEvklkf8kkA6namDVfBmkVTg+xTNBTUdxE5u6
	 2FMhz3n9agzB1AWjhqp+fo4wcQxiKxla1zoJGKTIw4nQeZ895UOXzE+4tBs7OxdpmboAf
	 s2ZB2ve1wO/Zp/2FDN1DXmSj1Lxw78xuefd4XqgvuqtbQeokvoaFd5dXZEGnjw4FqkVg2
	 Q44ijUnqlfglP3Ffhv7a1DTqlYlGSmkXqDkvZEpPKSNmuFXd27A+/Y27euBkGWnpYgOn9
	 YcTaENykSIHgWV+wzZIcomL9tjKYTHHTdkaSPTb3Pep+bR5NJ/nJYgRbTVDVyFm3qkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f9jn9rb7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6FFA606A334
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6FFA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f9jn9rb7
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c1ad0d0b72so101476e87.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:22:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796822530; cv=none;
        d=google.com; s=arc-20260327;
        b=hSS4HTrmV/+RUDf1j65Zi9GH16F4kxcx/VBrGIMCmCYD5nM6d6ELTng4y8FSCsQiYO
         uRisnUsorV8OfR6gCTLAVwoQe59yZ1bS5SGwY+0Eju1/bLN7BCEmSKEduoLQylpLL3CN
         aHzfxmpVFf9NCyLVPp56yISRxgLnjw2WWGVYf34OzJwm8/a1BK9SPeJYDRLXRnV5nx2b
         dlIB1C1FtxuJC+VbyR5iNFsuxIJiEYRDrWk7Lf+TVXdfmczV5KnLEHbU7gdAJ8razOP4
         IyQc0kcX22LK0SciY0nnTIM2JwCG5CXq3D00iN1ldC+3kamh6EmKpjfMFTD7KRfy54wk
         AySA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Tnw3zlTNbBGaj/Or6VPpv7E2uTRtrjeAjFGhm2KFVIc=;
        fh=3XtqChHa51S7NxFfhx+dWUC9LLd5X30+2OpDTmLfPEY=;
        b=at9sk/U7Z3KioikCzoiCFXkR8rgMiSo8Q21U64+M2PC0GP2M3bjTOZmD1i8DusKX9O
         bak0TUWiJS8avpquflIwd7qaOo8Yaw4LrOOWffPL2d0U8mEkJvDRC5zD5xAnvYA6VhBF
         hfCrfqsR8JiN1AC14sdUS2qfSX3vbd77ngNWMQZ6IjHZJfkms2yaEi2mvfZJds8GGHDL
         WRqJ0roPtLDAYIMThpJ1DngHxhNdXWwQWJrdtBT+9RKqqQ8PYgQO+M+n0LvwcR9PbMMW
         CEiyPu/bgn6fDnrC8vefcMYmbwPqjlLvNsCGY14piffWh0/ECAJSnPSF9DWQs8Wrr/2C
         yGfA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796822530; x=1797427330; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Tnw3zlTNbBGaj/Or6VPpv7E2uTRtrjeAjFGhm2KFVIc=;
        b=f9jn9rb7twaScKYyNa3si0VCap3yBTMzHuscHKfgf95jlxnwlkW75K9dviPzvanydf
         jwTjHrCnKlpmJKex4iN17/5O1S2BuxmXG/yTVlSKACoI+eQxUvSwaPM1LSjR2TAQdiH/
         3fN0fXKnXOq4RCeUStdWLMQasnUexphPc0Fm4jvOVkTGFD8/BDLQbfRvj+pAT+O92irb
         onN6DEm58QU6GhJg1G1RZUpAMkAUIenVY4iSc8DokDFf8gQwoqe001izhP3mz5uluXkf
         FK07Ct41H63ZaUNYpnzTG+6lmghnkQpesXUNqPZPkwyuUxj11uuqegC/EPSTD3QMEaA7
         3ChQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822530; x=1797427330;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tnw3zlTNbBGaj/Or6VPpv7E2uTRtrjeAjFGhm2KFVIc=;
        b=EOtXWz0NqJqt4lptszxGxoKqfiDPb8wrHYwzGkfvalE5m0dYG3TXBhGKmSt71CL2zO
         aavXXHCG56/BQNRSqzpI++lEYDOpfcMsLyFnDC/wW/p//n1cnbbZ+BJaxuJ/n3v7OVcW
         fR4Y9Ri3O5tn0D3Tl2ylUSwBJSYfj42OWij04EsusBiNiqefTT4KahUwKTO8/M9eM6Wt
         UKk2UjnpW7NknVbcJlYzzN/zmg/PAs+mNDuunAYuYkJgneKtWM9wRHSmsI+fzgZ9sFoU
         la0qhmVvzZdG5W/3NtBA67tPQ3jW4vExKNB57lIyQQ7tR82+tNs+Oml4sJ6jXPn+R3fo
         PGLw==
X-Forwarded-Encrypted: i=1; AL+hErECLFld5CxSMl1ysqHIxGG4poyorkVkZeRTKeIyYfobPC1GaWVJ3oUb56AT1AdX1Sk00sw9rk3vsswR8R8=@vger.kernel.org
X-Gm-Message-State: AB4q+uETkHyv5dwwEZ4jx7UociACOcRgkgw+SZ/cZP+rG66HK8HqQuHK
	4NuC4OBvo2Gg/CfPDyNg1tw6otTgC9ov3/fEMScUScmxKcDjlqnHX20+HVCzZ9oPBZEBrBDiEYt
	8ce0Cl5xrsUkHxmKEPhJH5xv4Ms4qQ1A=
X-Gm-Gg: AZFdTZchFg3Wm7yAwvIKPtepo0pnmWcPKaE4UTiE/HBqNaJVxJiEpI9StNRyaWGTyeJ
	fWq7GuCPtvpuKIXn1/rtqVC8mdJqzzOt0Zj9DnJrPDQGSnQbcYlyVXBumZK0ZdqoyLYU7nmgHcq
	oZgZvoqdeoVfZG16+OvMhh9d9Fga+3c+MhO/PHNmLUHnyRun8QCZgAI3U73GUpc5UtoFmhM0ijl
	CkPoUPSHgwit2CDMO6PCbEJ7Vntg61cGppGHAtYiforTXCZzBqyxqyOI9wsae8DimVoSp53dKsf
	z8Z3ZRBOTBvFJ8WaS/PP9/m6dCl7pj4/BvHe+5WkSvSInYKixr/Q/fRWIkFdbLgM7+qNBJuvgCC
	Bzjxg1TNYNnop5ug9jLwhn+daSJLWbw2W2WIknn1DhSjZjrZHq9XumNIinQQM6iaLyONnHN3kks
	M53h8Q9nbQauVtgYecFERq1pWQnOp6cBqjPuKudHAWuxO/scOjK3+Bh9e/HVKXaCfMlk8/dJIgg
	3RLRBwFSkvP/V8LYDHpespzsPoqJYhXKtgnGBCr/ZpqY+/yJ061EPLUSUcabIpPcsBcF3q+
X-Received: by 2002:a05:6512:3b8c:b0:5bf:cf6d:ef1 with SMTP id
 2adb3069b0e04-5c3b82810e5mr461872e87.0.1796822529799; Wed, 09 Dec 2026
 05:22:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-cv-v3-0-bf8bfa2593cf@garyguo.net> <20261203-cv-v3-2-bf8bfa2593cf@garyguo.net>
In-Reply-To: <20261203-cv-v3-2-bf8bfa2593cf@garyguo.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Wed, 9 Dec 2026 14:21:58 +0100
X-Gm-Features: Aa3M54qBVi_urVEeqJRRKCr-CAeN_WRcszldrLyvvF8SKu9ZS_8piHBYpCBN0cI
Message-ID: <CANiq72kLjbotSDAnhKvp1a9jLnBoQVbPd49hjwbciHFikj_04Q@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] rust: const_eval: add `#[const_only]` attribute
To: Gary Guo <gary@garyguo.net>
Cc: Eliot Courtney <ecourtney@nvidia.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 7:25=E2=80=AFPM Gary Guo <gary@garyguo.net> wrote:
>
> diff --git a/rust/kernel/device_id.rs b/rust/kernel/device_id.rs
> index f0b9cb84e58e..126be49d9ecb 100644
> --- a/rust/kernel/device_id.rs
> +++ b/rust/kernel/device_id.rs
> @@ -10,6 +10,8 @@
>      mem::MaybeUninit, //
>  };
>
> +use crate::const_eval::const_only;
> +
>  /// Marker trait to indicate a Rust device ID type represents a correspo=
nding C device ID type.
>  ///
>  /// This is meant to be implemented by buses/subsystems so that they can=
 use [`IdTable`] to
> @@ -108,6 +110,7 @@ impl<T: RawDeviceId + RawDeviceIdIndex, U: 'static, c=
onst N: usize> IdArray<T, U
>      /// Creates a new instance of the array.
>      ///
>      /// The contents are derived from the given identifiers and context =
information.
> +    #[const_only]
>      pub const fn new(ids: [(T, &'static U); N]) -> Self {
>          let mut raw_ids =3D [const { MaybeUninit::<T::RawType>::uninit()=
 }; N];
>
> @@ -144,6 +147,7 @@ impl<T: RawDeviceId, const N: usize> IdArray<T, (), N=
> {
>      ///
>      /// The contents are derived from the given identifiers and context =
information.
>      /// If the device implements [`RawDeviceIdIndex`], consider using [`=
IdArray::new`] instead.
> +    #[const_only]
>      pub const fn new_without_index(ids: [T; N]) -> Self {
>          // SAFETY: `T` is layout-wise compatible with `T::RawType`, so i=
s the array of them.
>          let raw_ids: [MaybeUninit<T::RawType>; N] =3D unsafe { crate::me=
m::transmute(ids) };

Greg/Rafael/Danilo/Johan: could you please give a quick Acked-by for
the diff chunk above? It is straightforward: it restricts the
functions to not be called at runtime, i.e. they are only expected to
be called from a const context.

Or we could move the example to a separate patch, which may be clearer anyw=
ay.

Thanks!

Cheers,
Miguel
