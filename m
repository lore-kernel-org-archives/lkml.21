Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796029910;
	b=j2vIuHT4pb6aW0sHxRF4ni244GELleiBBzHNRI08BgXdgO8omFLsbRRDUWA+gjNLhQ2j
	 eET5BFRmVQLYUP8A9cYuLsidJjn58iMRSRQsmBAtyMap9zkrGDYrEEpxEeKKVL/BIACqs
	 f7Z+Cm0XnYn3bKa6UivLQfYsggSNK4yBbr4BPc1XPrkG6AsU8V4ti2sigRNFJK/eMJFsG
	 okk7JHKYpeF8FJA4xJW8TUAQKfROwXIvImRU0Se/+ai/Ll7UH+T6OieEx287Qjq+eez4z
	 YwIaKMS3BXDarmgCcCaRcM+9alzh16Ae+1SZVN8nlvHFalYpbMIUzD/oRqIA0d1cpeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OGAvpUEkaVkO1fygeVUjY75hv2xb9iZ4OuhDdS37Yx4=;
	b=IoaJGdzZtc1eGBdpigeywAfHb6GJ/9PfR0YDX2Dt04W4m4Uen9YqzZm46RLf42L6PBVA
	 zNnUA0m6SKkwFBT3SvHos13VHG6QyOo9R7rS1aIzeLquhWvmkUIfPj4YSlXTBq177Z56e
	 udv0yBdxxTMq7BOWtd8C+TGeiMTdT0nrCns5wfGiraaRl/3EJ/XlievX3qTRronmxq0GM
	 NHXUpZDX/bcHBon+ME2Hn8o0vErEwVTiSu1WhzqXgTBeXAcOyL1YvKQz2FL6eH3XxtB7e
	 5tJXIXp5uchjdzq3lZ6hvP1yz2ogrtxsHRR2H47jkbnxb7FcBmMU1ZYbxH7jnfyOGpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n1Fha43+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F05606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75F05606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n1Fha43+
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a32576da88so5884249f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:11:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796029908; cv=none;
        d=google.com; s=arc-20260327;
        b=pggVO+VJs/cQ34I8Tw9JLQGMGnPMgCNUUPq6S52pImOrx+1xcl2+N6K14HVb51zrg6
         cGBLg2XX5iu2F6VU1e/uX9uezB+t1sazC9729qw8goUrrYB0x6RHrH9fDA5a/FuFWBYT
         2RmTdnzt/sNb7VZmb5W//W0tF92oahDuM0iJMDKIPylGvPSD8iKKsqY2gOhh7G/n/00R
         Sgrt5g4UMMwfyMLvpjGBOU+VbFRNMoa2/DN3xy76DVRRLADtc79kYUBb/laYm5h34GvT
         ttXGApnhO49NfdZjzm2u2eUF16xLotva8uc5gomnL6w3xahFQYEjJoYP7/M/CZdHS5v+
         7szg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OGAvpUEkaVkO1fygeVUjY75hv2xb9iZ4OuhDdS37Yx4=;
        fh=+imiJSFj2Y5fvy0J7ucyzMb0FIyrJ7aYdK5HLurDJQY=;
        b=jtqFm4goNruAD30Bd+lU4NfJcAozLRaXWKpZDRuNJBasRU0twRlpAhdGsXcK+o9pQ6
         gR5P7Qm3YCBMs8rdRO8IeYQSEwcI8sNHtzq6RdrzJwpqc39rPj8VcfvJjESXLC7+rLNP
         8/ppXHwkPlAQML/yU+twFuk2in07M4P52Vjn2EkVLxYDOaIyTmUB6Qv57iYTtxkGuePa
         Pko9GVcXoKkG3fbSdLFrK1rX7zgww5cVAHSXcmzQf3+kI43BE4e79EiAr+xm8Fx1wkPW
         b9u8nCceh1UDohDPRjA/VNELXmMo/LlstoNR/POLyRlH8KwFAAf8VAdyFjT86qZf1aOf
         pEUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796029908; x=1796634708; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OGAvpUEkaVkO1fygeVUjY75hv2xb9iZ4OuhDdS37Yx4=;
        b=n1Fha43+vQNk1WyvpB4OiBLyMWmX2/LuJPTtxBeOCIr9uShIi7wdHJPXKHYGJoohr8
         FQOZdiTHPqmEX3mmEQsXOqiHuZTvUUNovtdKZ9GTXcY4xP0p3gVpoxBTwyIH5xTuCAsJ
         kICJV+y8d/VegnMhXglq96h5i1pnAPhfwdG/BEq72Dfa/W5j7PR+jByZkILOhKpd5UPX
         EvLp7JA2w9aptUt/Q/RdI5O4sPgciQLXnfukWPHL7Jjn6rpOf/5s+nygEVhvhbYF+lSa
         +WXo2LQVX92lFtSL2Y6bZxITnRm8llMTqz7D+9wDCS9T2nSHFMyCl0N84LIF00rfiOcO
         M60A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029908; x=1796634708;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OGAvpUEkaVkO1fygeVUjY75hv2xb9iZ4OuhDdS37Yx4=;
        b=roWgmgz5fbkKNaYbzv1/kLNEkxLMM5OBbX6QQMGoojUuUs73Lc+RyzyvBQRfSeu/uD
         KZPCCGRQkIJiYZ0vFeYVKzRdjtiUEcABOgRFxobyf9tmVX5gCJ2nqoQJBCSfA9b8Mpmm
         cc5nkEChi8qsu5N3xIuTVhNR0DIkJW2bGxAMtFbDngWG7tdmmlYE8bgN9tordO8MViph
         LguDNMNz7NGEP+4R+k3S1jTQlNYYpQEYyB7Ovw3J3uK52MRdVohTh/lnJsdzdT1mg2+7
         VMarqRbp3tgtKPhmc7PIGKyCug34+2ZToqGlO+4gYbuYqXq5xclhDFKItiwTnOIwdO1e
         Rpdg==
