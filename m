Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796296542;
	b=QxaLYK9BF2gGex5HiinEm9QLy4Brg7/2zaajO49Qi1SRrqa21b89DK1J8g9yky3wrXfh
	 wKG4vkECfHMeGJXVdQX3Wr0OI/glZ5b6sNWxD3h3ynrE9tVKmYX9b5N+dU8zizFGrliwl
	 ZWT8M+pOI+5vNaDi0csFp4I1S+TCkkE5jur3uXNyvTFiRUv6aCcxVe/VWIdl7JeHR5T9v
	 2CgIHNEG8HKSfpW208SxI3TBdiDV3F9flzi4NDNmsDuP6NTpScANYNmM8BSj8HNv1PW6s
	 KnY6XQmRcFxY2dh/VpRY7Hb/CMrYvMaFi8157kYNkWgRW7ZXnWgMm8Mc0XkMtOtf56g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YlEVzWB36HJRddkTzRxVTfBDkbbf83Gn8bYLKTW9YRU=;
	b=PLBQtZnST7tmA7VyRNydUqLpIU/up8uDOHOudoEKlu5o4WYKuVwTkI/Qdd5ALAkveEQi
	 nuk0kgXd6XrpNS393d62oitSqpz0z3Pflw/VKm/rwgczocyosKk64qY7hvf96ZJLYCOB4
	 bww23oHSCfCzzG1cdSa7bUZ15FjawmoYe9Vt47DduxRYwQVInsIUMYtPylxrggF2NLcym
	 2KrinKZZe8f0/LSG6ixpeP724HOesvGWV4vczUOeBm4epdpN2FxeCL/dW/ZVqKlQ5NpeI
	 E9u92eXXnxKWmUg/JHLz/sar4gUUwSorxBliTIW02HQrMbDB1bQH9j1vXf2lpEQpgFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pELKH6Zs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20A65606A68A
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 11:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20A65606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pELKH6Zs
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c0f0e04628so1232066e87.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 03:15:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796296540; cv=none;
        d=google.com; s=arc-20260327;
        b=lz2lBW9LwX2+xa7W365g1YbJ13kxsMITk2PhCIYIhkug9BCztC2A+aEsh5vpNrNoy5
         w29nRatmbi/wGS0pMu+iVA2SWkPPQLuxY7JpbByFZi5wvOW9Murb6ww07v+YOI9Fxkpt
         XToCGZDMNNYNJcpkdihY5xf8B1Zrx7Y+atIEOCaHA4cd9LW13oweeJ1pCsA1izcNncmL
         FFVUe72hUlp0P2Cbez2zxmx7srtt8LFH2oyLtAICtn3sjghjOJqOp8h5nIp1lqUOxww2
         oJJpXxIEyFlNgsKWYpEkW9TEZcyjcQTdGzNGF5wWbiDnjmAtLzUFIKKby3SmErR0Pw7w
         A8cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YlEVzWB36HJRddkTzRxVTfBDkbbf83Gn8bYLKTW9YRU=;
        fh=4YwBN3YcbQievlxXjlfduityex6vscSeUQ8B37F+l8Q=;
        b=bVc4zY7zL3/wv1WGvUFGxHV7EtwLrZeHPJsZlSCfOSd8oJB7EMvSCq2pLY3Jx4yCnz
         jVgUihQmiRYLgva54qlTF6wS+hE4LmMQgZjRVRLZgwwmolk9B+bzdsPU1g8u8xDPIAvu
         R13awIjCosHsC0gh2hfCjAyCgtHVWXH3sRBAS6OJIpiO8hlakdU/EEKbrMUEaaaDOtxa
         5j/vCO7JwAJekE5tei0AMydfqfLCOpktJexRMlBjrPYrlM5KLJvYpXyrm/VHaEl6+sR0
         hEDuxkEQd1LtNbGy7elFYJGftj1q4LATZzp2GIjj1lJtS4OIBDcZsvT0ZtRaFuhM7v65
         HKug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296540; x=1796901340; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YlEVzWB36HJRddkTzRxVTfBDkbbf83Gn8bYLKTW9YRU=;
        b=pELKH6ZsRLMaihk+znibkNsdCNC0umGqMYtLP7rDvsH3W//zGEtmxR6Z1k337MZ3iw
         9XcpNpuGoXlIql+K6p0RwqS4rmIIPis2UEX3pzAF7qYPKqk1e7Tq968d9e9PC37y9Hz7
         5dlmdxbb0TylbVHjljCp9DPb9uQrzfPiMzCwZndWhtGL9hYwYEc2MaGhTpRBQc0jzZB5
         xK56GTFf7VjEWfAkE0AhH1XS3Ha31PE9/t5PgSnYuuVy5cf8bn9qx1ZfJLcrK16mfFyb
         iNcwX19/feVX6tehR2Nqu3zpuitw3SSllQ31K5DCKX9aRE1V80VJC3cdN42a8uiQSALo
         Cfzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296540; x=1796901340;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YlEVzWB36HJRddkTzRxVTfBDkbbf83Gn8bYLKTW9YRU=;
        b=wLJBGqzXnt2LlApW7Hs1zN0kwR6KEtsgNAGKfzzVwsv0T2qmo7JVOlYguX+nvFwD8N
         EHdoYqHd2JdcA/qaq/NkL1qiSbwuYXLmzjr4l5wYBZ/nU0un7mC1R9RUUoBkGNgeHKzl
         Y1ck/N/NvK6GfZ7dcBiIC7KNA9GdRQ6dC/i51XyhSeC7dx3sGj3dWhwhnNz0H+4sxxeS
         6k5Oi+hH0T4I3chHjD8SWUo3pNTv80vZE0un0HFtPxBgrysFiPEOleCZMQ1stdEwWgxT
         XPj6gA2S/rLvhoM7FYyVHeBG4fusGOdHUVhq83RmDvVsNM85mrz881rdd6Yv8KEKgXCY
         3+0Q==
