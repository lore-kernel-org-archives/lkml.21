Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453163;
	b=yU0EMN6+94vM3nBXC9q1i9TynCm3xgbgCwp2AigVhcF2FdITBJA2Vqy7kzKBay/uDu0+
	 x0S0YEYmRHGcTFGg+sGm0yNZKGzcyKvQj1Nh/deiha9AHgs0fjzkUhxQ0R4ydOS5KfEAB
	 6lUXqOOAOBNnc7FOOkK0jc3m9M1KBDKKbaHxXZZtvbckZx40mpkCU0lXiZGGJMKU+fxjo
	 yGVJAW27ZUR2aCaCNv6s8vJWEjUf0B7/5uBtelsPI2k9C/c9QW7m8azutHck7oGrcU0ba
	 VuOaTDiA3Htr4nofQUpJmgSnSuuvTNSNxYKGjGj+MWelOTDeX9UDiV4JFrjP0IZcR2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453163;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GNUVRjytzC2x7rNu+P+JstTJIMfIiKA8O6SecKDxPGY=;
	b=s30uaolOVnzrOwD+EhwHwa2bAfuArFDjj5VaBdguNOR7ht6NjwqInqEzF8n2kljBYeBB
	 7gy56eXKjrlTCLwS4Elmth4uWdV1YOPezSoT6zLoIoEwlTQLXvxy7QkcHjmSBwkJVpZqx
	 JqF5RHkZ8i06Jq+k7boordLkbiwgYwnOoIqGtsQ6T3d8a0vVR1hjW/dWVRAsfxMk3vHdw
	 HPtOGCVECzmlLQEGCzo/HD4ao6EWp+TuAiJJzCIQ2mzdgyFhY5qTRJJqOR7udb3Z2QrwN
	 0IKyYJsLkzEHeDZdJdvlZS1ouQJ2+0cZaB85SzBBF+hU01IXPgej3IBviizy5ANTI8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FxzdV4kw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB48606A6A6
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FxzdV4kw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 170BD1F01576
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:32:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453163;
	bh=GNUVRjytzC2x7rNu+P+JstTJIMfIiKA8O6SecKDxPGY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=FxzdV4kwHuya491fc9U28cSIZWobYppfkOvJjT2jIoWkmGUIZTZ5r9I3rdsHdcSNR
	 5dMn4vh5KRjgFjLaHH8XHLHu65VEf+3X+sKaPFXTaZQeklRlfx7Lhitg7x34xAAmAF
	 eL8KNuweIpq8TEbsIwvj0rLnO3jS08Um8CqCnEru0wWilFQldKXanl5X85dg/DAcnC
	 jsRSoFSHhybzM/6uw4LjtLPpysZqzHIV406dTTqRRIhbFgT5OKWsk1SGzPrY5tjeZ/
	 j17NtBzye1L6djpw6f8Enna72lRqQDqjB5m7DQ9iseoE8PkD4rjHUBcDRBfyXta0mN
	 MoZySDRiO+urw==
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b0399a8e99so596651fa.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:32:42 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFpL+N3TLozs8xOU6EOuUKVX2iUUt98KsWjsa6ryHS/3kErCAT+tzpmaIiCMfuHBn/QOgOO5Z1va0JqfP8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCdy/3CVPaXkIkscVU6yDR5kAp33G5N/xEQg99618KXtBgfzut
	r8bwhgOOm2dRURBs6R2EGQBRZw5PXf07Gao5HZoeEKr3DqZF2zh4AlO17/TCd81+F0Ro5rre1z3
	Xq5j2pDdjdBGKtrlubWpIn+mQiVXmBYA+tM0LYgOg
X-Received: by 2002:a05:6512:3ca9:b0:5c3:994a:404f with SMTP id
 2adb3069b0e04-5c54bfdb85emr1333981e87.46.1797453161464; Wed, 16 Dec 2026
 12:32:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io> <20261216-b4-ofd-seals-v2-1-96cfcda62dbf@bacik.io>
In-Reply-To: <20261216-b4-ofd-seals-v2-1-96cfcda62dbf@bacik.io>
From: Andy Lutomirski <luto@kernel.org>
Date: Wed, 16 Dec 2026 12:32:30 -0800
X-Gmail-Original-Message-ID: <CALCETrUXPdxGt4ziCtn5hkWByap58WSxZXuWRgxx-P0uOCjQhA@mail.gmail.com>
X-Gm-Features: Aa3M54pUPwfOcU-SVvyjqDFQ3B9ugD-fyifVBLIu4DuXvMrRregMKgE6M5wmQQs
Message-ID: <CALCETrUXPdxGt4ziCtn5hkWByap58WSxZXuWRgxx-P0uOCjQhA@mail.gmail.com>
Subject: Re: [PATCH RFC v2 01/15] cred: add a cookie for the process
To: Josef Bacik <josef@bacik.io>
Cc: Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, Amir Goldstein <amir73il@gmail.com>, 
	Miklos Szeredi <miklos@szeredi.hu>, Aleksa Sarai <aleksa@amutable.com>, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, Jann Horn <jannh@google.com>, Kees Cook <kees@kernel.org>, 
	Andy Lutomirski <luto@kernel.org>, =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Colin Walters <walters@verbum.org>, Paul Moore <paul@paul-moore.com>, 
	Serge Hallyn <sergeh@kernel.org>, David Howells <dhowells@redhat.com>, 
	Jarkko Sakkinen <jarkko@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	Eric Dumazet <eric.dumazet@gmail.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Simon Horman <horms@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@gmail.com>, 
	linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-security-module@vger.kernel.org, keyrings@vger.kernel.org, 
	netdev@vger.kernel.org, io-uring@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 12:20=E2=80=AFPM Josef Bacik <josef@bacik.io> wrote=
:
>
> F_OFD_ADD_SEALS needs to know if it was the current process that opened a
> file.  f_cred has the credentials that it was opened with, but they don't
> say which process they're from.
>
> struct cred already has the keyring of the process, so add a cookie to it
> too.  fork() sets a new one, and threads, execve() and everything that
> changes the credentials keep it.


Doesn't the fact that execve doesn't change it (and setuid doesn't
change it, etc) seem like a further indication that this design is
problematic?
