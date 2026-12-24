Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155193;
	b=v9+OfNE2Og3SDZH6wOYxq2WUjK5TMEiUNblsdQL/a7tHqvmRNJG95G59NkV/OE+/O2jv
	 du/+iU7DTavCtMlv+NOXaXoTvcloBB/nCztCx2hNC1n+AKWMBTZYuEdZ215lr/ONcA4YS
	 3Cn1foORING15OWK+euLTMDrtXS2Xr2SUQQ4fS8nAAaed11dULFWKcjrzAV7wN1hAHdCw
	 BHRy9EKnV/1Jb1sxTgfbIt2eMKnp0FvdyusqnK17IMpgeOcGpLCJupOQj8Mw1+u8ld23O
	 vp86YCZDziMapnZkRa4Fsp+usfzxJc02HQt/3nwPF13sHO52pmlQIpVWJNBnCBvgR2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155193;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ZvM09TiSOn3W01OYRhL5piYyNnh0Fys1TrUDK9bJrgQ=;
	b=NzbwwKRXLX3AxJfEXtQr4PFAhJsDBghKvG5D2WYuTmE6YjgpC1uBsGOJdeySUvpFdggB
	 xXtWwCi9ycTMxtNTuXIGA/jUFPNUxhoD3cR7UiDoag27+DOzGdEUTeJCzqUo5qNUNYuIC
	 0GrhCFsCMrKi2yJUY030c+ghcHFU2leqy+O1OD8yhFs6v8/WqTVOTnhjiILUlslNPrsjx
	 4eTruQAnEoqFJEZtRzaod+778z3NuIgJvaEPwbPEfjzFi//ufDwcSOf6V22OIZmfAQskW
	 tvKoaih/fYo0Z3U4/P9UQMkihhnnebvIPEdK4fovbbkOskOi9d+etBjJARNTEPfRHVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ElNn6qxA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F0F606A31A;
	Thu, 24 Dec 2026 23:33:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ElNn6qxA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AB471F000D9;
	Thu, 24 Dec 2026 23:33:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798155193;
	bh=ZvM09TiSOn3W01OYRhL5piYyNnh0Fys1TrUDK9bJrgQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ElNn6qxA9K9oEHzOs2+f3fs4TKidgyFYbD2C6JgxJovrpYLFjHXZu4fqL3OODikq5
	 IO8hScctP5klHdywAmY5+gA31LfnGQ14ucWcWCTH3PU8MjFJ85gPeAg+P4JlsGwpBF
	 KvBdyfgFU4CskjoxwCKOjSa6E67gSgJg486DC7Io5bIHzzQn0CYm0tGQDZtD0BWAkv
	 EefLG8Wy015DqI1WEFZj509ZCzOWhlCqmhbzJ8QYWHI7rKi8QjvuZf/B+ZgJE5nR8T
	 DlAKB6h61e1TOTRlz33G0Hym/KrDZy0sfigDQlC56y1KPi7jfVXI1YK80ml3SZPVjn
	 2eXXB11w+c/FQ==
Subject: Re: [PATCH net-next 1/2] driver: soc: ti: k3-ringacc: expose maximum
 ring size common to all K3 SoCs
From: netdev-bot+sashiko@kernel.org
To: a-ray2@ti.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, nm@ti.com, ssantosh@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, s-vadapalli@ti.com, u-kumar1@ti.com,
 srk@ti.com, danishanwar@ti.com
Date: Thu, 24 Dec 2026 23:33:11 +0000
Message-ID: <179815519190.179043.10931678365663238372@kernel.org>
In-Reply-To: <20261221083115.2203565-2-a-ray2@ti.com>
References: <20261221083115.2203565-2-a-ray2@ti.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] soc: ti: k3-ringacc: K3_RING_SIZE_MAX uses min() instead of MIN()
- [Low] soc: ti: k3-ringacc: missing linux/bits.h and linux/minmax.h
  includes

--

> diff --git a/include/linux/soc/ti/k3-ringacc.h b/include/linux/soc/ti/k3-ringacc.h
> --- a/include/linux/soc/ti/k3-ringacc.h
> +++ b/include/linux/soc/ti/k3-ringacc.h
> @@ -85,6 +85,14 @@ struct k3_ring_cfg {
>  
>  #define K3_RINGACC_RING_ID_ANY (-1)
>  
> +/* Ring size fields, in number of elements */
> +#define K3_RINGACC_CFG_RING_SIZE_ELCNT_MASK	GENMASK(19, 0)
> +#define K3_DMARING_CFG_RING_SIZE_ELCNT_MASK	GENMASK(15, 0)
> +
> +/* Largest ring size supported by all ring types */
> +#define K3_RING_SIZE_MAX	min(K3_RINGACC_CFG_RING_SIZE_ELCNT_MASK, \
> +				    K3_DMARING_CFG_RING_SIZE_ELCNT_MASK)
> +
>  /**
>   * of_k3_ringacc_get_by_phandle - find a RA by phandle property
>   * @np: device node

[Severity: Low]
With this patch, the public header k3-ringacc.h uses GENMASK() for
K3_RINGACC_CFG_RING_SIZE_ELCNT_MASK and
K3_DMARING_CFG_RING_SIZE_ELCNT_MASK. It also uses min() for
K3_RING_SIZE_MAX.

The only include in this header is linux/types.h, which provides
neither of them. Any user that expands these macros therefore depends
on linux/bits.h and linux/minmax.h being pulled in by something else,
such as linux/kernel.h or linux/module.h. That holds for the current
users, but it is fragile. linux/dma/k3-udma-glue.h, for example, does
not bring in minmax.h either.

Could you add linux/bits.h and linux/minmax.h here so the header is
self-contained? minmax.h is needed whether this ends up using min()
or MIN().

[Severity: Low]
K3_RING_SIZE_MAX is built with min(), which expands through
__careful_cmp() and __careful_cmp_once() into a statement expression.
A statement expression is not an integer constant expression, and it
is not allowed at file scope.

So a consumer cannot use K3_RING_SIZE_MAX, or any limit derived from
it, in places like these:

- a static initializer
- an array bound or an enum
- a case label
- static_assert() or BUILD_BUG_ON()

Those are fairly natural places to put a maximum ring size.

Both operands are compile-time constants, which is exactly the case
MIN() in linux/minmax.h exists for. Callers that only evaluate the
macro inside a function work today. Still, it would be better not to
build that restriction into a new public API. Could you switch this
to MIN() so K3_RING_SIZE_MAX stays a proper constant?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221083115.2203565-1-a-ray2%40ti.com
