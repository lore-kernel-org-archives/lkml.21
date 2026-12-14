Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797253618;
	b=LLv1fql2ASh3PFtuLbT6m6uq8QA5FE6PVCGGN6QLrvbGoxLkbvnFWlguIhVN6D/m2OXL
	 jgiun1JDdQFQYTa2DqwhstYIhCpbW/87gaHJ+qwi4mCcdOn2x/EUB///xI38DWZwN5Lqs
	 Oe2y101+fvl+/c35Wniq9ttQd4EdbhGGSStzvRHu+swN2qReapyLqRQh0NVUNZ8a+X8eo
	 sMtTWiqtSGnAOaIja/qGsGTwjTVEze4X650DsRXqmXk51BhTRseb3YjU8oLziQNTc8Q0d
	 Mca5zcpxxCZ2K36vJmjcpyMgblgrXeKlJie7GRwKcre/jZdFipnvDjH0pZyww8pldRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=R/kGWkXt8JEvO+G0PQrb96KQyYVPbAqTDWTZO/Q11PY=;
	b=422E8d1Urwiy2xQow3NA2K9/2CXisLXtbEp1XLPP49G8XcnAftamRZ4FmRAz1uDTmRV2
	 aIYLaqBodPiEAG7n7d2oSoZnbae75t5y+Zcrt7YX/RooP86JQJ47EKAQJlKnZQMFhS6Lm
	 zPLDPTvVo6SfQbaXqcbsfyHsYXn24WM/1fHhI5Rzl03i07hCcQmv/eyBsias6QJSDmybZ
	 F18ndAkHh2Z1HWcnDggGCfM5U6/dRlSKHnukikxk//ef8x3dIXyYjsZds8sGfC/zxOb8+
	 QWxy/29cxbmkvNLQrw4pCsbtXzC6I1UhgmFbrksxhCWLCBtGOVGY4y98wVhT58qLf4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Txbcx/bL";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0107606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:06:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0107606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Txbcx/bL
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b02bf2d335so2709731fa.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:06:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797253616; cv=none;
        d=google.com; s=arc-20260327;
        b=cYEBQ4Muig2gzY5zfIL/ERq6SWpoAUqmiTQG0FDgfydnApUhvyMYLrqn5sBRIi+PcF
         3MO/ZCxfNm6VcjYbnVUhB9cKbFLTOb07Ef9qcd5A2eLthDt3xDBFib5sxdc8NqUdfAaL
         cdXBiBreTIBe8OkFFaDtOEfY6U5pcbMri4NZItXvc1m9W+62B3xXxSFppm3PqMAWPbKk
         cGZ28zzxD82f9XoORmeBFtWJoiAz3qMdaUPILrLSLTsKiQ2+s1vm+f5Z0h5dHJpru3pL
         HlpU+TiIyEX6D8lKA5Oiz/orbtetup9XB0UbQ2E3EB+iiLktdz4WcS8iWRtacGKLRKMw
         C7HQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=R/kGWkXt8JEvO+G0PQrb96KQyYVPbAqTDWTZO/Q11PY=;
        fh=/LXWyJ1DtewrQyf+oecQ/DRE3zt4pZDbng1SWFFUo7U=;
        b=LWgKg7fwJsh4WvqQmPK83Bb5GFwTKgUENiPnkO3dHD0Mah0k0Bb7WgyVd+Lc9/gSlS
         RS7+a+TK2sNMbNF2J6bpwxVxD22YTP9qP+KN3KJkUZjmE2WZg11tQyHNmotRYR4wpZGV
         Zw8lA4Jlc4soecy53Y3bvfgrCXXMlkbJxTiPBKOyvtBAzT41ma8kgtP4xRr++cMQKzcG
         v8m5KmUybpyWyVXIApYVFFqvrqgdB31de2dIVkL6WOMEd8dNkkEe86EzJecKSeMQlm32
         aTZWkqdGzLAxlhSPIHCXttf7RINkgRjlift4I/R42sCEj11YQs0RtuPjbmXlYWQAFFbQ
         6oZw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253616; x=1797858416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R/kGWkXt8JEvO+G0PQrb96KQyYVPbAqTDWTZO/Q11PY=;
        b=Txbcx/bLPZ6TkADTieYmaxvfUoM6UDc3k4pSSV/Z8of5cpyZ49gf7Qzkgu7d/wlksK
         xNfd88aLFeqId44O5bWSGoABf/4M557B2c1h7w7+TXDqVvE3wiW9zMPy1IUXt3Vlk5nG
         lONyMsIaHR6PEtitRiC7PUborMavj9ark90m2X4oPy0fPINcMMGC1SlxdtfXhealaEjv
         PX4z3yOk6megwfoNtOJy1wcfakRu77q/0cb3L7w24fZp9kIFpn6G6LVVdP9VFq9G12Jm
         1yTRdfUhQw3H99ac24gHM2tksKh74JcyLlAPGbijogztyBh9KZ9UnkS/dmDtf8KV9qhO
         pz9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253616; x=1797858416;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R/kGWkXt8JEvO+G0PQrb96KQyYVPbAqTDWTZO/Q11PY=;
        b=L0OQ5Flx3mvGFTKM3ifh2JxTwCngrWoGCuvHsB4hoijjTeyGfSVRd50WPH5XAlAG6Q
         8d0XiUPI2fzd2TgXAFc5h6XtSGlY7I4mUPBqVtSELwvuqT+anAYPb+HdVw2Grm2xkfoc
         ZK/y4zTUQPJHvG8npg5Et3CjtGwPQC7u+V2bWPbtoiwj4wFft9QX0AqPyqlopYyYHWTy
         IhMiipM3axZyi5TdrkDSHJLv3Ux56FOxCagqh8lR6eah9LvUiFIU7BKejjiwFV49RFcf
         hnBh+clDoALtFRIfkPRoaRRMcnQeSELKgR4fCjf1h4Cq4HZb20suK+HqXUj+joRUIoyR
         c0nw==
