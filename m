Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796565390;
	b=nz8O37Ja56moVjq2Ym8rzvlDHxT0149JrG08kU/T4Avx/gfWsnBHZCpFVe9Tm5qE+Otw
	 Z0SvrGP6sjA38kR+Lc8h0VTuxZH2BDC1zalakoaxo4BjIrhY56JIJ3lYSY2p7JWcHpDl5
	 qcyKTXY0BGKX+sw7bAWRWGazYdbRtlv4k16AV6hbCc+9qeQl47hHFYCyQSV/Pe2hdYR+F
	 6XdAwZtFUQkWrvKEN0vyvwaotYypVkHC7jUevLOnQymSz/zDT9YDumTLrshIUTbTDU10b
	 br2EQED5o4nze2fB8EJzrGyTzu8zM7qB/i2szzDhecpe7tYseJPPbQPtGDe/GVMbcvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+Xl8ykAUkYI6V112TFnvZEYK9haT6JehVq/BqaPGLLo=;
	b=N3DcGzC28rSJBywY1S8hNRKWN5lQv7X6Q6r5z/e5dNSkWdWc5DTTAVahnwv1zOETjX5a
	 NNTRpugH6lwwgALZwH+VxXjc27TwhLsTj7Rb0Zh+VeMjkeQ0F+uqs9gJxkSk6KvMvojq6
	 l80ClAOvAp0lgZQdFRaJjbuLHqRO3sFDQyi82tiZ/3nKJcpnWNlYww3o4eG9kpEGIAe8r
	 uX/uaFdqxxshSN/jNPFXIr25IyjqgBdfKbN01HXVifI1g10ejWSW2gNbcSHks+xD/nGq6
	 QzZbChY2n9zV464IJm91CGAQYMx8ZPbidJBhFskAD781xaDyDhEQGyYljGzS22O4GxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Z8JwArI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42DC4606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 13:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42DC4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Z8JwArI
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-862b98b2e47so1096325a34.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 05:56:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796565389; cv=none;
        d=google.com; s=arc-20260327;
        b=NqDym7hgyKAAgoHZqUO6LKpfRK/KIaTh1YXCaPEFzZFcb3+k6YelSmbGp90nccpYHv
         rd4ZqwQ23iv2g9ZOwW8ySEoj4Af3Eo4BytF/bqfI2v6/3Nar91+qVcEzsJTqfDaKSc69
         N3AdXcnqkucaWHrZuCnqA9Ujk/0KT8CGKUGamYqzpK1kLT40zCNmfTL3i5Z7II12t5Rs
         Hp4w9/XSkfU8b0wYYW9krK3/p1r28Jb2NbJBprnsVnWRrIaEYu0ue66tXc3wU9EECbGL
         slSUyF8WQMcLaeBBNzpwfoxDANgEovU0NDpjyJffLa7P1k8FQWRHMmXeAQO0isho1GDS
         FBAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+Xl8ykAUkYI6V112TFnvZEYK9haT6JehVq/BqaPGLLo=;
        fh=ISGe7g319vMQpToWztQrAVgSA+GcDVBdN4oUAOcMjQo=;
        b=KTVHQ2/JqFVWpAEHAUyG81YOkbdiHyzIAY8ifDnYlSqISK9SR4ykdstAccc03IPQYY
         OBAu0qLTByqZhWF4ma9ljNLcSyRs9jZrCU6WxfWQC1uigfB5MNkvLzZGurXsSAeuvK+5
         DVzfapyyJHjK7k/7g1f3pNHh+2xznaRarGS29NFIEZZCdsH4SHyXRlVQDoMFpQEGs3h6
         9caaUCFhF0e9cwYDndTCFQFCOL4Ts2g0fN9r9NodUdw539WVk7qE6tgWStrx/d/y+BdY
         kQgxZ8xjX/HWTrEL1aaVHxwpPK4RKhep3IXEJYrL+NYpJNXBFFe1r/vCKoD9vLzPyj9g
         us3g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796565389; x=1797170189; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+Xl8ykAUkYI6V112TFnvZEYK9haT6JehVq/BqaPGLLo=;
        b=0Z8JwArI6UexZyRI3UiUZUD5QqnRdGD2ohXo7QgN+0vk4SGmnjopJgCs6LoynZlFzX
         iwYYF2RnbM8GevOVubCQwH2cOo6ipizpwbWNVhB4P0o7qcYYQu6MufChpEnFoLp86hFd
         EsnPZ1Pdieyf5gf9UShmKbkBwPAHyKPNrYpS3BQZN5NgMeKvxN4wwgcfV/vPAYRZip3b
         pkdVpSXgiuVzEzVAXBFPJ3Zjx1XGQCvIVyW/zhJLLpy04I+qQsJmsCpKHNXSVPaKA6F/
         fdGRMxwsNzzX0hhu/P3urT+1KTVobVk5btQ1tPPozcSX+cL+KxsGVEI3WeiNX5Ux238e
         buwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565389; x=1797170189;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Xl8ykAUkYI6V112TFnvZEYK9haT6JehVq/BqaPGLLo=;
        b=nfmP3dPNzFF5oy6fZbTqMxTZ9g5K7Lbj/dj5c93bT0nwglm9HkUSX/T/2YGiGfRVNL
         0PMLN+HWCx5YRfFHhYIi+qPKtOrgn3YXrt04GBeTrux/riUpb9bscEagFJQkj4OKp1rD
         GWV2Pl8d/dG5bzqYuOQ+m7YeCkEcGNTEQS4c366ZmfeNgA8bEXueXfR7tAfGSFFnKx/o
         vl8St8tZRaGo0HlXN7IrqinlgePhHojNwKQf7ZGj/r2XAu/+bVqutk6sUHUsvMy0o52h
         Tw7GW03tdd53zFIzH2xuxOav2pfLOTUTJVieCWknDxpNyQcr4HMbVubSkx+rznr9cgv2
         fxsg==
