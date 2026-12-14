Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211338;
	b=Iht0jiOAdQlfxCRpvAdtEYjqCNCL9qsONgOPutTC3c3Qyg5mcN1SNa6EeRiEhfJhA0Px
	 cJJp87siZo0ovAEjsOwz8k5xG+3PPYHwjdXKx7KK0etfzOdkeG2PbllsoXfkPg/1RvyWz
	 k+pVMmg4qfBE0rVJjDql56LNc1eqaR8wMBhcsC6rf5bGJmGyqzXQmffZKysjot2nUXZfL
	 G7L47aJVcdLg0DWW3+ZBTGGIzbKx5bP2K12kvj/pNvBBccjcr4F7XqL6VSn1yrQn47joJ
	 JgV42tAXqjZcQf14RYZLu2BoHxFP0Vv7sByrwr5++EGCMziVD/XiieWK2LDm14A6FjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211338;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yEVuPtctuJlDuFoauh7/6Vim0iJN+79A2z2Qitad/9Q=;
	b=uaglZfxcSiZPAOZoSnNr3DJr3THIXkEFjEZMjnhCIBxAoTYgvBIlZW5dA9DxMhi/9c5v
	 JKBa7XjVCPDOi1x+nbH48FAesiyMwBNIzt5M9zATOea8xpWF0xO+Vv1nxdsN9k2qE0nZ7
	 y5+O2FTZDaQLieAuPQjnPfLOszU350NHYCIZ5CZr8C3UqOO+PPGJHlJIh85b0rvCIHLmW
	 Ji9sVaiOhvsj6jlMzUhSmlLyX6tj/4Lo3NDf4KTbPjl3q5TI4uqoR5Sn1WtozHFbDmm0w
	 weun9Mi0NCuMddW2PjY+TCSPN6xhllzbTRQU402PsxXSEPewU6gL2jX+od6z+ZGc8FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtKT9+DA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3396C606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:22:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtKT9+DA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B74131F0156E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:22:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797211337;
	bh=yEVuPtctuJlDuFoauh7/6Vim0iJN+79A2z2Qitad/9Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=dtKT9+DA51YkqQUSiZJxNonjQQ+cC2MUGlQrmwQrXz4K9iD9oJzEZ50j+s1Ro8TyG
	 WlX3CKH85vA97SSJa+sm2PzsWjvOu/G353AWSyGz1EDm9DuyAwEoluSQJ9QC1AimpQ
	 E/kiElHjePW/lWba/kXGnQTPvXuS41CCwjuDgwYVcxtZ36bBd26HVIUvPXQWRaQ8PL
	 MVnLn0d8uDo2kg4mbKXEND8gF9utus40sHNelNyPuglLHI8B/4s89Wqj/78ppIvvR4
	 4DxJeBxvu5XwcWLvP/cc5kGey012FiKBNjYSd4ritZCXMaYtiOiCJp7joPdGME0hc0
	 L0zmnApWUUXsQ==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c3a7a72f4fso1798544e87.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 17:22:17 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGrWKPws6kDa1rOsi7HYlo9LcpxjjyOFUysZ6eblagNqtQ4QY8cwQTYWrSDZRY4k9HfP1Yxse2lljJOxU8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFq94e5gLfY06oaYwzqhFojGx7Cgp1VikCCCxCmsdQB/OABJygn
	7sZEYdQmYjlIX5Z8IM3jL1l4wU+CmEgcQm/EKQhCBBMFRabXjdj3uCl7lJ8VGVmv5yKOC1SvpwU
	R46r+co7YEv2OKpw/kHXj3qwKPy8W7Ks=
X-Received: by 2002:a05:6512:4020:b0:5c3:3b1a:1c9 with SMTP id
 2adb3069b0e04-5c518977679mr952546e87.50.1797211336218; Sun, 13 Dec 2026
 17:22:16 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAOuZWzyunL4L8zO0vd+ELBshg9fSEWx5ke6AAwWmc9JhzqZz4w@mail.gmail.com>
 <CAHmME9qm7u26WBDoDd9UYDGi7auiwQsYmnhtRefT5mGXifWzDA@mail.gmail.com>
In-Reply-To: <CAHmME9qm7u26WBDoDd9UYDGi7auiwQsYmnhtRefT5mGXifWzDA@mail.gmail.com>
From: Xiubo Li <xiubli@kernel.org>
Date: Mon, 14 Dec 2026 02:22:05 +0100
X-Gmail-Original-Message-ID: <CAOuZWzzoCQSFO6=Mm3eqQBNnoRBEhtOSHErjatjrrN3SNvXkiw@mail.gmail.com>
X-Gm-Features: Aa3M54qPQ2du075QcAunqEn5s-Fp5rjWseY54QiKI1l_wpqPID4jjfH4OV8yQko
Message-ID: <CAOuZWzzoCQSFO6=Mm3eqQBNnoRBEhtOSHErjatjrrN3SNvXkiw@mail.gmail.com>
Subject: Re: [PATCH 0/5] ML-KEM and X-Wing support
To: "Jason A. Donenfeld" <jason@zx2c4.com>
Cc: Eric Biggers <ebiggers@kernel.org>, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, ceph-devel@vger.kernel.org, 
	Ard Biesheuvel <ardb@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Ryan Appel <ryan.appel.333@gmail.com>, Chris Leech <cleech@redhat.com>, 
	Ilya Dryomov <idryomov@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jason,

On Sun, Dec 13, 2026 at 1:59 AM Jason A. Donenfeld wrote:
> Based on the recent rumors, it seems like X25519 might not be the most
> appealing thing to use in new designs.

Agreed.  X25519 and X-Wing are gone from both the Ceph daemons and
libceph.

Thanks
- Xiubo

Jason A. Donenfeld <jason@zx2c4.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=8813=E6=
=97=A5=E5=91=A8=E6=97=A5 01:59=E5=86=99=E9=81=93=EF=BC=9A
>
> On Sun, Dec 13, 2026 at 12:54=E2=80=AFAM Xiubo Li <xiubli@kernel.org> wro=
te:
> > - Groups: X25519, X-Wing
>
> Based on the recent rumors, it seems like X25519 might not be the most
> appealing thing to use in new designs.
