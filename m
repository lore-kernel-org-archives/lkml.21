Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796121327;
	b=uqMe+MhUYo1g4C4zSWFcgIlUXAB0EaoJpnjnqU/924FJF0+6n7GXFNZ6i+c+9CwTvkLr
	 P2kmChrZtHJwIi5KxRNeN7jU5PgJFF8nFBS5w6IAsTxgmWDB/LMM6UMLSnF8D0LxkUljM
	 MznaJcwodRcT9m/vH/K1lGnyEdx+1ShX9EnrJwbCsSWg3Wrf5B6ok3MTJSWnvTGOLk+SL
	 UkwqspLpj+ueVLn0rPdOdmEVbeSCvIS14jaszpQbn/lveNsIHsKXGy3yJ9i31yYM6rrd9
	 mILc40CV+/rc1Mx+ANKSc83wuNqMOkmMHelF87BQm8brGAIuz2jEekHIC2mTwHkRvgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bpxrUHxhGqveAdH0uNZDIVtlc72IbqQ8V4pIgseg7rs=;
	b=08XHFqQ6uguWg5AndbIvqLTSCNM8c+WePtOgbGkIDZu62SSq8AGfpwT/89bSLmBMdg4M
	 V4U7Hr3eDf+8M/3hI/hsn/9vdZPQxph3Fjl2EyXWVh163citMFj0WCqt1uf/+0oTjAFD+
	 jT/EEE2w0QXk0PmpsDu/ETObh53Zuq6HTf8zbLHTzQM2e9s/7OBsf6Jd81Lh47XvunwZl
	 oo3N8Ei51wD70ypIOJyNQoCkif+yw3N2i3rcC3VqcMrARB59s/kpBhALMyE8aDydaV62Q
	 fDLL9LebpALlLgrZbeqw/7DHTh1EF0DlYovuoyOKn03B2/Bb+U2XXp/QxNTTTgK+FBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CHzwYfvA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 002BA606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 002BA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CHzwYfvA
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-93f2049ea7aso805249785a.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 02:35:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796121326; cv=none;
        d=google.com; s=arc-20260327;
        b=FnGyO9BsyK9ga36bAKJODnR9HfyFNWK8T6/vxaq4I3Yi1+IKyHqJ3CX4sLeSfhjyR9
         rF3vhRa8YQ7uCFhT26o6SlOGnucZ4MWSBNTSVlAK6SiJcPI3Rpt70+BgdHto4b/fWx8S
         6yjnFpSWC96Ce7jR5BXciSoMTnbizVTdpfCO7nuXsCGMk+rhtlqNbAGCOjvdOIubEWuo
         ZwMFxflSgfDnkbsp1PowHd8bJlA3+E8Wx0hScjHeHylBShXYKR7fePqZj67e/EUDIMzm
         IfCyzsiHp5wDKAiirUuXtRaBAtmQZgul4j0XqRtQ09fPyoSTThaiCU466KtZa/7OD84S
         duMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bpxrUHxhGqveAdH0uNZDIVtlc72IbqQ8V4pIgseg7rs=;
        fh=pvBEgA6GF4IxG/dtVL32mtGkfxuwdOkkdGMnALt5Bww=;
        b=YlVDRSpyAU8soZf22vnxQnhV5mJMwX+ZSDbOUPbmjcUyQwX96/6pYvN/Jfu6KaLfvE
         nRS58sg0rGXnT49iXNd0iVpDy8Z99PuwBIJyfNq0DzzSqP25KEDr8XLXJYXpgJla9r3C
         ssDIC8sTB2ARLF2FbecqYIbJ311IqLHP6Ny2c4zj34ypPESbuHjOEHFyyYKUePgDBRj4
         fOtsem48exAzJe3OtUVFc8a4fbQS4SoWb5z72cxeZOok0lmJOl+7auDSEH6bthTV0RpZ
         bkhTGyihmEFWKkMBoOeUCCGxvjWD/22UIpCYWLKNMBGTvqzseexh5Er6XK6GZxQnr+QW
         zvIQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796121326; x=1796726126; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bpxrUHxhGqveAdH0uNZDIVtlc72IbqQ8V4pIgseg7rs=;
        b=CHzwYfvAA5jM926OybhTOMo+LEa7GawxnXAUmm73aTaDE5zCNZ2K4Ggg7f7i0v92Xi
         LLO8z6dwQNhGrHuX9apU2g7N8oY4Q5bk59jWKHc78eXIu4QPsu7IcPORdXUdq6EkYmIt
         +iBprBoI0G2m9lW66LqbRKrSO+jILqiTOtDZCNPhxs2Y+eyyESY/OIIMF7BkjMcooPRI
         eAgC3oc8AntCqEiGxxKy2GIRH0l3FTE9U5mUd98019jtvNfh4kFogXPffBjspLEHncTF
         2Mwpq+tTZYY8YZCCFafSvWquhcjSu4wAUC8hUm/2LNfn+agoqlEjdbxJCSk/q9Gb6b+U
         4FpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796121326; x=1796726126;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bpxrUHxhGqveAdH0uNZDIVtlc72IbqQ8V4pIgseg7rs=;
        b=BXOk9GQ2D04qcQMn900kGJuQeYuZx/f8NWSPcLU0eGc1cQKOGMJr2dL4aipPHqt35X
         IaQYoubfZXuuVu8DVPmkO+DetBKcNHmVdQndeYLEGtycUVbsP5Rs9cjshbey4ufTL8n9
         9d59GSvLmufjKyepnnO6qGAal6GRyyYluWuVKcKF6AGP+MWEM4+bF14BRr2ooMDD+1qj
         EaE0+2YoMaA951p2qzXTewA1DPzSJ/OELo6/xnvu2ELm+f7oP2LmxJPUwr1V/yDzwkzu
         0HiU4iRzXklSD8OCWi3aDeqYOauiXvdtpA9WqzLv6z25o1NcVVyhCioCDvhRziXb2yrB
         uxFw==
