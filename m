Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796660941;
	b=StY6C7USMandxp/xHLe9PM6zs5hy19SWqMmeJ2JKk/4YV8nf1rSTWOc3BRtByCMgvNPK
	 ItCY7h0CftHrgNXHkMktdAMVuQzmmF1E/2o3q0HG5D+aBcUjBnoLAQWp20wlAJ1Rbdc6C
	 VaLRxNJ6NYsnT0k525c78Nb8fqQeLFGUPahAUnCXJmFbtyDg+w54346miFrTJTK6k6pNF
	 Yt8W0Rx6/mXNxQpItwQPtAgvw6AOiyLEQoQMzuTapot3urcon7Ey/AWNlOHFKKpyUvWkb
	 0T35+eBAICxSA7ae6Jafd2FqOwJ+UH1h9LfqU4LBcOrdEg9tl3URoUHLxe0r49Ec0gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Gk5o/OYa83FvDMNgG7T1Xd9Hc11gWrh1+NIpfqXg5co=;
	b=0lMGBlZb7YZqRlrHyofkCD9cDNgH7a/EChRmDfKaz72oficeBmVecx4XJdhHpiLYgSur
	 mS8okhYEYHE9FehP/Qb0iocdzmMpP3+2NqpdRb8MPalaXfAl/xbQ/JJhKJkmswlm9gKM6
	 Aclxa4Yq5iKpY6mJ5VXMBRRz/b6CxXTC7hHSg1hCgo1VTcijZP0nOT6FLMqhp+XaaUR+3
	 l4NIIX8+D3f0HHb6CdIa319sPVA8Lwi1PHBeKDJKvnxj1nlJ+1xYvdbId4NKwGk9s3ljh
	 l1qmrnrfZQtdQeIeWQ3hPefRIRCIkLjYjQ+M4rc9gF+i+BXBfje7i7qqYyTOeSrIOCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZzEGMEUO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FBF6606A336
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:29:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FBF6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZzEGMEUO
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3ae25dcbd81so29018821fa.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:29:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796660939; cv=none;
        d=google.com; s=arc-20260327;
        b=nu6y/s9LA4ZqwY2YTpD670UZBAMu4/u75lXuzQb58H5XuiGTT0l443n8jHfo2/36yE
         sJrEcXWNJG4gBfbigDok6NY+qBmaj8R2IKyFGBnsqPnyK8ovK7g0rpWXrXuCQ77RPBh2
         U+12T8SNs6lyQoltHI8j2+Ikq0pi01NG3Zp16zskDzKE+2AeLsucKXI3+0o+NCaJIkoR
         Hatm0cvapUs8ZTJvIsQxedwvmvzmTpvElxb+dj5qW53256fFYIteBaDVvVew75JAJYNw
         vJpvmzYHdpOkOsMjfHnGsH9fumu88rzxiZF5Mh5zagRbmVb27MXJVQk9BmyCdkxCUvTH
         jwwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Gk5o/OYa83FvDMNgG7T1Xd9Hc11gWrh1+NIpfqXg5co=;
        fh=w4v1LbUJ1BnZbISq6VxvJi6uRWIV+1YTfEOvGkH7D6Q=;
        b=HH84Hq2tYKbDnSkRTEa+VeSUuOxgzQn4NjAlYKF/prAJ7zOmS8MgCHVm5mmf+Jk0rD
         lz7IIb+Ahp71iVFsp5XbQ67bAeccoTtE2zgrDxocUgT8ybSj85BPo+JMCoBEbh67v6VO
         83Ddb5bjDVQgyiRBW30erZSWZFvEA8ZyhmqpC4d9CI/XagkfTQH0Ft3+mIWWgSNg1evB
         wnfeHFw4p3hVZmbbapZjGTjei4eFfkL6T3KRGesGZPlE3iG5Y803MQk+Tb3FRreDSY8z
         xDJoEA8guNwuOnEiRHEQg4byyKygzu2Ry4hftDdb6MvgAO1SJil3+gtzt3qbH1b5My2e
         cz4w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796660939; x=1797265739; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gk5o/OYa83FvDMNgG7T1Xd9Hc11gWrh1+NIpfqXg5co=;
        b=ZzEGMEUOXlB2o8q/dCEMv0x7nL5JrNuvTWBNRhxdkz+PQmcwa/IGOi3qW6GNT61Xc/
         CDH/14BJKYkhY5+noCR9d3EYN+IqztY3dnjhrhuiE5OwXbaiHs0qX5CChQiMUop5h0lL
         71BwypRvYurcuHVj1j51pyRA72/FvUsV6rLy857UIkfFE3Q9EYs7+Vp5kKWtqi6awC2o
         eDokRndDFRH3X9SpUQSJENdH8tkpdHYr8+sU1qW17B1+3rQr/dwzTGP9G8iJxZfNQXC6
         xrx1lj+Ci+hixo+oHTRzy13b7pXOR7oBSNMUYCRLZkeRvIeZuqlIkG1TMvx2fCGyGJEf
         zRVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660939; x=1797265739;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Gk5o/OYa83FvDMNgG7T1Xd9Hc11gWrh1+NIpfqXg5co=;
        b=oi8b5l8Gzcv+dK1nVI95CDDr4EElzlDBxaTIryR/EGmlhFvLg65F1OdN/Mh35yijVw
         s4ejsMiS60CYklBTswZCPAyFgkC4hN7VoA0aP/hoOhYd6yCI4Q/765hl9LKiMiD2HuTj
         7/ipYCX0yZ4efxgQegjNeg6OKmnU9pWQ2H/N/1bScBMsOSQnw4aFG32NpSfF6URrOQzf
         6mu7A4LdrnSN4USPnSkRBO/ED9F4+BF+Rz/PqWhDCi/vY5xMobUPznxwtVSzTugduBDy
         /y62emn0oYr6mtF+JCBl/CBmDdz924WVcO6fWxfSKcrYUhRklqmIvPbdYqIZmJb125A5
         J5Dg==