X-Forwarded-Encrypted: i=1; AL+hErHmeYwA/HfXqsLIjGryfuoWDrcuyTaugDq55I0j9VfXR9VvBFzPVWznKhQpz3zc2SZrP7BnpMHd3df/y2A=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5JdF6RMXVeOB7cozNIIlNZ1PsaatnzgLHi9Rd2uQCj6G+ikty
	ksFkwwsy+FCjmeu5yhrnzZkfiuYCs7Gy+X1pohXXOMIfEu1v7xZlEEbLlYsfWeltqWMOqwGOp+a
	drqAQrFO6Z/vNRMd6OAbotWk4aKDddYU=
X-Gm-Gg: AZFdTZeeUFESK953QoCcxexzAsIbN1Xi5Z+4uhrYYI+WYIFW3Rzw3jnyEstr9JMOyKI
	6YaCgVVMIUwaxazDFESzdkSepC+rQdGL1XAbD7aWYo8/Q7p2/S08mW8W9u5IETLw+3zhrD5QCCo
	8c5U3iGrijuDZylOr3PRiCrK6PsoX8uGj6hBVjVEOfbIyE6Mc8ec6kCXTkjvSZhZx4xqunt6GOh
	nlXrF0A/aB+To1cJXi7ozWWi9k2+N5n6z4jBhtKNoFCEKjxDmmo6pLaCsjFxILtn90vRtF9xezq
	idcduIilg5+BK4kqcP5zJ5KOb2f24Kd/AeqAKCaFhgTUfdf97qrlISpMBsjor+rhK+KyaDJljGu
	4w+4PVmD5NG2ONeApOW418O8K2X3M8kX1NWePUxBjSVYu4XVH0GGORhk0O8IsfBl8K3UMXoIP23
	ep+0rR2NMRr8tVvo6gIUcW6onfWXxS903kICEGckKhsk9U/0vNRlzuvog1kGaNnx3f5K6FVEg5/
	5X+ykd5xERQsUL1xCicLX0aheVZgxyy51yGNZMQ9ajUsu+sNRUSnyEj3isClYG2EYUntqQ=
X-Received: by 2002:ac2:5683:0:b0:5bf:fab6:c41a with SMTP id
 2adb3069b0e04-5c512658ee2mr1866319e87.3.1797253615764; Mon, 14 Dec 2026
 05:06:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260916-docs-rust-num-integer-sealing-safety-v3-1-00f950426c85@younes.io>
In-Reply-To: <20260916-docs-rust-num-integer-sealing-safety-v3-1-00f950426c85@younes.io>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 14 Dec 2026 14:06:44 +0100
X-Gm-Features: Aa3M54oXl1JH3CR0YUmJ6B20J2nUPEJloAje_Ld8YqW3v4E-nbDh7EN_Q9x6WGU
Message-ID: <CANiq72=h8_eehKzvbH84DgMjWxiHPTPudWZZOLEzB5Jt3Div8w@mail.gmail.com>
Subject: Re: [PATCH v3] rust: num: document why Integer is sealed
To: git@younes.io
Cc: Alexandre Courbot <acourbot@nvidia.com>, Yury Norov <yury.norov@gmail.com>, 
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Sep 16, 2026 at 5:10=E2=80=AFPM Younes Akhouayri via B4 Relay
<devnull+git.younes.io@kernel.org> wrote:
>
> From: Younes Akhouayri <git@younes.io>
>
> Bounded relies on Integer implementations to provide primitive integer
> semantics when justifying unchecked operations.
>
> Explain why Integer is sealed next to its private supertrait. Document
> the dependency inside fits_within, so callers can rely on its result
> without repeating that explanation. Mention sealing in safety comments
> that directly rely on integer metadata, shifts or conversions.
>
> Suggested-by: Miguel Ojeda <ojeda@kernel.org>
> Suggested-by: Gary Guo <gary@garyguo.net>
> Suggested-by: Alexandre Courbot <acourbot@nvidia.com>
> Link: https://lore.kernel.org/all/CANiq72m8kycbfQ1teyne-OtB5d5TsUcX_WW0FC=
kWB3Ayyg-qWw@mail.gmail.com/
> Link: https://lore.kernel.org/all/DL88SQWYU15W.2CVZB5NVSSJGK@garyguo.net/
> Link: https://lore.kernel.org/all/CANiq72kx-YPPEruOFdu-Dp7GX+8=3DEt6svG+s=
QtqEmmF7kpnVyQ@mail.gmail.com/
> Link: https://lore.kernel.org/all/DLDSZ09SM8HI.3PHPYGLV2YZBX@nvidia.com/
> Signed-off-by: Younes Akhouayri <git@younes.io>

Applied to `rust-next` -- thanks everyone!

    [ Dropped the mentions of the seal in the `SAFETY` comments as suggeste=
d
      by Alexandre. Moved the comment above the trait so that `rustfmt`
      keeps formatting it. Reworded accordingly. - Miguel ]

I also took Alexandre's Acked-by -- I asked him privately to confirm
just in case (thanks for the quick reply!).

Cheers,
Miguel