X-Forwarded-Encrypted: i=1; AL+hErFdQpjEJAywKyirQ1q0HXudp3Fe74YTP8+dVhlFCFHMdrjckrOl2EYUI9f+vu3VxOz8QIjsAUwmY7+OTak=@vger.kernel.org
X-Gm-Message-State: APuU4Z+NqF+PwsVKget4GwUFdcLqle2Qk0SFxY1QCagrvl619tnk9s8h
	4tqCXupu+ndaMHIlVGxOqOHqcHkym1NqDGwRV9Po9T1l/odm5XdOM9fPn52/Y5IyBSA1N/BSyXp
	T5vEXgfAQwP4XKnnOO/ShwMizSb0OReg=
X-Gm-Gg: AZFdTZdfnY4MiyTOYWGPPDrnGk0M4ZMNhRFT5josQ/DIy1m3pPTMSJQznYqZBU7eygl
	jy25S+jP0ruNUtRuaP+7YIUsBdiDA2E4KMPbSz6rjDyGMI4ft/lGe/FsVPZNkSEkTl2b3zYOu1j
	wic4ZVkSvCr4Ml1/PezSXiKGultcpThxTOsxcHZtyVu5S6WVpCwmH/OHcm4LjUvCy2wv2rSn4W6
	dvD5fTHrpDi+ItpVfBBgKNdsvsJLr1nonFLGxYOjfXZfH5NDTosPUGtVnrM6l0w0/oe5hQcNP3j
	b0ETRH0olbX6NVmOmg1Ul735YzoNJ3N8y3zM0MDpIfI+ffTkZJkZHHcNutJ5cMERej4gYPnosHX
	hbNcrM6mGWPAX7hrhUrheY0hpRpTQIboxBErf3NTMuGUPeOExfHcp8x4kPDVezk9mFh+6D0BRTK
	c0Pg6xik91eKzqd+2G/yhcaU/E6bY3ZsnBOQau0aEGs5c7FM9B+veFOwLG516WYFQJPX8RamxP8
	l0frcTT3Zre9S5cfJrkZC9wJ9jKfUElFfCVAUYN5QVlCMqPnvFNZ++i7uISqFZHptsxBl81
X-Received: by 2002:a05:6512:3d1e:b0:5c1:57b9:90b2 with SMTP id
 2adb3069b0e04-5c37b103562mr593420e87.1.1796296540287; Thu, 03 Dec 2026
 03:15:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260518130157.362555-1-stijn@linux-ipv6.be>
In-Reply-To: <20260518130157.362555-1-stijn@linux-ipv6.be>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 12:15:28 +0100
X-Gm-Features: Aa3M54o1BgW3b_SWqSKyFJUpP03mJhKGNsgUtnKcUFd0dpDwhy-HrkIq_CQMpT4
Message-ID: <CANiq72m8318m+hfAQYby-SpWRHfCK=Es-Mu=_n3PrvR-jTJ3bg@mail.gmail.com>
Subject: Re: [PATCH v2] rust: bindgen: disable GCC latent entropy plugin
To: stijn@linux-ipv6.be, Kees Cook <kees@kernel.org>, Emese Revfy <re.emese@gmail.com>, 
	"Jason A. Donenfeld" <Jason@zx2c4.com>, "Theodore Ts'o" <tytso@mit.edu>, Nathan Chancellor <nathan@kernel.org>, 
	Nicolas Schier <nsc@kernel.org>
Cc: ojeda@kernel.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
	Linux Crypto Mailing List <linux-crypto@vger.kernel.org>, 
	Linux Kbuild mailing list <linux-kbuild@vger.kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, May 18, 2026 at 3:02=E2=80=AFPM <stijn@linux-ipv6.be> wrote:
>
> When CONFIG_GCC_PLUGIN_LATENT_ENTROPY and CONFIG_RUST are enabled, rust
> bindgen fails due to latent_entropy being undeclared:
>
>   BINDGEN rust/bindings/bindings_generated.rs
> ./include/linux/random.h:24:39: error: use of undeclared identifier 'late=
nt_entropy'
> ./include/linux/random.h:24:62: error: use of undeclared identifier 'late=
nt_entropy'
> Unable to generate bindings: clang diagnosed error: ./include/linux/rando=
m.h:24:39: error: use of undeclared identifier 'latent_entropy'
> ./include/linux/random.h:24:62: error: use of undeclared identifier 'late=
nt_entropy'
>
> Fix this by adding DISABLE_LATENT_ENTROPY_PLUGIN to
> bindgen_extra_c_flags.
>
> Fixes: f1385dc670fe ("init/Kconfig: Only block on RANDSTRUCT for RUST")
> Signed-off-by: Stijn Tintel <stijn@linux-ipv6.be>

Applied to `rust-next` -- thanks!

    [ Made author match the Signed-off-by one. - Miguel ]

Some months have passed, and I didn't hear complaints (or anything,
really) about this one from the Cc's I did in v1. Taking a look again,
it seems like we can't really break something else with this, but I am
Cc'ing again here a few more folks just in case they don't want this.

Please shout if needed.

Cheers,
Miguel