X-Forwarded-Encrypted: i=1; AL+hErHyHWz7hj9qJ3KEtzJBlPFOu/c/5hBICnXThQpfNOKjc/swEIO8/m4ysBHPdrqtQ2KnKFJiutKjXxF3KSU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgqNMFkRDky1+hsx28Y0F6f9iCN/Ykhwh+0XX9RpPlfEnGRbDd
	6/294iVlhPT6X9CFYuO5M++51+h3xsHkmVojabOLsPUqRCNsH1vM4SRrifzIOazL0nJ23jkXj3K
	tOKopriOwFvnlQm8BqKY6Hr4ay26+QJU=
X-Gm-Gg: AZFdTZctvsJhhkuKkAMhEKdjkGy6Yk8Hxn/Y1qc8xIyHEulcyVHeHiOBY4y4ZdT7Cdq
	xOrtTndqXJq+gqb9Vo+LrytQvT47cvzpfKJFIvTAl3QHuSPMu2pDWCUdRR/8qb7GB3pf7gKU5/c
	c9WqhQQGVwSmwp9yjkcWR/i4iQnoUfvglr+Rd4KDxh6OM0Z8TvPk3xePimQedg+yVb/hEUBUcNK
	mtIQfhb2xSbeI0UTnuJcpoTg+ICM5vd1pVP3fxPB4V3vKj/bz4zWZ+IbsADni9xe7QJPzfVv59d
	GRqr4Z9AtI5aaV+2VDxhFCIS57leHjRo1BM/u19Eq/DgzYTWk4zUli6GOkb0MFgw4p6vTR6B6t6
	MxAvPOi9q3B3e29x5nImq+H9R+SnURnQRGlE=
X-Received: by 2002:a05:651c:a152:b0:3a8:380c:9fb6 with SMTP id
 38308e7fff4ca-3b0044f8906mr25296781fa.28.1796660939263; Mon, 07 Dec 2026
 08:28:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109155743.83740-1-muchamadcoirulanwar@gmail.com>
 <d644f5de-42e4-481e-a2d6-799f5bd1fb3d@kernel.org> <CAO26r3TC6E=Fp41r+EkwCdxSj+Hf77Tj0qTOM9Vztg=D4F5Nfw@mail.gmail.com>
 <877eb91f-6116-4c25-b61b-5896e892b445@kernel.org>
In-Reply-To: <877eb91f-6116-4c25-b61b-5896e892b445@kernel.org>
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Date: Mon, 7 Dec 2026 23:28:47 +0700
X-Gm-Features: Aa3M54rk71W5JCA260aeQiQBd1oEeQKC9kEvUM7WWvgXlFOMagI6YqIiY_qth-s
Message-ID: <CAO26r3R2NtHBcc-m42XLvhxucXufDne=hd1mS_b8wNbh-=6+UQ@mail.gmail.com>
Subject: Re: [RFC PATCH v7 0/4] iio: position: add Rust driver for ams AS5600
To: Joshua Crofts <crofts@kernel.org>
Cc: Jonathan Cameron <jic23@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Igor Korotin <igor.korotin@linux.dev>, Danilo Krummrich <dakr@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Alice Ryhl <aliceryhl@google.com>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Mark Brown <broonie@kernel.org>, 
	Andi Shyti <andi.shyti@kernel.org>, Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org, 
	linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 4 Dec 2026 at 17:01, Joshua Crofts <crofts@kernel.org> wrote:
> >> How about adding entries to MAINTAINERS for the driver and for the abstraction?
> >> Would be good for you to get Cc'd on Rust related stuff for IIO.
> >
> > Hi Joshua,
> >
> > That sounds interesting, and I am available to maintain the Rust IIO
> > abstractions and the AS5600 driver, though I am not sure where to add
> > them in MAINTAINERS.
> >
> > What do the other IIO maintainers think? Maybe they could give some
> > guidance on whether these entries should go under the existing IIO entry
> > or a separate [RUST] section, and whether I should list myself as M: or
> > R:.
>
> For the bindings and Rust drivers I'd do something like (only a suggestion):
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 02015eaec312..9f4f09dff554 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -12983,6 +12983,12 @@ S:     Maintained
>  F:     Documentation/devicetree/bindings/iio/multiplexer/io-channel-mux.yaml
>  F:     drivers/iio/multiplexer/iio-mux.c
>
> +IIO RUST SUPPORT
> +M:     Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
> +S:     Maintained
> +F:     drivers/iio/*/*.rs
> +F:     rust/kernel/iio.rs
> +
>  IIO SCMI BASED DRIVER
>  M:     Jyoti Bhayana <jbhayana@google.com>
>  L:     linux-iio@vger.kernel.org
> @@ -13007,6 +13013,7 @@ F:      drivers/iio/
>  F:     drivers/staging/iio/
>  F:     include/dt-bindings/iio/
>  F:     include/linux/iio/
> +F:     rust/kernel/iio.rs
>  F:     tools/iio/
>
> Shame I don't know Rust, I'd offer to help with maintaining/reviewing this!


Thank you for your trust.
It is an honor for me, and also a great responsibility.
I'll update MAINTAINERS in v9.

Cheers,
Coirul

> Kind regards,
> Joshua Crofts
