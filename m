Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797000310;
	b=iO0+asdYLoFiinTbY+PshXKSAQQOeUIlnW7t/tieCviSun/x6kb4f6UsB5lqIVlfysDM
	 90kavvLLoh3xrYdXVlkF3Nl9/etePjXlgwktvo5gcqGgRZhBkCmFd3JRe4picHsj/s750
	 A44aSZZP1Bl2dVWPsjJ6KrwhKyn/iKhTx+LD+gQuSCMdDFNfT2YK+63BBC3ZGO4WN3H+e
	 FnlwxpJ7bDKWQUwWiR7dGbbp3psBaHtUtmMtzeIU63HbIdnnNFNp7RpitXLma0/Zd+PSc
	 xdchz4TmR8/iIogZKm3LJy9PhZgj6tj7SCG10dJ1nzGhALr/+dkDgFLrUPikhfiYj0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Os1AdrtDWJan0tZ+d6IhVyg9DKh2UORzMQsDkoP9b/w=;
	b=KhEnavkpGtzFLqFlyysZVbA9KJEHcu2vZKtBGVJWXHTfyX1BboTMduyRzXKaD1X5tiCj
	 opI+8NXAUNDaeHSfwqz5y03umqxhEVT6Cumd8t5u5ymW8Td5QGT2Wv5XC20pUqyrDNC8G
	 KiZ84g/ZjlPdYYbo/zKykbdcKHM4pdSD23KXcIyC+HFfE/qBe9UABx0/6SkF9koy12z6R
	 Rf5MWGffjLdqDhEPaVncciQgTxO0vYhvUJQ8VKRO1rejmfI6LOEhJff8suYciR6on5COg
	 vsNjZXmvefM5U8Kg2PTi9ptCwfg5dVDdgsFWjpFcMQlXPyaIa0URStx0z21lrtTO9rQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vUqtWNHL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2217606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:45:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2217606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vUqtWNHL
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so10128545e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:45:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797000308; cv=none;
        d=google.com; s=arc-20260327;
        b=Fjsp4HRCO/SBwKvn/iteMKRbLDAX26qpF6vBvBvHbOOqoroloUxTQuoaRRLViwLvnN
         /2IN4s4UTranT8IdyHlTb+nqMz6wZzuDhbtDsYSC8NUb1jeMUZsqRHEeSFAAl+FoCdsk
         16/3/qg9uEQ0T4pxM4dbk88Zib/YUHA/vxXlbtqrO5IAKLruhQgjnD1rldY/xTmlkYWf
         8FzsosV+Edq/pjMJJyZ1H+V+nILZDKscL/qtmHLwEgGVFsKWK7GjTN7IWYx2eVM24t1p
         YeilbsdqT6AL6EFLuryHaISrIxhdOAYBX+txM5PNAawEoYtKLMyqBfJ6FwOlvzkPdr8U
         AmOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Os1AdrtDWJan0tZ+d6IhVyg9DKh2UORzMQsDkoP9b/w=;
        fh=rV8OmK2sG357mLdHmgeekqK1D59DPFv79WUjZga+2jM=;
        b=nZxrRArDrBLJhJsjxp/Pb8C3HVATarsKo0atZqJa6wlJH1thq9n8trxKGQb6kjDt19
         njER/iYAFHCc0Zi00EcYRO9Vvj3tuk4y6cJGtLSl9HK4pvW7EEjRKwU6TUSPiZzv1H5S
         6zGdY99LNF3D9svubOwusCHhbxW2yGEq3Z+mKNyf6Vaeyrcfj8tKbaZ1MyQZzZhske6m
         GJ7KQJvkiSSdMuK8X86RTckEDQ9+7RVhWfeleEw3iCHuC0+ZTlGkqo5vwQMKqJJPVvYj
         rzCRPCYqjhxg0yJFcT3BrjwcGSv/xSMaKd8nGHUx1qRCYcgi/MbRSmChaZHZDhAZM5DM
         ez8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797000308; x=1797605108; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Os1AdrtDWJan0tZ+d6IhVyg9DKh2UORzMQsDkoP9b/w=;
        b=vUqtWNHLFUmt1nQP5hyW/E7Mzn9PklnwTW6eddCiYkr9TE549HQmca70M1dkiiJw86
         JyIgwktshXKToNxcL3CNsxZ8fgs1eqCJktC48+tObYRhc2bg4EfyRvNcNckjnjRmrvcD
         lOFN4AzVT9e8Ec/yaxnPyratvLn83J/E3Wo+rxT1DyedIbWomfrd3WEHqCBvbIfLFsfV
         neQZxGjww5zWQY/kSj6GoprPggWLbd2IgJTQ0d6LTPYsXw7vySxT1KeJ4gEk1VRt8ohs
         a9PVD5PT68XicHQ/1pGVbmLd0JXq1fN82Bz/OGC6SQnXT4XvQCKLYmD7FmgvdTvm7S44
         stJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000308; x=1797605108;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Os1AdrtDWJan0tZ+d6IhVyg9DKh2UORzMQsDkoP9b/w=;
        b=MEwD3450oCWPN5TlbECn7okcc1hLFMXtd2pb3UVxXWkPH0TJHdIOPw+whH3jOYfmr0
         kzcLW00uDZrUaJhb1MQy53j2b7Xe24r1f5GCUrup8ulUTE3RNQE4K/64hOFPxUQ36yS6
         6ioB+LEgiX0m0ZI5G/qo+TJ7r2TaTRtweaaUGyDTKBXuEx/Ivh92gBjz+TRuRbcJ6q2E
         trsP3+cu+ALHIZp68ZxYnCZsCezeN+JOaUbMv8DYzSvxSdB4SAFe4XwUv8raJEAlpJ/b
         Iyt6g8S5vT4YMDEVFQebwIO2bZk5DvkdZfFqIvAk66Gu0a1vrzamvCedabnAdeScLCUF
         Xe/g==
