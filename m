Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126954;
	b=PMuTpyqjFgK5IegarnCjQ0R1x8vzvBqxeleHrVxzUoPUwPJ0wuvbw+98YcAIsSOvaMTl
	 8HF+UhvdYOCH8XxZyiZsgnq6pBOhJ9BPzTzEeO0Q0hUfe8VYwkj0hjncjwXmcszxFGtp3
	 mHJCf3YEW1A1LZntA9a9GTDz9csPPqSa0Ox1MuEjJt8n06SyjzEwVVSbJu/DRa+dofjYD
	 usRckSSO9ZL6TAQS78XPcK90X6yu7PaiHZLS3MnUbY3Px3o5jJPvZ10zS0Ef2x+eXLqTX
	 CD5ffCnlbe/xcgZsw6gwwkSey1ymmdIwH+C1pI3e1ldFl3ZeXehmbpj0xkFnLOD7Sjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126954;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:X-Mailer:References:
	 In-Reply-To;
	bh=DysjXxasNFukZdAJDzGcpqCsbeR83kpo5mUUoku5/gw=;
	b=4NJXqZqKrXa1n2YC73kXAIxXxmnyT7+zbUEKP2DXUBCbOa3+UiT3wFmYRPsuewfE7V0O
	 qdxNd1yO+xoSZUcxjP/FiYy9nWw+qnAKPaTFhCicrjBQiqz7jJZjm1R4fsgFuYy4Tjo/v
	 YUwbn0x3BZcj3VvadYiAZABolWdpL+nD6DifLIq+TYkf3wZ7t7A+4VPAjFRgSjuPuGTXY
	 1r3wueS23Z3OStrGxCCDl9O9bAs8AJkPr48z04DVdEWg3ywt1+948LM+gq1QPAGAWwmbN
	 WYOt5hOiSh2+uLFYfe140aCVRWJqWXtepgmcStX7O/F8CLZNoRAFaZwXb1WNDgousSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kzCmhhZO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C1D3606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kzCmhhZO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B14C1F000D9;
	Thu, 24 Dec 2026 15:42:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798126953;
	bh=DysjXxasNFukZdAJDzGcpqCsbeR83kpo5mUUoku5/gw=;
	h=Date:To:Cc:Subject:From:References:In-Reply-To;
	b=kzCmhhZO220lABWDFs3JTcvqJ49MLUYoIS0iTI/mQb9zsFEt5+XKy24SRxruoA3eK
	 1svV1/18waKub9SUSMCyK3VlVUtxUReTLN4O5STWPQOwpEg58P206Ah0YdDPDOtBn5
	 0vMaxjZ7pDz/b85pzflKHyGSrUTltxIDOxt1xiFCAUx1dKhyta/2NRjtzaYa6UI1Fk
	 zllI32T/sBmYj0bv0niLrjbpyKFCXZMUZbt/heHPA16xDTbvXhIaRfgO5zvG1h/zWv
	 qOkFox1/MdrBUrDxQeiHK4qdQlQiGDjqbuiZcKx7TRufHDN5V0CMQyz7jH8DZdwosD
	 P5UKAlAn7aAuQ==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 24 Dec 2026 10:42:32 -0500
Message-Id: <DNT2T2AVXTCO.1IQWTLBPUYG2C@kernel.org>
To: "Aryan Sinha" <sinha.aryan03@gmail.com>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Baoquan He" <baoquan.he@linux.dev>, "Mike
 Rapoport" <rppt@kernel.org>, "Pasha Tatashin" <tatashin@kernel.org>,
 "Pratyush Yadav" <pratyush@kernel.org>
Cc: "Arnd Bergmann" <arnd@arndb.de>, <kexec@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] kexec: Return -EFAULT when compat kexec_load() fails to
 copy segments
From: "Pasha Tatashin" <tatashin@kernel.org>
X-Mailer: aerc 0.22.1-11-g2477b438ad1f-dirty
References: <20261224151636.33871-1-sinha.aryan03@gmail.com>
In-Reply-To: <20261224151636.33871-1-sinha.aryan03@gmail.com>

On Thu Dec 24, 2026 at 10:15 AM EST, Aryan Sinha wrote:
> copy_from_user() function returns the number of bytes it cannot copy.
>  The compat syscall passes that value back to the userspace, so a bad seg=
ments
> pointer gives a positive return value and it looks like success.
>
> To fix this, we return -EFAULT like the code did before it was reworked, =
and like the
> native syscall does.
>
> Fixes: 5d700a0fd71d ("kexec: avoid compat_alloc_user_space")
> Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>=20

> ---
>  kernel/kexec.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/kernel/kexec.c b/kernel/kexec.c
> index 90756dc63..614af1ec9 100644
> --- a/kernel/kexec.c
> +++ b/kernel/kexec.c
> @@ -289,9 +289,10 @@ COMPAT_SYSCALL_DEFINE4(kexec_load, compat_ulong_t, e=
ntry,
>  		return -ENOMEM;
> =20
>  	for (i =3D 0; i < nr_segments; i++) {
> -		result =3D copy_from_user(&in, &segments[i], sizeof(in));
> -		if (result)
> +		if (copy_from_user(&in, &segments[i], sizeof(in))) {
> +			result =3D -EFAULT;
>  			goto fail;
> +		}
> =20
>  		ksegments[i].buf   =3D compat_ptr(in.buf);
>  		ksegments[i].bufsz =3D in.bufsz;
>
> base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54

--=20
Pasha