X-Forwarded-Encrypted: i=1; AL+hErGYdVslIZV6ZUuE6C3zBpB7pln6mED2D3gau//HlAmHxLzWhBKRvR0AFYstX/uhdWjZ3ttqhENVgg+m2uQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Qj6OF8X6I+tbxcEJZano8zyzLN4ZJ/heI7hPFiZWtC61OoFTq
	pO0/YGiUUKjEJb83Q2APQwX56VL0m6m43AbU55fWK08tPvYlQNFVzQ9FnzS0hNSll37DkPafJah
	pSqb/7LHCF74MQniNpLPvCstY9SzXo44=
X-Gm-Gg: AZFdTZeVa6EMvRXCsrHQuezBYDLMG8lSaNp+50h5jojELgm4SOoXyK0r7Mi7Rpt4cSD
	MRYIAfED2DTD19/a9ILR3NRL3KO2/eKSc27W99iOnnLRmr7VWB1fKyGPGObH3VbAObQWpYzJoNB
	bDHXWn9pwj09/NxbWziQNL8PYn7vYUX1ThI/eTi00Z5wpnG/E8NNUO1CGXU9s4tP1WpLHcMw3jS
	6zeani/zx81vUrVnAOLhzvqdekt1eTwfqaFsv3Z4czBrwcDeoKK8zeugu9h/xawQ52Vmx9Hvnm/
	rxNTK3VfWhaAVWG524LOb4p9Mlz4F18hKbOwafeWG0B362uL4jYDPaGpAhxZKrf4/xF/1YhLdvi
	UVvrQ65CtD+pBbk/8Ssl5IwWaOIGpGI7QK9gdCjqQ28xVx6wuitGBAVH+ZsviiAPuKTNxR/Zo8F
	ihGSzfFeoFdD4ty6O1QO+Hj5PkA/jGGtRu7kAnhvysn1y/laGEsnqlGAVG
X-Received: by 2002:a05:6830:2683:b0:80b:6f52:3629 with SMTP id
 46e09a7af769-863f891c5fdmr7973021a34.1.1796565389272; Sun, 06 Dec 2026
 05:56:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-exp-phy-rs-maybelocked-v4-0-16f9a10bb579@gmail.com>
 <20261126-exp-phy-rs-maybelocked-v4-2-16f9a10bb579@gmail.com> <20261130.185431.878720321458571811.tomo@flapping.org>
In-Reply-To: <20261130.185431.878720321458571811.tomo@flapping.org>
From: SeungJong Ha <engineer.jjhama@gmail.com>
Date: Sun, 6 Dec 2026 22:56:17 +0900
X-Gm-Features: Aa3M54qZMjeZuozwhmwN1Tq6p2x-by8hvN0JcOGl4Pe2WLhsaZeOjT0C5O1_H3A
Message-ID: <CAGAB6641jTt-M4tQLHweGge69kq3urAehKJwwQn2QcXUWOCxog@mail.gmail.com>
Subject: Re: [PATCH net-next v4 2/2] rust: net: phy: pass &Device to suspend,
 read_mmd and write_mmd
To: FUJITA Tomonori <tomo@flapping.org>
Cc: fujita.tomonori@gmail.com, tmgross@umich.edu, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net, 
	bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org, 
	aliceryhl@google.com, dakr@kernel.org, daniel.almeida@collabora.com, 
	tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev, andrew@lunn.ch, 
	hkallweit1@gmail.com, linux@armlinux.org.uk, netdev@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 6:54=E2=80=AFPM FUJITA Tomonori <tomo@flapping.org>=
 wrote:
>
> On Thu, 26 Nov 2026 23:08:33 +0900
> SeungJong Ha <engineer.jjhama@gmail.com> wrote:
>
> >      /// Overrides the default MMD read function for reading a MMD regi=
ster.
> > -    fn read_mmd(_dev: &mut Device, _devnum: u8, _regnum: u16) -> Resul=
t<u16> {
> > +    ///
> > +    /// PHYLIB calls this with the MDIO bus lock held, so calling [`De=
vice::read`] or
> > +    /// [`Device::write`] here deadlocks.
>
> As sashiko pointed out, genphy_suspend() also takes the MDIO bus lock.
> Maybe say "methods that take the MDIO bus lock" instead of listing
> them.
>
> > +    fn read_mmd(_dev: &Device, _devnum: u8, _regnum: u16) -> Result<u1=
6> {
> >          build_error!(VTABLE_DEFAULT_ERROR)
> >      }
> >
> >      /// Overrides the default MMD write function for writing a MMD reg=
ister.
> > -    fn write_mmd(_dev: &mut Device, _devnum: u8, _regnum: u16, _val: u=
16) -> Result {
> > +    ///
> > +    /// PHYLIB calls this with the MDIO bus lock held, so calling [`De=
vice::read`] or
> > +    /// [`Device::write`] here deadlocks.
>
> Ditto.

Agreed, I'll fix everything you advised in v5.

Best Regards,
SeungJong
