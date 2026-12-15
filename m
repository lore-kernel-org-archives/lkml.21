Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797302086;
	b=Nl5tpdgSL//abeGXGRApX7nL9+mu2IHwHiNkQ9FzFzKCDvkKNU8UAiwuNJY+w+MUkJgB
	 5rV4QK/uVwYjSZjy4eIDlagfqhxDuY3tBf7pwTlgWtc4Ozvpis9DR2yMyNL4AnCNFwuK/
	 biS7LKF0OnSjYZT9kRdvZiRl2eM62hCKN8TV5hkBCejcfr5Gg/SrRJrzeGIte789uUDfq
	 m33C4G4tMyPABnzaCnWjmF79yAj+1P55BAEnGTUcikjAcpkMbhwo5N/GuB0dwlJ2I3GF1
	 vdV05BoczpKOSZw+Mh8h3bDk89DdCaHVeVLFajQ8ST3RMFDMg3pGWcIDxsdbeHKHa1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=10uKqiGb16mZNr8mEMJ3jEZLC8cVOYahVEz8mnbU7iE=;
	b=mbkpNylhPNNaySS+p2psSmdOtikwpWEKRSzjHIohP8GVZB9IX8PtldG5vEPapOlpNrC/
	 lP1YqCfXyEK8iXlCXQikSuhsp1fP8mRUChCsnXUXyxX5G+/pkHvOwMXWp8mULyO4NtVFo
	 vtRz3Q9YFsHGf56WjtSGzWMGLuomC7+rgRV2YW3wYhRnjmwbfk7m4wN5/jjERWVw0Lz7F
	 i4u/vevQva6c66Lsyn6mOHk7c7WPE1TMS+AodevH+UHMyBmgEJW47El3lpdHxM5RWo9qm
	 BYLeo8BtQxnSHeEtbUciaWz5+1KhnLHvjW9pVx46rtJg/9DYgiG2kbP8MRPLw6Q5kCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HnuX5tZS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47AA0606A32D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:34:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47AA0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HnuX5tZS
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3b02b618e6cso417921fa.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:34:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797302084; cv=none;
        d=google.com; s=arc-20260327;
        b=ILivTlroJ9AGhwnjXbez6r5qqbcgWxFvWZO0m2GK4hsgJKof+twqrCiVvJGnjwA1Nv
         73qtuTO2MjjtR1nc4sKX2kFrODPmdGD42QlXmb7O1yH9kuWzhY4D7SQjV0TwwQiDsjaY
         syF7QGtO0ZOXb2yhSpXVOFfDmfbumjmkm+zhxKoQGGQt4geLBeV/BwVGuOnL+CEo9rtw
         quPsMGIlIUAaciiNY0+neC33ovMGwAeLgrtV88Gi+8gqj+0tJSvbvoHgOxU6XcfasfWd
         Vde1+719y4C5lal7NP8jWiVj4SB9iykjx8+WiDNQraS3OoahptxAgDow1pU6nIU3WjFt
         pZlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=10uKqiGb16mZNr8mEMJ3jEZLC8cVOYahVEz8mnbU7iE=;
        fh=VgmotqEfaGCwAa+70TopZxQQRUqA1eiui7pTe/EXCaY=;
        b=ExaxIN1WLwnj7IGhpsc4vpqFizqa9/RhZaWd/xY2dM3JSUM/+UFZAJBWZJG7DYeNHa
         TmiYyvvk054xZSCL8MLWTte1So1vX6jTvfPrY6Pt+GpufvmRGhCIipUoshuLheDFlG6F
         8MSDHxppt4LpaqbiXl5dlMNED1+O3yObqz8iKLC1rrz90dm6x5fsajk752TiEAQ+r2dC
         QFBVdaJPx9Si9mND05htCyDfT0AVA/+17OSnniPSt4dv6afN5jXie0jNlIRBUVnvK733
         B6dpgkNgtblIjOwhfPM4WMc/hbK9YqFyYwC6biotAWUvlC7ZjD2y7wrLgXDFe/IGTnGm
         abcg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797302084; x=1797906884; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=10uKqiGb16mZNr8mEMJ3jEZLC8cVOYahVEz8mnbU7iE=;
        b=HnuX5tZSPyseg41Lxi9mtD80oOp6PaJLTPN0RE0Yq8oWDdENlr3WaQikMRxwDzyfhU
         l82U5n3g7qKUX69lZP6SDsa/97F22whFL/aFr5RxoPI/ltE9XoiE2dvgA8tytVfU3rvl
         3QqdMeZjro7MlMm7KDsBV30N+4qbbJkb3/o+vyMUqa9XJnlFPamAwrG6jjAbHQErOLcX
         JFBPyCI3cunyjCQ5s58URNTdh8CjBFoauVdWsetu0OmT8lfSoMx3aEhEydFChPh+As2r
         hYiKmUh6KKyxGM5BlnH2ofVEH/5F1kjMTwdsM8PauZ7z5svgdF2LMc+pweUNjg34L7pX
         b3OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797302084; x=1797906884;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=10uKqiGb16mZNr8mEMJ3jEZLC8cVOYahVEz8mnbU7iE=;
        b=tRSMus7rQE3EMwaB0ESgLfgCUIHFA9aUUjpgk7xKgWQn2D02wDN2atmiFso2orqqCy
         +W0INXcxlsfWhcUksfXfRGXJg+mh8ZceoeAdl+6UlqK+90DuanrtMGGEjAHvsbKQA+tQ
         7sN0+5mTYC9gltSxQ39w++mDufTPYrGIAqP6gdJRi6s6eJwPb3qAgOytjG1Mv3uA044a
         NmOE4ieqPydUdpvvFKwYZ0IzD1Li7jhFqb7fvHCxIQVMZGZYLkRhvUKiCEIc0dmkmdJV
         6lCXLxA+VQD9KfxguD2uLQ+xhAKOgSDUIxA1LnqGLcKv87BMbs+VWs+qHuHDilo4FPxw
         3cGg==