X-Forwarded-Encrypted: i=1; AL+hErH3AuFRSw0oFrejbQzNHxXBGYeF56m72IOYqIWiiL5pdvNhp7tsEjxQQWjQq4XMrkWW+92x9sBR6a/DVX8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+FEtWkL+ThFg2ccYZqKGnyeOW+U0IHz++KJBBeJBgr1PtAwwDh
	A2v4zN7ajh+e2Eo4rJhdkOvxivOQgoHJfqM241bg+6xQ+Jc3KSUGu2l6Hcrq9Mg1YV6WQBkwVYo
	J29OS7YstzIk37XwFmNTYOCs5w75YB1jatomKpSNh
X-Gm-Gg: AZFdTZfI5vJ7zUsplPBZJKIntOSqPkzwihZuyXKW9FEgaPzuZ7/2KxnRZsuMLVZ7SEB
	hWGm1oPT9HYn44S7yd1OmgOfaduNcyBxKu91TTlWb3rTUHMk5hUKzzFFkVtOJpv7CJG9Qco78gF
	WYtfS+Owy+FuBROKPR39t1AHLlqfUFe+FlFfBvdhpIlGG3XXKhB+8R+9aiA0NzBS/KIQSi8fXaA
	pozmytk7T+NtCUGV0nnntP315tjOlZuv7Qgd5zNKl+rqCCLoJJnAMeAQVXV0NlcFb6VlLAGdp5F
	OqzeM3lcCLSQ0AnafWeTHNTcbOJzAQyA7ahASDrT42B+AKWHs/f6V/cJzfQv9lCnBowrv4FIwIO
	8ttqgc9XnRv6JYYS+gpNdVGU6aL8GkEVJeMQT25vjyTZOTaacJ4BU8oqqpcpFDmwkKUF7Ddl/Vj
	mLFV/HjrOfU9GBnZmVn3EwLbVx3nbtpK4PSwBsJjTCgJ2M
X-Received: by 2002:a05:6000:2f81:b0:4aa:ba0f:c1a with SMTP id
 ffacd0b85a97d-4abb683bca6mr62028484f8f.40.1796029895142; Mon, 30 Nov 2026
 01:11:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAGdLfDcLoYY+TNb7W0=_skPY9f4D9ELo30csgkRS+8gXdRfYOQ@mail.gmail.com>
In-Reply-To: <CAGdLfDcLoYY+TNb7W0=_skPY9f4D9ELo30csgkRS+8gXdRfYOQ@mail.gmail.com>
From: Alice Ryhl <aliceryhl@google.com>
Date: Mon, 30 Nov 2026 10:11:20 +0100
X-Gm-Features: Aa3M54q_joTrQGZCYnRuQbw3B0OtpALT-5LHFUAB8-xPQcR5hLDQyqFBPWKwQ-w
Message-ID: <CAH5fLghMN5SCB72_xhA69aQm21MdcUe1TX_J8ojayDqj5FY4wA@mail.gmail.com>
Subject: Re: [PATCH v2] rust_binder: unregister shrinker if binderfs
 initialization fails
To: "Poil Zero(Shengqiang Zeng)" <poilandgginchi@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, =?UTF-8?B?QXJ2ZSBIasO4bm5ldsOlZw==?= <arve@android.com>, 
	Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, 
	Carlos Llamas <cmllamas@google.com>, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 9:46=E2=80=AFAM Poil Zero(Shengqiang Zeng)
<poilandgginchi@gmail.com> wrote:
>
> BinderModule::init() registers the Binder shrinker before initializing
> binderfs. If init_rust_binderfs() fails, the driver returns an error
> but leaves the shrinker registered and its list_lru allocated.
>
> Unregister the shrinker on this error path before destroying its
> list_lru so that active reclaim callbacks finish before teardown.
> Return the original binderfs error.
>
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> Signed-off-by: Poil Zero(Shengqiang Zeng) <poilandgginchi@gmail.com>

Seems like a valid fix, thanks.

> +    /// Unregister this shrinker and destroy its LRU.
> +    ///
> +    /// Must only be called after a successful `register`.
> +    pub(crate) fn unregister(&'static self) {
> +        // SAFETY: `register` succeeded, so `inner` points at a
> registered shrinker and

This patch is still broken by gmail wrapping.

> +        let ret =3D unsafe { binderfs::init_rust_binderfs() };
> +        if ret !=3D 0 {
> +            BINDER_SHRINKER.unregister();
> +            return Err(kernel::error::Error::from_errno(ret));

Error is in prelude, so this can just be Error::from_errno().

Alice
