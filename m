Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796822769;
	b=ZTjswia5ljzusjv3bDzlf/B2if6NjY9mzYXng+v9XsUDpm44Bp5Wlhoc0+Hd45wHpUoq
	 MnKIibk4HVWJZVp/hQoDdMawXrsTF6/6+hH4E3ttUuCG5hjbWCSBlm8c5a9ldqe1lB2+M
	 eCeDV9/JsU96HFPU8y1OfmW7OmdhJlzbsUhPPWHp9meMzNjnoVlTtU/w1snG/ehdD9b4X
	 3gme5LLbeJrOSOZc5ZMqFhY4lsDuu2NJYkU8EDbBN53XHdvuxv4GdJn08Dh9uiTDaAGlC
	 E4qrkdbG7MGW/3LHMIZKNBsoKU6lx56/izkkaU6jGYtedHmdBiVCsc5IJGzzEwW4cpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=//hRdou+stHdzRg0mx4P61ya4W9rV+TQOux0kYXPcUY=;
	b=DlMQQGp/xPphMPOZhCrueLvUGpqrFx/nHekRMbrnqH3cU3xfkX+y0YfCzOdeppRdW21g
	 lw5vzpgcLC0mh7dcRsSz4TtNrknkcaOoQm6aAO241jg5HcwtAhydYxhCEKyvi4pXDhXyE
	 XdqRaxUoPkTq2h4YASHMesbQh4cWp+N+M1wtjPEEiV60uIOyDxHZ4H7djdX3GiqvuPTRA
	 sYigkbPL89jNanY43JgeRyFaWKHVWOsE98RNVhyjC00EjK+xupqtDBN7aoBCeznC1Q9F7
	 nHxrgS6It32+DvGOH+mWvC+pwKuzpF3j+CXVWohIq2GD03vdUwAaAZfnXe8IouVau3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cy9YZ/Fl";
	arc=fail smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5530606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5530606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cy9YZ/Fl
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c00c727a26so93802e87.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:26:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796822767; cv=none;
        d=google.com; s=arc-20260327;
        b=AyRhnU1D+lj5gLS7+yLwDQ0N1C/LqfwadVKPQL4Dm5UssmaHYhRVHfNVcVC67fJAS3
         DS70P8GuxY9dgezFJD/qCAmpISSG2g84c+QfmU59pYBUCVSITmhguf8wkDgK5AXQ7e1w
         rukMhl1VBHc6G3yFq1zXrxM5JYf1kXm82oceXtfzs7taPVt3Kx+G6iCkuyvMGkpTe3Pd
         Fed12zfD+9x4grK/wJYqupsYym6dNCsdT3TV2q2f4okxI7CyXrBrVaSEjdqIT5HFVLiE
         n7nh0wVUWeiHf49cPAmoh0TkvFcU157gjZaK91fHU/rCXsZo5GrD4YPwzpRRCPUODSLf
         nBlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=//hRdou+stHdzRg0mx4P61ya4W9rV+TQOux0kYXPcUY=;
        fh=/7RAQ7+VqRzvtwYtnToIgPwY4UO+9T6s62teZh+R1ZI=;
        b=iazlW43lojO67CuiPi+cQ/fuV5eqG8+tqkhILll7EUMpBWqbijDH1cgCNV4pZuEt2X
         ij1Ix2ROgQ3k5pG8vU7EXi4J+i0IjbiQkQdJUte2a7yrEIdzt2ALa1viVTjNKsttzUHz
         imVbwQ04GaMKX98k1LXDyJ/oB/QoXYdza6O25GcIa8X/fQLeRreT6vs9q1qIqANTawc9
         ahJc+qDKbnWeY6P7pxQFhUPsJQucWRa1aXSUVfnmKIgj5fOyUw76Mwtlo0q3xv0HK8vy
         APecIY8rgJ49Eo6V/rUmy6xrxRmcNimwseUEd/S7y4FG5YaXUlyOEW2Yr0Roz9ea8lc5
         nN/g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796822767; x=1797427567; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=//hRdou+stHdzRg0mx4P61ya4W9rV+TQOux0kYXPcUY=;
        b=cy9YZ/Fl19wVqOZHph3Dy9qJI6gMylc3v9wvdeaTh6OK17PThfCdgvGkuQcCPlTcps
         5CSklXW7CYtQJv71mojF6Byd4GXLGFd4YJVZCqs01KHJlgt+kqGATSHhjliNA8fsWYNW
         86vr79NFeQBRQ6y1RLsqbNb6KBWLeUeK/2/eNPFq/oZUZ5YjincsK4QAS7sKXGLhBDGp
         Ux7Dz/NAx9oF83wQFCkZuBMbki5NXpw3RUEdm1sKExO7Oek6oj0EixUqjnwuMNV5fe2i
         CodhB5Mq/HunDkevRw7QB75W20eB9rjHq5UYLqrQopogL4hSeIkBGjQQOlSLBo5XVtpn
         yLAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822767; x=1797427567;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=//hRdou+stHdzRg0mx4P61ya4W9rV+TQOux0kYXPcUY=;
        b=xIye3uXW0GgfS2coWst07R5BWfnde6z12N6kZcWEnZj8hwxGsCsjO0gybAiipHAWqT
         vqdeuTW1skqVPyrUAoTtpDm6QLJzoca4+GiJBdVfy97ai0EU5BSvOMe4Md3osxJ8Wd6U
         vwUbMyxRARyBgPxVPnlUDPlSBiaR5WsR6kSmnXIqyrDPYT9oJCzvikkGh7nMgAGh+bgp
         5h/FnmX1QMjhaKzlkcYZasEpYEoqClGyCc4A0G6NymNgFpoT7LCHN9zN1XLRW/m6xP9E
         SdCd0kXaYoOTupOQW5oH60Pi/8ou3Ku9HE1CIOQExizQlaZMUrDotlhhEZTZXpJ8rhqV
         su6A==