X-Forwarded-Encrypted: i=1; AL+hErFzgVqx5bF6tcGelajT1eHqqI72I7cUWAXcuVx/mognEzo2vRI9Bu5582PyNWWghH1nAWmUgPoL707u+7Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uETU9Ihtm5J50e4g2aEr9xkAaYLO9+O8s9bFLsYkLUu5qrchgRj
	vTPVGfW8P7U6z12zSGsE05NdwobO3Q/z86Z/BY1k2YItTKJvwbiseAiu0JTI5stiPIf3vx7/WeS
	9Vv4w+tT/pwYTFwgIdnrlfsSTmDoASrM=
X-Gm-Gg: AZFdTZcDEXqo0FQteyLLaZ83rLo+yiBpjT7bycC5rscWPgoAitnMbHDotRdPD7YRpHM
	MSVm29WdcYpmnaFFqPPbg9xXssJnP4FpqcitRbC49RQCL2jUu5ifYZrUPV187WUp1fVP5EFVkTL
	zu6JEifa3IHEUoHilZt+Vd+XJ7pBsTQWINGrEs+pg9meTizaO6W8ftFpNFKuhZ+SbeEKlVXPTln
	MXAtZMZKjpYZpRv9QOmE7pMBVBO0Zzkt3pl//lhZO/y3ZBJx0UnI7X45QpqO/ZiE0XXl1Uj+PH3
	Y4GDWADqh9YMANv1TEjcpHvlfKvUr8n42jiB5M0kLfpqu6lANLUOIlrvYA6pWCLB5yN7X4pCScy
	edZyKdl6YAiw+8TFksWbjoj+noN74hCAp1VHX6hmJfjDBsWs3m/8KS1y1IAV6bAPbUcxjjmElME
	jh9HxIhjEyQT/+mQnryPfOisrDC84DaeXHYjuD+mVPyoBoS6KVyzZ9Mzy+UjAA7dumlDDfH8Zcy
	a4bEafbSaTuM19lVkhAzXBweHz6ithJKE7humACIhOAj10+XFR7ilIgzTnwZ/XrUTYFd6X8
X-Received: by 2002:a05:6512:2382:b0:5c5:1bdc:eb52 with SMTP id
 2adb3069b0e04-5c53e903abdmr306930e87.2.1797302084195; Mon, 14 Dec 2026
 18:34:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213001621.353-1-kylesonfon@gmail.com> <8f21e385-6aef-4177-8020-e69844b992f1@lunn.ch>
 <CAH5fLgh4KLsRCXBZmgQbfbuJtStThjVDag3fFyi6oLOProrF3w@mail.gmail.com> <c9a97ce7-3ac4-4674-9323-258bf17bfbf5@lunn.ch>
In-Reply-To: <c9a97ce7-3ac4-4674-9323-258bf17bfbf5@lunn.ch>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 15 Dec 2026 03:34:30 +0100
X-Gm-Features: Aa3M54ojn-WOcZRjBOwfv12F6AK7gpAafjMJygjvPo2Dg3kjU6nlxqW7oycv924
Message-ID: <CANiq72kTWC-NJ1p3_kUZ6j_dau0BLmvrzymHes_NqtKDyHgEng@mail.gmail.com>
Subject: Re: [PATCH net-next] rust: net: phy: mark trivial C wrappers as inline
To: Andrew Lunn <andrew@lunn.ch>
Cc: Alice Ryhl <aliceryhl@google.com>, Kyle Stanfield <kylesonfon@gmail.com>, 
	FUJITA Tomonori <fujita.tomonori@gmail.com>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Miguel Ojeda <ojeda@kernel.org>, netdev@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	Trevor Gross <tmgross@umich.edu>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 3:02=E2=80=AFAM Andrew Lunn <andrew@lunn.ch> wrote:
>
> From what you are saying, the using compilation unit can see into the
> provider compilation unit, see that the function is inline, and so
> inlines it in the user compilation unit? The linker is not involved.

Yeah, the Rust compiler generates something on the fly (the metadata,
in the form of `.rmeta` files) that you could think of as the
equivalent of "C headers", and some things are kept there (e.g. the
bodies of `#[inline]` functions) so that they can be inlined into
other translation units later on.

Cheers,
Miguel
