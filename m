Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796882258;
	b=ZatOyJRv/hD7jch4hTLxMug1WrE4mXFWqD3XollKtUeew7wiD/bQzcEl5k5C9BQf1efm
	 r2bcKBXfZchelOfBIJiloEXJd9AIeGFd1Q+1LCkOQ7j/4fSFT81y3GlmbJ8FIXICSkeqP
	 PpPpMOBDKF5bx8FreZY4SShbsUVBPqCNNuhF7Qq84XaHKveAhFhYoTVL5cPw8AWhUxt7T
	 FdMkQW+0/0ENXEh1mi8aEN+7oIogOligWlgO+0u8oN4mT+YOk6VQD0RvaTNSV9j5MQUNW
	 VaME4Pup+gdcDbet9EdZn6gBQ33k141wwkBpG5TkfeJZLLB2ts9HOjgE2UpiLYYYSGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gwE0Wo/XNV1TkE9HWIrPASGXwa6CjEZcUkcJwuY658Q=;
	b=5Sd27kcmVlUq1IiryBxJJUpg8IA+vd3nBf8Y1YRgEOF1SxLBYt/5NULrZU9D0fNZQmkI
	 3V5BRpx0u/nsta3o91oK2ZQXLH851OYW+9ARN9ZYSKCIY1cB8SQouPVXM/emQJCtPYPck
	 o0EocAWWOhQX+idRT643PqIJ8ifOUA1uLYZlJh8o2iGEeE76k54t+tJYK+xnCChbywPJA
	 7DCkGYvyekDWDI83R3T3TmV+QPDHbwpbjusMpv6+zbR5kUj+poq9y0cB80yNoSWp2E6Wy
	 HF/B8mvpofM6g1jl6Zr4QvnkTkrvOrwadpHW+phnzlZKgw9Pkgayhx1cjIqM6VjMB5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sN/s4eSt";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81AF2606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81AF2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sN/s4eSt
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-53ec2cc397aso161715b6e.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 21:57:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796882257; cv=none;
        d=google.com; s=arc-20260327;
        b=HfLfzmnR1kHmq+iFBLFkxGlgxr20cfuMm7vXXxFSXm7zckgMHCEIvkHHG8QpS9+cwK
         fGkidp5y7KoWA/qIKgKR3oOWbBntjQNZJTOkvyfViVN5tK9qVje4c8qoznenpyXjEZMO
         8GzomP4x7la0YdQZ9eFliHRgwRgrBfzjxGoPsQ188XdDQ82MUDQ5o/bDR6S5nZ0zGXCp
         5hKJRHph0DhCouB4r/KggkW/XZPlNId6CXc9wMKRma2H4WqSfTuk0HPKcmWopmfIx8Cc
         joMAEuxtzmdRPADCoj9sN3RQ+YgYvZBKITbhk9ZgWcRKahB4ASNOUzQXPopvS9Gctf+3
         YvHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gwE0Wo/XNV1TkE9HWIrPASGXwa6CjEZcUkcJwuY658Q=;
        fh=SpbzVkmJupnCZaXV+xVYg6o+Qs9mENWFf0RmpQ2FmaA=;
        b=Hs4uP9P6h+rdd1Lg3PNHJiIa7/z2hVI/1WXHG03jE2VIYbTCjdppaTW/KYY3ujKbKj
         RRyXP2RwLuZytgo0s/P8BGYxhIjaSHm5KRpa7SOO60z13P3W7594ZDdl2UidoKqzPjfk
         jBpF/SJFWyrc3YOW16HwwWZeD/STiAvB7DMgTZUU1mH6R6O+SsGOABEzbCuy/ITjBTzi
         N+HqTBBpFX8Uzn4Ig+lvQT9BLjn/y8zqEWtP3eti0Lw4alk2txV4LTWHb6sUjWe9Pciv
         pLv0XOJtsr7bsMvssbYn1CtZXbayzkt9zL37OtSC+wzT8FZ9SSc4Tb2UqNFyVdB/o7We
         tD1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796882257; x=1797487057; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gwE0Wo/XNV1TkE9HWIrPASGXwa6CjEZcUkcJwuY658Q=;
        b=sN/s4eSt6E0VJ4CG8eyriFdSckxGNuY4TZ3QjYeSIXlA0N5Gu5waF2Z3dfF38Io8U6
         jhDHgTiCYfk9IvT7HUJ4sjRZtk/Wy1Dz9cf4zPrh9zQSR1ISBur+RaYGrL/rTA0o8RGC
         LYAz0TjU3q3yYaYElGPsyb3lRmUgzNsncthzfugsd6x8mrbdbqruEcfXoA8oA9sCHxMu
         HFhMYP+OQRirOZ9dE7sqTeMPgOUZNH4vrH9JkV5dl1FMnbRYnECDosyoHCIB9Mg7g83p
         6oIrXVWyjbDJTSc8NK8YpwAJK8rWr5K9N6Z5xpVtxDzhGgAwT8PyVgwZ7xtN6zrDkNGX
         uCSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882257; x=1797487057;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gwE0Wo/XNV1TkE9HWIrPASGXwa6CjEZcUkcJwuY658Q=;
        b=YsFRzui2g3NQ51NT4MkORd6zblGotia16tnRGNo5SkRM8hGAE0qAnlCAZ8IMm7fGju
         4Kl5pQ9Z93jj5UxsBime71Pjxgt6e4ouDuNw3k68zQ9EIaNmLdVtuljGnIYQPT3XtvXy
         ZTp9oa0zjIAVIeAMPBgGUExgRWOVLMPeCmvlo4Be9bpbccbHdnGHdc20QhUuIRNvR0kY
         t4phGDdkRJhRDPH0q/or7KYvI4w76oAd16VBJL5vM/acBX0njisZgy9dcW+nj2JMoVna
         MDmjta/55woH7sRdUAA9rCGfO26EB3QmTCt3CxWhpxJM7lnAeoKFv7dLn4wd+XNOSUJl
         9rnA==