X-Forwarded-Encrypted: i=1; AL+hErHBleM6RYJNfoMpFEDqKcMUwt1fyhcjKjRuYPnh8Y6oxNCxkduS8snuy5tp50mCSfdM6zvalW5pRWbbEsg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBZ6IR2tCN1pKLNzEy7M55adMqcdDbjh+vma+ek+TUVk82lSMt
	pH827Vmo5QOwW0A0CPeJ14kSI2qHJnJuUMCc1djsgTAzVAmtCYYCHM3M2a1u3C9CZ3ERz8b7ElS
	6MJyvem6r6XQdxsmS/YstEBeLME0QwNs=
X-Gm-Gg: AZFdTZdQToM39/F2mmbPV22/TLECFJCay49LIIZItYkB3tV+pjTnDaMrxKUSjEv5Mhw
	hliuQ93E5GzvWpq6/eH4oR7rYMVyffi1SZZWxJ+uSO8hBUmL0JoFsE3LzPgR+xBfj5azQbM+oBp
	PC+1g/hogcSfjk7zZ8MgSTprkf12lJJGKPvjFvm94T9AV7HbAkXXGtcmez4NMcKlsJSygcNaXCZ
	GKw8rP+OZWt4wJ9MjoD2kgQoF/cLB+vP0FsvwsLnZxDFL2pn4Bbaej8FvAoeEGmU5ZjTsTfcXHc
	X6cJ36ZzvMBozG08Ju8Y4MKzQN3ypzsvWRwDKgkZ3uE/rw6yEa2EZ2+X5gwrsyAqyZnePZLUldA
	8CdRU20SKJ3xd1iduBSr4HVL2RhfJZXKzIBYP7rVusIG6NQlu7hiS7wF0e50ZsVmM15WA4Ikp2i
	tNZeESgzo2bhx4VzsBVtLhZkHbh2D06Gs32ycFBzHm9Akn64w1AddtqYFbpGQlBppzj4IBCMm4m
	B7iZfOLkI6QPfqTAojY9DEJV/iCrXJt/mK7A1paju/ciBRLZINIZY0cG8zJ8EAYr3mEVFi4