X-Forwarded-Encrypted: i=1; AL+hErGzK9ILgtT3SNLPymB1T+pgQnp9ad/Kj59JXihhA+EX+006sUulZI4ID51PweZFuJz5eU7MG0hd2EQD2NU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9rUhB1fb6BB2fj9P3TsJ3PDLW5vz/4w9M8063scq/nskTmOehe
	vNjR7nuR3doROAU+mSPtwbORUxf2+Cg7FBwzlmiS2Woc04fYD7aEgf1uGctXoMJyTyUblE452E/
	l4E8AfdPcIPCsIwnIhfeZF/+WNolFdRI=
X-Gm-Gg: AZFdTZcvsFU2DBRNBDBe3Hyear4Br5eVVrtaqnSkGodmRgqvfHo4N8sq7LC/QlUhnLO
	V+I42nzQ3z8ZCpwwoQZekLzcByeodixudl9iVm7mwtOtuYZB9BugPRQVTpEqQ67GVaOYhdOPUEs
	YPvCBjJfqW0uryN8Fbzffnvks7NM1fJwC996stpEGAQ30XdLQldqNiddvRVvHj41FHgH3EaIO2p
	fbftR2cuwpWOXZcjWg0WLy6ynejvP4aTVn4etVm5vwySi0bweOqTF51U7GoCcp9AkqeTuRu5N7P
	ZKCyoARfeZz4bhTsPeyuqvEEqi4f5M/jITWuGOfLOaWCQcjw0SvuSnHXUGyXpZJkpFZWv6TVJo7
	Xe8coVM/S1Rg9li/wJ7DBKmqu4Q+ft1pysXGE7lMw2M5clWT9+2Tci7Mx2QhDgNUzQd2fSMr54g
	==
X-Received: by 2002:a05:600c:8117:b0:4bb:e751:e04d with SMTP id
 5b1f17b1804b1-4bc27a20138mr54464405e9.13.1797000308078; Fri, 11 Dec 2026
 06:45:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-binder-review-13-v1-1-46874d536171@gmail.com> <2026121152-glamour-hunger-82ae@gregkh>
In-Reply-To: <2026121152-glamour-hunger-82ae@gregkh>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Fri, 11 Dec 2026 22:44:56 +0800
X-Gm-Features: Aa3M54qayM6tmYNIvRg8wBOxEvdvYOTyg9zGVSllMdZvfLmfmYeCVm3Zz53WjHI
Message-ID: <CAGdLfDcP8H4T=RYLyHWfJHCyLccAPrT5G2=0Tp8iKduvkE=PEw@mail.gmail.com>
Subject: Re: [PATCH] rust_binderfs: use the UAPI BINDERFS_SUPER_MAGIC
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: =?UTF-8?B?QXJ2ZSBIasO4bm5ldsOlZw==?= <arve@android.com>, 
	Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, 
	Carlos Llamas <cmllamas@google.com>, Alice Ryhl <aliceryhl@google.com>, 
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Matt Gilbride <mattgilbride@google.com>, Wedson Almeida Filho <wedsonaf@gmail.com>, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	llvm@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Greg,

