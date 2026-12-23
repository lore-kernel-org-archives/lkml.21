Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030570;
	b=r6GgznL/eWL+zMFyR11pPqaKqjMoa5OZiuIdRUjfSZd5c+BjyupBbMtlJcz9I0xCBvF3
	 mSnNkOq8C8LANcUuOD6PrkqE91pkecR+S4MaZse2yUpbQtUmGH8J3caOKHMKx4WsFvIwL
	 AyYE67MKwB55etg48Y6hN9eQFilKgh/lBPQh+Tz6nJEPtP8IXosisGbwgZuWqNmQvIaAU
	 90WcZZakhBeMn0ZDJUxBogYKth1WtsfgHMhyBPn3k8eN0oyUFghqhkgcu785BXBA5FG9H
	 j+EHr0zcywxc+tz8ORm6jL5aE5m9Vu7B3yXLcnXUdFzM8CazYUqi/XE1y/BLmzB65eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030570;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rJZyVTXnbIri+RiVP9M9NpV2Ht7g6uyY0K9Xgf0BOeY=;
	b=jQu3j8b7llkkX1EdoJnarnnYRH3T0/Rvhv55JfNtY3xocaSXIVSbhArf+XJtqNKzEgMF
	 9gWX9e9ObhgM2T9v+EeBHRVoajTTNzY/2qHYYkhldJszYhJGf2hiWvD2CCiN+qRAZ5eSS
	 LO707N/YiWhNX1lUQVC1W5ZE9RjDF6hGCTEVkY5j13sRzNWf5gnP82GsQVxe4CCOuh+uK
	 r2ifl5KT5He2OxRjDrSg0MaAtyuspvpgP/5IBppsChL0H/C89iNL0P4NybAWwp+M9vMdE
	 MEYXFTrv2xKkD3pKED8Dcywjkm79B1v5AgPeYSMLA/f7ibR0kP8mHzs70N2t7P4ywIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ik3hGY5G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB9AB606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:56:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ik3hGY5G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7DEE1F00AC4
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:56:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798030570;
	bh=rJZyVTXnbIri+RiVP9M9NpV2Ht7g6uyY0K9Xgf0BOeY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ik3hGY5GMc4rrMlHCYxEyXFwyvb0rTBzywITgJECiUFIi37GSEG6imRCmNUWKTnfs
	 E8QImPoRhq7zAH59wQ/nV41myLG/0LbOa4jXO1h9dyolqFFUSaYe0T9GNQjxAB7Nwy
	 S+mpMqZWhtWpDWbeIDBTWRBsp1isc3dtAJ9WLK6GL1KW8AD28jl6Ev+xubYYkxNE7k
	 9Bjnkb6cPGcb0i62MwOBm5PEqdKb2CPY2FyBxwx9wdK2MpjdQ3K0aW25YhPR7vUy2Z
	 FKIzUQ1Fw6vycpJJClHjT+Y4gJSmjs4QGInJUAHTbEu1P/5dFfoYyJEg+em1rrZQIY
	 y9t4tp0FGJyYA==
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6c930481f2cso2415138a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:56:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE619A4c/kgGftUxVHgYPot9R+CafjaOQmEpNurV79uWCG92+oe3eGcFiPwaLy0gkKi7OCqaW9iiOydFNs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOWjaF/DHBsQTs4KkpkV0zZbciJQAN8CX8KgB1vFEHcov3cyOx
	K95eiOYc+i0MsJ6lN4mqTeMcHl2YRqA5eTiNNwLtEotp9tJi9mENIIUeBku8rVLIwjOD1G8ox3w
	z3FgMxBPqsgKH0/uzQ6BE5LOTVB/1erI=
X-Received: by 2002:a17:907:7baa:b0:c56:4f24:7459 with SMTP id
 a640c23a62f3a-c59ea80ec90mr374237966b.25.1798030569362; Wed, 23 Dec 2026
 04:56:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179785665394.729657.6241991645911330128@otcaix.iscas.ac.cn>
In-Reply-To: <179785665394.729657.6241991645911330128@otcaix.iscas.ac.cn>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Wed, 23 Dec 2026 20:55:57 +0800
X-Gmail-Original-Message-ID: <CAAhV-H6PwqJRmDaWzVVYPXP4sEaE4+wxQ-BB880o-73VzY5CSw@mail.gmail.com>
X-Gm-Features: Aa3M54oRLayrtWvRpr8rsCCVTOQlOY7NSJkSyq-514xdRY3XGPPNxavx_CGl9dU
Message-ID: <CAAhV-H6PwqJRmDaWzVVYPXP4sEaE4+wxQ-BB880o-73VzY5CSw@mail.gmail.com>
Subject: Re: [PATCH] LoongArch: add "memory" clobber to local_flush_icache_{all,range}()
To: wangyang <wangyang25@otcaix.iscas.ac.cn>
Cc: WANG Xuerui <kernel@xen0n.name>, loongarch@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Applied, thanks.

Huacai

On Mon, Dec 21, 2026 at 8:38=E2=80=AFPM wangyang <wangyang25@otcaix.iscas.a=
c.cn> wrote:
>
> local_flush_icache_all() and local_flush_icache_range() in
> arch/loongarch/include/asm/cacheflush.h:40-48 emit
> `asm volatile ("ibar\t0\n"::);` without a "memory" clobber.
>
> Because these are static inline helpers called directly after code
> stores (e.g. memcpy() in arch/loongarch/kernel/traps.c:1189-1190),
> omitting "memory" allows the compiler to reorder preceding stores
> past the instruction barrier.
>
> Add "memory" to the clobber list of both inline helpers.
>
> Not build- or runtime-tested on LoongArch hardware (patch context
> verified against current mainline).
>
> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
> ---
> diff --git a/arch/loongarch/include/asm/cacheflush.h b/arch/loongarch/inc=
lude/asm/cacheflush.h
> --- a/arch/loongarch/include/asm/cacheflush.h
> +++ b/arch/loongarch/include/asm/cacheflush.h
> @@ -39,12 +39,12 @@
>   */
>  static inline void local_flush_icache_all(void)
>  {
> -       asm volatile ("ibar\t0\n"::);
> +       asm volatile ("ibar\t0\n" : : : "memory");
>  }
>
>  static inline void local_flush_icache_range(unsigned long start, unsigne=
d long end)
>  {
> -       asm volatile ("ibar\t0\n"::);
> +       asm volatile ("ibar\t0\n" : : : "memory");
>  }
>
>  #define flush_icache_all       local_flush_icache_all
>
>
