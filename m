Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796904775;
	b=RtZkHlTjZPe/ZXlDs+JgnLgvia5ya2z9MfqpGWQroFeLb63geapA8NULPtgxpWaPAUPR
	 HdAcM2L+De7PYwHD2BYS3GxOGtTCAXnNWjnhmwt0YSO6rCWQBmEp3U2OdAeyc5DbXgyUx
	 j7gg/fj5grnTQzpEDzj4LYrV/bNCnGYUUMv+IC3QJe+BCDlW4HGUdUYN7aNQEPeGJMNaw
	 B02LClVwEwlG+V/B4c7HOJl/H0IAnNO+/Du0U6xbKpzI+HC9wzWRoj+5d0RzfatKaIm7x
	 PWCB1+r+SJWI4wFM5aEVQ4ey5dYyRh5NDkkcwJcAni0V7bOSuGC11niNRhY+/T1hUCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=D8l1Mlrh6qcfBpIu1g7ooOkUErWInsCbiCAq0UO6wCU=;
	b=VhYfn/CWjaF3yeXy1IccObHNGncCpvw5vsX7vMzKWRAIM8qDXTQftyvse6uW5dXWi5wk
	 Xf6MPBK4IgTcp3ZHJp1mxwvt0QYo0lhsjx9vPSUa/pZCNuZy7qD9RJkhPRfAlrO8UXZhQ
	 jmH6cfguZYyyUolGtICF4gD9B69rmGlkizKgxHUHfxFGOQAR3Wq4usdC8bVmn1nPILTaH
	 uTlAS8L1hoo6aAlL8RnXyHry02TwXpxSQbumlCyfK7bgg/bslN357oq1mbWOe7K3UrVEr
	 DIlBOhnIkcqJpjmxCs6wKlMcHxXMAXbDysjNejLJ5lxoOw7NyURZnYVJkunRLwJHtHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fJsLLVKD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F5F6606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:12:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F5F6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fJsLLVKD
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8643ef9bbc5so311216a34.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:12:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796904773; cv=none;
        d=google.com; s=arc-20260327;
        b=mVLHE5olkiRXcGIse4kcZvvVWczUml7tGA/Lw2t4SV9groBvY59xUuV7sTlUO0O4BH
         gpbCspGgUqnD2ZKOfE+9wDuVdYR0bcpIlnv3HPN2yhvR5HEzXBU1mFJmm5mkitySzEYV
         HMQdTKnc1GOKcSQQPyM9Sv4xGPSDE9ctY5yIzfaCK1+vT7yOdKsoesXFwJNZMAdIJitL
         NJnIEaK6GlFaUGgZDik2HKuIkVb43RaiKUsPel2Io3da+XPsqXNSX5D3T1yO8eHaSzb7
         jPHZ2Z72SddzAN5X1I3Xq70cqBDqD8W5wuTvZq0dLWkuYTNEgk7CzUEQhIqO6/5ZxPD2
         0+ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=D8l1Mlrh6qcfBpIu1g7ooOkUErWInsCbiCAq0UO6wCU=;
        fh=mv0RyjdrND0nQsMX0DtDej9v8m4teVLu0QGppUOXVWQ=;
        b=c8zpzVvJPK37TrVjzRZ/FkbW3VoIPmx3UaDT1qvXGa/gDysDorr9VVRAgR7jsA/8lw
         DzijY2iZoD0NsJm/5n/cJVlrOjd7M0uPsfyTaiPm53RujxNKd0DsAZWCY4h+FhqRhM0f
         jH3ttcEjoG0OWGn+2U4u4RSkZhG1sxGPcEz3tTACYy6ZcaVSsKaf19J4+W0wtdjz3iPa
         0zFe3VeWEEvRp524gi+Iy0VP1q8Ar3s23xcybvvSH3krFgkFfKgIy977bDHGLx+it/HM
         0Jo8mQYyoMnsOifc9l3IL/QR1i2sewhD41BgR8Lx7AlwtD/ABrjmUAGq6nsuwKJbjsoB
         2/Ew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796904773; x=1797509573; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D8l1Mlrh6qcfBpIu1g7ooOkUErWInsCbiCAq0UO6wCU=;
        b=fJsLLVKDotfd8gdFNm5wcLibM+yXR0C7lA+r/ABvTIO+XlYivld5QWqB98b4nmVS+T
         ZWi4fudHkct9uJTft2zHBjNZcBdfWuUrrSY3aflb9qdVN5G88ic+oLBtSzUdEMBcrDxE
         Wd1jWvQMdF+5uL2tZzsq0vT2feoFWX3FUEKvJ17DJ7dt7HrERPFuZIWCqxRD3g/wH5bM
         SDgVnzL6j6gP9Kcx15hIR7ou7wRDge+KjPc+DUJe5FPllU8tHAadWvA/6XNJISYCgqfW
         K4ktmTh3gt/iwQ42lOllRLDi5seh3zeEu/ZrnwrCMtXuHphGGbbWEdQS2/Sy5gd3xutt
         89mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796904773; x=1797509573;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D8l1Mlrh6qcfBpIu1g7ooOkUErWInsCbiCAq0UO6wCU=;
        b=jPRtoOCpWKJuFZZWWaPlkHotbFI6r6Smw7N1Jmn3I65sK4A/lvsEdtxYbwO1AkJELI
         S2eQK3KZxspS9p/9Sx7t+N6FjfiWEDW/Zjx08544rX55+NE3HUYVkAPtBym6QWcCfqPL
         Q2ywGOTR194dXbfP65Z9IWlCE170Qr3aPwfUhA4X/zwVgTWJ+aLz3sN2nf/Bm6O2oXpS
         UR9CxCF2eAvJk2HTvLqsPHcHKB6eS0SdYCj8H7fiirO1BPEBNGS0r+6yabjy7m+7vRm7
         IbJV5sAOxltCpenmNLd40gcICy4MKKyF+GXYNnWHFJkho/ZPEzGiSVpGuWOOjb1ZSV2j
         ke9A==