X-Forwarded-Encrypted: i=1; AL+hErFB2CbgHInczg9iZJtpoNGiGt4NzFoPjU8LAFjICXroYIAcwRaU//GXqGvEkQSMQSJGfFdEec7tEJ2vKWo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/LrFj/qItWEfP5rRnUaynaDkGCs29aB0FQMHnF40HBMfHZNyk8
	0Q88rbm/pIAQlLG2GsopCKO3O7JFsnFGsR/kGTAwD39AYEbKb6ORzFitJpGljdIGhLvVk0AIn9h
	IV0CIVoSSVduJakMwmP6N1nA1buoZ6GGhk4yB/9VEAwhB
X-Gm-Gg: AZFdTZcKHJZHKIL7PWCyBjLf+KcxQWMZOn2hqY57tywStVCpG9MtvuASic63/U5KHew
	EIoyjroCbLD7lLorWhPpLg4me69FHe+UHgjS3tz9solyLnv/ZOTdNkYBWSP2vRzqJ7D0ajUvD70
	8E2ylk/WVkQJDEqdLZFRnS2OPDCgi1IpUR76WW6yIj4TgfLptkuDZu+4EA9LLD3srObPvZq1o39
	nMt0lFzTHUwoivorPLEgoLhLklFDFOE8STzaUN6DW5IJNcluqSvG5a/wUtexc/2U4FmSBu89zqb
	H4jwbo9D78IDRBhE0JY5hGPcCpOsOVnm1tXik+NcNOf5V6ahAkIXZs+cb2VwxHLsNoZ/KT5ADh9
	jSKHRuS5y/dQ5mwrjaTqztu6gJfERaVNFm7D4
