Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297912;
	b=MpA5Hh+lT9/qL6uAkQ9OYaKLldLLT4oYycoWD1aIz14PDCa5U/8y4s0A14LLKYBT27q3
	 H5j1/ltsNP8naujWdqy2rczCFsxcP/xdG0nkf/SEJM3gLA9RC8yYOKzqWJnVzJ41KoUff
	 +ak6xCH6GYjJGwM8LUsAx/k+IQx+tVpRnQumrYTvPqetcNhc5kus2wAA7oG4mz8y+iIwt
	 /LLDmlM2nRb5b8nz6K9+uPdavPph5+e00LNDS4LPIgD7APC851HllI1cObAelUa6fP9Da
	 CtWO6hlz+9LGz/sKwcal6d0a1Kapim/Lav7lbHG9mbvWjxfYiHxiCVE1B0NNdALVAeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5YJQZCLx3vVkRSPCDalFaTDVVS1NejbHNWpyQo90T7E=;
	b=oPENJSwKhouUgB15vO2yfRjQlBWCTuynrksXeVyC1u2MJJSgUiuaQtzUXa6bhj9mdtfP
	 81kGIXuW9fw/DElGM/q8O5ca8qsmQS4k1DHpxFH7r1uV+C5Xgs0ggAa417Zsr33wZR2zd
	 MqokH1S9o5M5Uu/zjfSiT2rEdlTQvkCa9izyUxAAo4v9Z1p0pqQ3d1PxV1XOaqeRnhP4f
	 fT4HYcqf8JcQU7/SaGE9jiUnPjZdpKw8ZN0ZE0f/SrAh0N5PTxWLCzvbgQ7huqNiP4g1+
	 Vy8aSnDvSuAsUkFzusmc0QBjJthS5QkPxf3IUSn1mEkaRTR1xSM7eKI8a2AMq/zUqWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jV2yF1kW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E20A8606A33B
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E20A8606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jV2yF1kW
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso1258275e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:25:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797297910; cv=none;
        d=google.com; s=arc-20260327;
        b=LpX7XNICJ3VqoodOb/s8H5m+s8cw2zyn/0PqLxX1fluqOZIJSxd0hiOdWqzQYl6ufb
         c0wDBDouoWbAgn2bBV9H48DoH+vL5+1yHz8tt9Kt/9ePsKQte4Z2+Q8ve1YRsGRf9LGq
         dtYWG+vHi09OMB9PrRvCmYm+V8Cw07MiW/LRC/aeTiWSo3KX6VnQEzTjHLZK1e39jiMi
         iUuBm/VcZ79b9lPz2rvkbLONppgjMgBsdAEvEHDbMe/hukqUcW7QpBxGVmaAan6vmERE
         zem2GWzNbHTPJAov7DKctnquPVnOG0sqq8DoJuv46RYgCA4ekS4dX8vyImhP1Dy63FFj
         mBnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5YJQZCLx3vVkRSPCDalFaTDVVS1NejbHNWpyQo90T7E=;
        fh=j3tMq6N/ylnDMK+U4Wrb2WwKrQUGQnjCYb0+8dSY4Ow=;
        b=Ru1Ndbuqc/HhZ+eiurYN/2pTiGkCFWBSyqPF1x0n+MbmdW6LGGQe9/pxVjB5DjIr5I
         CGyNlA1tpTuXU5JVvLhBC2p8sjzr9M+FUmnTgZJqrm1QUJKblZQDeuNk7ba5o34sVMbm
         3P24t1gXuUWowKEGjAhQoqpUjyoRsmlKSSHKOXm4k0LzWIiSvOOO+RSN797+D/s9xyg8
         Z4TpdVUFM7rAaxEitbqf8seHY7MKo/LHlOx2XrHx/51PIs7rImJItTrECZAMPqqQb/d5
         MdzeEHcxHEgS3v3d27h7xOtHryG2W5ZbjxTYJRCgn/0LfV07bXLpzfZkr2IM384Y5O4K
         jAZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797297910; x=1797902710; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5YJQZCLx3vVkRSPCDalFaTDVVS1NejbHNWpyQo90T7E=;
        b=jV2yF1kWcALE1C+726Xj030S4VAhmfwUsU0DwQONdAdk9K7WNkyD7blvxpeQXOC/bT
         dFElQL3RdVol3XPOamrqkrW6pQv73ytlOW59ryteP5uI1aip6GnQ15fmX5Ls92P+iK6L
         23JXFyct4JVimPqWZnq6yyPiLl4NFeWtRAI21CzaKAweOhvtaif3kAhJFfdQHGczI33o
         IhOuJfXKkqhR/tREYQNxrZV1kWId5t40qeXZL2LSrjpH5if4y8x27plYZuvDY5Z56qaX
         su+s6IhbweKVHwKqCPGdQ9m2GWLylj3ZP/COQOAJFHt1D5DUlmb7zi8jzSlXQxD3rvNR
         HG2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797297910; x=1797902710;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5YJQZCLx3vVkRSPCDalFaTDVVS1NejbHNWpyQo90T7E=;
        b=bsCFBqMDtqPc8FKrmRT1wMKrtU1O7UmUKYCWqbJ5HRgTWmROIKLT4Tdh+evSXuSgPk
         A0RfYrgENOTABTylarLDFtfwcgwrLTLxnV7+NlXGqwmkhyeVt1h3keB5jMV5N/AZYDcF
         lXz+l6TGPy/mhlQ62nDJv1VnK7AT/IgfjYpz9cPlu9dTbMoYcI5C/n6bFlvhegEd62Y0
         OC44OkyReYweWkDcxRliB1zCIHNj59alYqOnQAvShozeRaPp6hc2sW29kmIeOWaXkCQ7
         tEf4ItHG1UygvMrBc3gip8rj5e5XGIbw1Kwg2Cuhg8kANUkO5hFN8JbWBkl4Fmc4wqmR
         EczQ==