X-Received: by 2002:a05:6512:15a8:b0:5c3:a067:567e with SMTP id
 2adb3069b0e04-5c3b8592a65mr476230e87.5.1796822766864; Wed, 09 Dec 2026
 05:26:06 -0800 (PST)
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
 <CANiq72kLjbotSDAnhKvp1a9jLnBoQVbPd49hjwbciHFikj_04Q@mail.gmail.com>
In-Reply-To: <CANiq72kLjbotSDAnhKvp1a9jLnBoQVbPd49hjwbciHFikj_04Q@mail.gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Wed, 9 Dec 2026 14:25:54 +0100
X-Gm-Features: Aa3M54qo62-PU3xcNLhbC4QKlx-JHu3gjpbIxUw9k3ItzxdHLIBVXFyChBp3TDU
Message-ID: <CANiq72==1qVCFWhjBuNUp6jG5U2Z=M8ekL2XR5trO7h50hF0JA@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] rust: const_eval: add `#[const_only]` attribute
To: Gary Guo <gary@garyguo.net>, Greg KH <gregkh@linuxfoundation.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Johan Hovold <johan@kernel.org>
Cc: Eliot Courtney <ecourtney@nvidia.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 2:21=E2=80=AFPM Miguel Ojeda
<miguel.ojeda.sandonis@gmail.com> wrote:
>
> On Thu, Dec 3, 2026 at 7:25=E2=80=AFPM Gary Guo <gary@garyguo.net> wrote:
> >
> > diff --git a/rust/kernel/device_id.rs b/rust/kernel/device_id.rs
> > index f0b9cb84e58e..126be49d9ecb 100644
> > --- a/rust/kernel/device_id.rs
> > +++ b/rust/kernel/device_id.rs
> > @@ -10,6 +10,8 @@
> >      mem::MaybeUninit, //
> >  };
> >
> > +use crate::const_eval::const_only;
> > +
> >  /// Marker trait to indicate a Rust device ID type represents a corres=
ponding C device ID type.
> >  ///
> >  /// This is meant to be implemented by buses/subsystems so that they c=
an use [`IdTable`] to
> > @@ -108,6 +110,7 @@ impl<T: RawDeviceId + RawDeviceIdIndex, U: 'static,=
 const N: usize> IdArray<T, U
> >      /// Creates a new instance of the array.
> >      ///
> >      /// The contents are derived from the given identifiers and contex=
t information.
> > +    #[const_only]
> >      pub const fn new(ids: [(T, &'static U); N]) -> Self {
> >          let mut raw_ids =3D [const { MaybeUninit::<T::RawType>::uninit=
() }; N];
> >
> > @@ -144,6 +147,7 @@ impl<T: RawDeviceId, const N: usize> IdArray<T, (),=
 N> {
> >      ///
> >      /// The contents are derived from the given identifiers and contex=
t information.
> >      /// If the device implements [`RawDeviceIdIndex`], consider using =
[`IdArray::new`] instead.
> > +    #[const_only]
> >      pub const fn new_without_index(ids: [T; N]) -> Self {
> >          // SAFETY: `T` is layout-wise compatible with `T::RawType`, so=
 is the array of them.
> >          let raw_ids: [MaybeUninit<T::RawType>; N] =3D unsafe { crate::=
mem::transmute(ids) };
>
> Greg/Rafael/Danilo/Johan: could you please give a quick Acked-by for
> the diff chunk above? It is straightforward: it restricts the
> functions to not be called at runtime, i.e. they are only expected to
> be called from a const context.
>
> Or we could move the example to a separate patch, which may be clearer an=
yway.
>
> Thanks!

I didn't realize they were not Cc'd from the patch -- done now.

Cheers,
Miguel