X-Forwarded-Encrypted: i=1; AL+hErGtOyIohVRj8eW9mxd1EwA3fIL9P8iBRLDcIUXZzyDWSnVqNHs5RS92ldBhi77f+KJtSxhg1fS6dM1cCmY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHylCk1twi7vCCmcKnnsqLxMIa3H72H6oT/o+Vb7uDrrRDhmZs
	wpgQN1ZscprZmsJiDmNzsGLbfI39eXwvU5aE5CxBzjdfJqg6GtTMEsJPZFEXfLT8zddCIX8NWFa
	hSlhMpFGcDk7HNjbO0o9JOsRBBurxkfs=
X-Gm-Gg: AZFdTZd48kMByVppaLR3H/JtonAWA0+NVUddzfZEpxNZ91NEYkoLI3BP7Q3EXlLOAv9
	DoMWntOwupoGMz9C+ZuhNEYV7bDjbCb1EMY5CXDn08u2XbtoSYyKIUQRL0eUY3w+Ci7Zs++VkJr
	b+YAzFNVplwTFmKaaj21jHJ+KCh+0LlzBGB76LpMxg4KKDSw0PC/iqLSa/rJ2ACIAk1bbw9j3zi
	uM1mPib/6gMf8isDRhgGNy/7ImILEOPeMo3SalBDHpakjtXLAOalJj2U1d44C9BGDR0wY6r097E
	bd8+PZBontXiBhXIgAmzYJZcUM1fEAbaT36KecAPbrsaEG1VmfD3Rgk7QCMqSKyMIPyAGpFWAdM
	jNHd++Q2JCaKpk6aZhX7Za/HFJzxcoV3a2EbMisQnwGxJioBBgrLK8dAKRUgZeBT0HJXI5JVAU9
	/GB/5nrD2RpHTjsqO08D5teOlkGKW7Mg138ipPl1n7arwBwr89/v/Xkfl98s3yYuVfa3Di0Dgh4
	8bbl+XtHTTm20a0oD0pgdU1isVNt5XObLipw4FyHTYyscbFE0XESiurLgOzLeuCnBYVr12KsIg=
X-Received: by 2002:a05:687c:428c:10b0:4a7:fe04:7dfa with SMTP id
 586e51a60fabf-4f61bdc899bmr3616570fac.0.1796904773320; Thu, 10 Dec 2026
 04:12:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-macro_export_scoped-v2-0-55d1b09238e2@garyguo.net>
In-Reply-To: <20261203-macro_export_scoped-v2-0-55d1b09238e2@garyguo.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 13:12:39 +0100
X-Gm-Features: Aa3M54rhO1jnT8YebBiCBu4zxBrmeEFjdieEYELsMsW4ldwo9OgJHivcMq-fDIE
Message-ID: <CANiq72myr7hMx4LkOv6D7+gA=AzAsRQP5pR3B+8HTWAUBB0iKA@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] rust: add `#[macro_export_scoped]` for scoped
 declarative macro
To: Gary Guo <gary@garyguo.net>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Breno Leitao <leitao@debian.org>, Luis Chamberlain <mcgrof@kernel.org>, 
	Russ Weight <russ.weight@linux.dev>, Lyude Paul <lyude@redhat.com>, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, driver-core@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 4:58=E2=80=AFPM Gary Guo <gary@garyguo.net> wrote:
>
> Rust's declarative macro scoping rule is confusing because it was
> historically purely textual scoped and the path-based scoping is added as
> an afterthought.
>
> `#[macro_export]` will make the macro available for use outside the crate=
,
> but it also adds the macro to the root of crate. This has the issue where
> it prevents us from cleanly put things in modules where they belong. Macr=
o
> 2.0 is supposed to address this issue, but currently it seems that we are
> unlikely to get macro 2.0 any time soon.
>
> There is a way to approximate the scoping -- hide the macro from the crat=
e
> root using `#[doc(hidden)]`, and then re-export the macro from where they
> are supposed to appear, and undo the `#[doc(hidden)]` with
> `#[doc(inline)]`. We have used this approach for a few macros already.
> This is not fully bullet-proof; users can still reference the items from
> crate root, as it is hidden from documentation but is still present in na=
me
> resolution.
>
> Introduce a macro `#[macro_export_scoped]`, that implements the above
> trick, so people can create new properly-scoped macros easily. Also, adop=
t
> a solution where we assign the macros non-guessable names, and then just
> re-export them under intended name. This removes the possibility of
> using the macro from incorrect path unintentionally.
>
> Signed-off-by: Gary Guo <gary@garyguo.net>

Applied to `rust-next` -- tags still welcome for a day or so!

    [ Rebased. Updated the new `alloc/arrayvec.rs` as well. - Miguel ]

I have created a merge commit to keep the cover letter, since it has a
few extra details and serves as an introduction to the feature.

Cheers,
Miguel