X-Forwarded-Encrypted: i=1; AL+hErGjmOahE2kUfy9SkB49siR1d/nmC2WMUmduKZKHg0OND2UcMyZVDNLnWsaZ4OZrRMEdQpGu+o9nd1/xfrM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/lO25Xbhby/jidHA4faY8DPb+c3jPhvKRUgMv5836OLE/ZWrYM
	vch61vIAeXx9qdc58wa514JWA+3mF3ThiB9wEZm/v08YC0Ct626vf5k4by72ISTN6ImViE16eEq
	X9n+8nWRdya3SMVt4K8gzj2D6Nl8uFNQ=
X-Gm-Gg: AZFdTZfD8Jg+l2fSVGI2pb5MrTHchQmj1YxVJhoNlbD1b4WKNgCNjuE7AL9XlGE1jUV
	TiHzK53qN4jcTqSaUngDCiFHuhxH7dSZapsVAfMbMPdRIFihOgRj1w/8oApuVeye8imGtoU6hO6
	uPgGh9ln9BigGg7pooy4Ajw5O9J+EWs4fbBld+Q3MxYC20kYW1W/VdcL5hqTeFQKUMrWIWnBz1o
	4WKCyzaoMGtkrOco2oKgCeYfPmMRUKtqx4EK2z0tH0wSV7LAYFxNP/SjdjLVeH91+A0xx75fz8w
	xOQbu4gKQYhGzWLahaDNqLTRHX3UqRXAmzmgeK/wiXzhmsrYRruL5YLRI/HKioTk+hgX2yfylHE
	FG9GznB8+f5rRQFDrxoTig0JC0QiFSjGrJs4bkDRZWxBJjBdLzH2oMQWNghereUVPiGdVPbY=
X-Received: by 2002:a05:600c:3e14:b0:4bc:67b9:d1f3 with SMTP id
 5b1f17b1804b1-4bd8c196b72mr6447675e9.6.1797297910085; Mon, 14 Dec 2026
 17:25:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-binder-batch3-2-functional-v1-20261212-v1-0-e9727a54c222@gmail.com>
 <20261212-binder-batch3-2-functional-v1-20261212-v1-2-e9727a54c222@gmail.com> <2026121400-askew-dreamt-3e19@gregkh>
In-Reply-To: <2026121400-askew-dreamt-3e19@gregkh>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Tue, 15 Dec 2026 09:24:57 +0800
X-Gm-Features: Aa3M54oat5mVrbWGU9fjdTDGSUuIg5wleG-Uk3_fWYLE6_vScqm_ut07-F26PYw
Message-ID: <CAGdLfDeiZL51wxVLg2j_pAH0mA6JokooVrOdSfOKt4j4N0u6Zg@mail.gmail.com>
Subject: Re: [PATCH 2/4] rust_binder: return EINVAL for failed ioctl argument copies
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
	Paul Moore <paul@paul-moore.com>, Wedson Almeida Filho <wedsonaf@gmail.com>, 
	Matt Gilbride <mattgilbride@google.com>, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> No blank line after Fixes: please.

I managed to make the same typo three times. I'll remove the extra
blank line in patches 2 through 4.

Thanks,
Shengqiang Zeng