Thank you for your feedback. We are sorry for the confusing submission
and the extra work it has caused you and the other reviewers.

We're a university research team studying Linux kernel drivers written
in Rust. Our research builds on the work that has gone into Rust for
Linux, especially the reusable kernel abstractions that make it
practical to write drivers in Rust.

Rust Binder has been particularly valuable to us. It shows how Rust's
memory-safety guarantees can benefit a driver that handles much of
Android's interprocess communication while preserving the existing
userspace interface. Thank you for helping bring the driver into
mainline and for taking the time to give us feedback.

We have limited experience contributing kernel patches, and our patch
management and submission were poorly organized. We will read the
submission guidelines and b4 documentation, organize the patches into a
single series, and resubmit as you requested.

Again, we apologize for the confusion. Thank you for your patience and
guidance.

Best regards,
Shengqiang Zeng

Greg Kroah-Hartman <gregkh@linuxfoundation.org> =E4=BA=8E2026=E5=B9=B412=E6=
=9C=8811=E6=97=A5=E5=91=A8=E4=BA=94 21:40=E5=86=99=E9=81=93=EF=BC=9A
>
> On Fri, Dec 11, 2026 at 09:05:20PM +0800, Shengqiang Zeng wrote:
> > Rust Binder registers its filesystem as "binder", but sets s_magic to
> > RUST_BINDERFS_SUPER_MAGIC (0x6c6f6f71). The UAPI magic for binderfs is
> > BINDERFS_SUPER_MAGIC (0x6c6f6f70), which the C implementation used.
> > Consequently, statfs() and fstatfs() return an unexpected f_type for a
> > Rust binderfs mount, so userspace checking BINDERFS_SUPER_MAGIC cannot
> > recognize it.
> >
> > Use BINDERFS_SUPER_MAGIC for s_magic and remove the private definition.
> > The source already includes linux/magic.h.
> >
> > Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
> > ---
> > Local patch ID: 0013
>
> What is that?
>
> Come on, this isn't how you do this, you know better.
>
> Look at how your patches showed up here:
>
>
>  Dec 11 Shengqiang Zeng (1.8K) [PATCH] rust_binder: report BR_FAILED_REPL=
Y when reply fd fixups fail
>  Dec 11 Shengqiang Zeng (3.3K) [PATCH] rust_binder: report EPROTO for tra=
nsaction-stack protocol errors
>  Dec 11 Shengqiang Zeng (4.4K) [PATCH] rust_binder: report oneway spam on=
ce per low-space episode
>  Dec 11 Shengqiang Zeng (2.1K) [PATCH] rust_binder: record extended error=
 for failures without errno
>  Dec 11 Shengqiang Zeng (2.0K) [PATCH] rust_binder: do not send a freeze-=
state notification for a dead node
>  Dec 11 Shengqiang Zeng (5.2K) [PATCH] rust_binder: check freeze notifica=
tion state before allocating
>  Dec 11 Shengqiang Zeng (1.6K) [PATCH] rust_binder: return EINVAL for ove=
rflowing transaction sizes
>  Dec 11 Shengqiang Zeng (2.1K) [PATCH] rust_binder: report death notifica=
tion allocation failure via BR_ERROR
>  Dec 11 Shengqiang Zeng (2.5K) [PATCH] rust_binder: return EINVAL for fai=
led ioctl argument copies
>  Dec 11 Shengqiang Zeng (0.9K) [PATCH 0/2] rust_binder: use stable thread=
-group membership checks
>  Dec 11 Shengqiang Zeng (2.0K) =E2=94=9C=E2=94=80>[PATCH 2/2] rust_binder=
: use same_thread_group() for process membership checks
>  Dec 11 Shengqiang Zeng (2.1K) =E2=94=94=E2=94=80>[PATCH 1/2] rust_binder=
: use same_thread_group() in mmap authorization
>  Dec 11 Shengqiang Zeng (2.4K) [PATCH] rust_binderfs: use the UAPI BINDER=
FS_SUPER_MAGIC
>
> What order is that supposed to be applied in?  Do we guess?  Where is
> the overall explaination for what you are doing here?  Why are you doing
> it?  Where is the "root" commit you are based this on?
>
> Please start over, make this all a single patch series, and use a tool
> like 'b4' to correctly manage the whole series and then resend.
>
> I'm deleting them all from my inbox now, sorry.
>
> thanks,
>
> greg k-h
