Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362788;
	b=QI71pGmyYttu4T7TgBpdlm7sxKfC2tvZ6firJ0ia4qhXoaw8o8OV4RAJef9B198y6fQd
	 OaUd4UsUc8PVl+BZ2kJMUk7HtNUJIgfx+Eq/8Khp5lIcvN/UVZLum0xsYBiZbxAy2LKEB
	 yBNAh11F7oZZapBIiVUsLWIqZ44YFCwjLVEypGVEvJ46p9y3nJwqf46pPCKICZ2HjkRK7
	 Kj4+Prf5ZDGSKLIR+BzA8XaGKh2JY52FG31SAYk/RU4NJYyk+btaKkcnSpAlTwDyP3Gw8
	 UztJK1Lz0Rk1Dtd2AxTeMRi4oVEOjGW0Sa+4TRdOQthA44Cttefi0ITK864ICss24dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362788;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=csGarvIfQkjqhEDDC+/Kf+8lR3MaKVNzC8E3qcEuT8Q=;
	b=Oh5Qnwa+s+yJlD7nstbHFs+ri2lDnVofnsOsxU1DIY8qUMq3PWlBqqlmN5+a1Xr3qwmO
	 mYBJk8xmwXAt4UQ+I3nSGWkUfpVnClNVkdBJEzJRpJe3wEQn+G7OLoMXF/YSYtLRGuaFL
	 W10jVpzoE+xLBXWtsKQS2GlXATamO/+1G/Lqe2U0o16+MrBVEtd4T4bVfCa1dFIFKvNVJ
	 fHq3xjLNPSa2iKH79JatbE3646wLghjN4juKNW/OKLprsy3g4Wn5twmIYUA5AXVG9CE2W
	 P9ll/eGxwiVpMIesfBPvaoAvYk8Njfu/wA//10YphgAE/C7En4xKm9nzzCIEHeEwh7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYvObiHY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2752E606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:26:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYvObiHY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFB6D1F01564
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:26:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362787;
	bh=csGarvIfQkjqhEDDC+/Kf+8lR3MaKVNzC8E3qcEuT8Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=eYvObiHYb99K25jTKgYnPzARDouuuiA1CnSXcilqBIO2lTmKWsJU+JrvdRD3hsVB0
	 9B+ZGnV0hZAPldXgXf+g4D+SO9Vpx1PCiztsDcbJrzXBZwNH9sGkYx/j21MWpy0KBJ
	 AbF4sTdBDX4W0ujkP+8Ne5bpDSWyQbvnLq+5pYgvFYtqkg/J17CcZiI5RqoG22482R
	 HASLYfxg5rEk7QNNl2XUFZPq3b7nqVam14C5n0K6BcHZWHfKuwh20wzZqbjh58GSLL
	 v0fsB4q+LzGNs+gSg3DtgmfFffqOVZRG5y2e2Uf/CDCFJHrSrihg8lbNcfHnG1r04q
	 tTRpvDcljYF0Q==
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1e8so1481524a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:26:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFqvubbQkEjCGRMNEfk64RJBOHGQ583oMQon+vT3voOjXlxvchsIZ7NQokdySi68VdATZlwFIH8XTauBiY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEVPWMfcR75F1wBGs+PEOfSBgoX2NYBcWq798o7YlIiwCr9bjE
	UjWFIZ+RN2i1LfITyXtyWqYQBKElTaflwXWPY+q2VYyVKwLP7LB9JJWgUBhmQCUVvIGj7yw7FYe
	pOpLpajol+xZsc5PNyURDzFu6ISIfkn8=
X-Received: by 2002:a17:907:8e98:b0:c56:61d6:f8ab with SMTP id
 a640c23a62f3a-c566e5ba2c3mr46753566b.43.1797362786763; Tue, 15 Dec 2026
 11:26:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
In-Reply-To: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 15 Dec 2026 11:26:13 -0800
X-Gmail-Original-Message-ID: <CAO9r8zP77ff9HRTCQw=n-Va=VhVK+2HsMGA=ZZ8-MeWN-tvsFw@mail.gmail.com>
X-Gm-Features: Aa3M54pXb5C0vMde7S0vzFoTkZFw6bh4_SbvpQ4JQrYfcIEKEiaGY00a7VrtbW4
Message-ID: <CAO9r8zP77ff9HRTCQw=n-Va=VhVK+2HsMGA=ZZ8-MeWN-tvsFw@mail.gmail.com>
Subject: Re: [PATCH v7 00/10] Batched zswap_store() framework with compression batching
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 12:42=E2=80=AFAM Kanchana P. Sridhar
<kanchanapsridhar2026@gmail.com> wrote:
>
>
> v7: Batched zswap_store() framework with compression batching
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

In case it wasn't clear, my NACK still stands, and will remain
standing until the feedback I have given in previous versions is
properly addressed. Sending a new version after a NACK without a
response or any attempt to actually address it is.. a choice.