X-Forwarded-Encrypted: i=1; AL+hErHjmOeHfudzg/vIO9MNBxEtCDjNY28MDMeitQ+sUYTQyT6V28gPDqxudHqAnktgjKvE2OyHrB1IQorIEXY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9vdGfx3mnyj9V0W7+i/0LitEix86Nwz2YMoOcAezbUaBnR9ePJ
	LRXdL2w5u0GSgt9rerJowXeLmEbtAPKsE81037FecBlvWYVKrfYht1vCkrUdCf6FtqQgLaHs2Y2
	Q/v9gBXy/dHXINnyrT8GE2Rr0DTAZzlc=
X-Gm-Gg: AZFdTZcM3WdDfNdjLrmqSgeRqVnh7DCWTmBwQC7QtU4cyeMQKEAVtd1vGVTScUPx8BZ
	fRTmruXzmEFkhVO2GKURTpVtaIk/YiXApVEJ5//v6Uw+bdAk3nAyfmHW6kt6ay3yBF3vducfRrp
	yreyFjyNAey4fufMn2ScSeUrbGzEX84+fisfGAz/eqHs/E99osYphRHQZIG2QzZt624/378SjH+
	G5oLsNogX6rrpfghaZaHIsjXszJ8VzJ14iMocHwCnWllgQ0F9ygX0N5Cg3mhfst54mtRFeHIk5S
	8rVzpaRkikSMFgYvtb/6zMuN+JwwPruSsF6JsGTAY9WW7/MfQJqbS3EIJh+du+ycrsUoVOxOpkW
	F0Fnr8VS6oTfH4zLPv51mwTbjtekOVhXpyTg+kH7Mq7zy4OdNQbxIOFY2ny80nHPoqqIsoE17Lh
	84PEAa1Np8hIs4NI46nAyFpDYM4XooaZObYzLCEZHjg3ALetvfLt7S6/dW
X-Received: by 2002:a05:6808:4f14:b0:56c:c450:7a6f with SMTP id
 5614622812f47-57f93d5f96cmr5056097b6e.21.1796882257398; Wed, 09 Dec 2026
 21:57:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-exp-phy-rs-maybelocked-v5-1-d4aca7b67e1f@gmail.com>
 <179683164663.3148.12229908057690348687@kernel.org> <20261210.143843.900962606479825664.tomo@flapping.org>
In-Reply-To: <20261210.143843.900962606479825664.tomo@flapping.org>
From: SeungJong Ha <engineer.jjhama@gmail.com>
Date: Thu, 10 Dec 2026 14:57:25 +0900
X-Gm-Features: Aa3M54phQDxeTXXESicaxEWUJzOIAgrDs2JFJZApBbheWQN73LWwjglJnljOuhI
Message-ID: <CAGAB667-Ww9JD-YBS9-e6Bdcoj6C81p_DjssVLgYQVJN=vN4OQ@mail.gmail.com>
Subject: Re: [PATCH net-next v5 1/2] rust: net: phy: take &self in methods
 that do not need phy_device->lock
To: FUJITA Tomonori <tomo@flapping.org>
Cc: netdev-bot+sashiko@kernel.org, fujita.tomonori@gmail.com, 
	tmgross@umich.edu, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, ojeda@kernel.org, 
	boqun@kernel.org, gary@garyguo.net, bjorn3_gh@protonmail.com, 
	lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com, 
	dakr@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org, 
	acourbot@nvidia.com, work@onurozkan.dev, andrew@lunn.ch, hkallweit1@gmail.com, 
	linux@armlinux.org.uk, netdev@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 2:38=E2=80=AFPM FUJITA Tomonori <tomo@flapping.org>=
 wrote:
>
> > [Severity: High]
> > Is the MDIO bus lock really enough here for C45 registers?
>
> [...]
>
> > Could C45 access stay on &mut self, for example by keeping only the
> > C22 path available from a &Device? Or is there something that keeps
> > phydev->drv stable during match_phy_device() that I am missing?
>
> Right, I missed that C45 access uses phydev->drv. Let's change read()
> and write() back to &mut self. No in-tree Rust driver implements
> match_phy_device(), so nothing breaks.

Thanks. I'll fix it in v6.

The [medium] issue is already dicussed in v4 [1]. I'll skip it.
I'll also fix [low] comment issue and leave inlining out.

pw-bot: cr

Best regards,
SeungJong

[1] https://lore.kernel.org/all/CAGAB667-6_gX7_q13GvgmAZQGHNTqxxJ5_nWFLrpvA=
42ZfAzBg@mail.gmail.com/