X-Received: by 2002:a05:620a:72c9:20b0:94a:8e4:ef1b with SMTP id
 af79cd13be357-94a08e4f9c9mr2595441085a.78.1796121325652; Tue, 01 Dec 2026
 02:35:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-binder-vma-lookup-v1-1-5e8b1150975b@google.com>
In-Reply-To: <20261201-binder-vma-lookup-v1-1-5e8b1150975b@google.com>
From: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
Date: Tue, 1 Dec 2026 12:35:13 +0200
X-Gm-Features: Aa3M54rzdZwBKZEjm822Q8dMUiVQTZJ3IVQI5LH-SSM-gEwv_xzKhsRjOAc6L0U
Message-ID: <CA+YDrKBuf-NmNFxvkJ9DrONsibVaQokkmoAxfANkH6tYjGAofg@mail.gmail.com>
Subject: Re: [PATCH] rust_binder: check VMA bounds before calling zap_vma_range()
To: Alice Ryhl <aliceryhl@google.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Carlos Llamas <cmllamas@google.com>, 
	FUJITA Tomonori <tomo@flapping.org>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Alice,

I applied your patch on top of Fujita's warn_on_once series and build-teste=
d
it for x86_64 with CONFIG_RUST=3Dy and CONFIG_DEBUG_VM=3Dy. It builds clean=
ly.
I also ran the rust_kernel_bug KUnit tests, and both subtests passed
(test_warn_on and test_warn_on_once).

I will send v4 for zap_vma_range() once both your patch and Fujita's series
land in linux-next.

Tested-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>

Thanks,
Ivan

=D0=B2=D1=82, 1 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 12:19, Alic=
e Ryhl <aliceryhl@google.com>:
>
> If userspace partially unmaps the tail of a binder VMA, the shrinker
> still finds the shortened VMA at `vma_addr` and passes an out-of-bounds
> `user_page_addr` to zap_vma_range().
>
> Currently this out-of-bounds operation leads to zap_vma_range() printing
> a warning and doing nothing. However, this warning has a TODO to replace
> it with a WARN_ONCE(), which must not be reachable from userspace.
> Another patch series has been posted [1] to fix this TODO, thus, check
> that the page falls within the vma before calling zap_vma_range().
>
> Note that Binder doesn't really support remapping or punching holes in
> its VMA, so we accept that pages in the VMA aren't reachable for removal
> by the shrinker when this occurs. But we must still ensure that it
> cannot be used to trigger a WARN_ON() or other bad behavior.
>
> Reported-by: FUJITA Tomonori <tomo@flapping.org>
> Closes: https://lore.kernel.org/r/20261201.110643.1613182710699989646.tom=
o@flapping.org
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/rust-for-linux/20261130230914.739923-1-tomo=
@flapping.org/ [1]
> Signed-off-by: Alice Ryhl <aliceryhl@google.com>
> ---
>  drivers/android/binder/page_range.rs | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/android/binder/page_range.rs b/drivers/android/binde=
r/page_range.rs
> index b0c797523bc2..422ceff7e887 100644
> --- a/drivers/android/binder/page_range.rs
> +++ b/drivers/android/binder/page_range.rs
> @@ -750,7 +750,9 @@ fn drop(self: Pin<&mut Self>) {
>
>      if let Some(vma) =3D check_vma(&vma_read, range_ptr) {
>          let user_page_addr =3D vma_addr + (page_index << PAGE_SHIFT);
> -        vma.zap_vma_range(user_page_addr, PAGE_SIZE);
> +        if user_page_addr < vma.end() {
> +            vma.zap_vma_range(user_page_addr, PAGE_SIZE);
> +        }
>      }
>
>      drop(vma_read);
>
> ---
> base-commit: 89f33682b2c34b12b3a7a549ba94a808f0c7c98d
> change-id: 20261201-binder-vma-lookup-ce9d22eb3dd6
>
> Best regards,
> --
> Alice Ryhl <aliceryhl@google.com>
>
