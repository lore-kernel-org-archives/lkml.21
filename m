Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=96.67.55.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798388635;
	b=E2HaIO/OeyAoTQZ1naQx51Sy7GZxg45nXY6FWQzzEuZ/2dKn+enzXgkKon0syGddIl/1
	 qRxQz6vNVF6LAxoBNQ/XFNyJc7cwXoe1n5YgHtfxWmhfI6PC6dt2w6tYM+8/CytuYoqIp
	 Jv/CmGCX+/HVIopVVEtNzppnx3/ZJKbm7xEUTZubbP+zX88LnwnACLaCOfyOFeyKw+ZRG
	 aHdaep7ZXVHb4fL9ED4Wbj0mdqYs0QfzUua5mJ4lZzZGpYCH/VuhWASyFXuerwx+5VQho
	 cq++wEr084E69ZuNH6xdJO8hUDO+J/pTlD6w90sQUABq+P8mWhjrrN1L1rUvKYBnx9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798388635;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=oCq0Jc1N57fQiN+/UC7uMhY7f64g4LAlJ0kAvLEF10A=;
	b=0ZY3vQkKIRsQx/twtf0Lgs0Kl1hloRhnNUL3onE/8uTs4/snYnAaoDsGm8X+599ek5pB
	 Y08X3yX0lEQRCao6wnd44Q22k5lqK8iHiLliQoM9e/Tu/vxqaeTIl3J69VU0Ch9v9IJWU
	 CAJipoiWLL11PWcNgQ349gV1AZQ1sFTnJVDLuPjBqTOnTVu0RLNu8FIyiANteeo02kDAv
	 uflplxBgw8HzNKzEbbq3iXzrSdwyNKtM2cr2lXifhTdHpAiu0XOes6t4jXzP9K33D4Pdm
	 ihkqduQ81rhIiffiynp44JRFKFt85bohB5vJLU1U7PnaD1wZTvPRcVPkRgTyNCYyZCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=surriel.com;
	spf=pass smtp.mailfrom=surriel.com;
	dkim=pass header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=a1GqWWUf;
	arc=none smtp.remote-ip=96.67.55.147
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE41606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 16:23:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFE41606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=surriel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=surriel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=a1GqWWUf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=oCq0Jc1N57fQiN+/UC7uMhY7f64g4LAlJ0kAvLEF10A=; b=a1GqWW
	UfBJaBEW9FrD3b7XfHXyQeM51QGRH3P+0+ZN/tIRQFjb6DV5SOlPvrXRblmzANaQz331rEJ7hYv6a
	w4nNOBKUZtA4kZUQK4NfV0XLiRxlSem4sAxS4Gp4Iduiy305jVCG7xh4+UHbHweH/0catrqAOpK8o
	5FLNbeBZURyLlBKGhJreJcI4cMiDmP+r3pcTaPXXNhPIWuFJqvFwc/zdwt2i9dmp8kw6e8xrN5m3T
	IzOrTlnuBa3QX5wq+A2SBbp4j+G8Z9dTbsY699j0z5/fe6bgYE9EwgBiFRAJA79UknQycnzi0nTJp
	99GgZNd465zf/3ZAhd0rmheFds6A==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.1)
	(envelope-from <riel@surriel.com>)
	id 1xhr1c-00000009Geu-0gnL;
	Sun, 27 Dec 2026 16:23:12 +0000
Message-ID: <9e716ce19d42018a90b4812cc8cf22becf120b0c.camel@surriel.com>
Subject: Re: [PATCH 1/3] mm/vmscan: wait for a contended rmap lock before
 giving up on reclaim
From: Rik van Riel <riel@surriel.com>
To: Matthias Goergens <matthias.goergens@gmail.com>, 
	akpm@linux-foundation.org, linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org, David Hildenbrand <david@kernel.org>, 
 Lorenzo Stoakes	 <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka	 <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Lance
 Yang	 <lance.yang@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, Michal
 Hocko	 <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt	
 <shakeel.butt@linux.dev>, Kairui Song <kasong@tencent.com>, Barry Song	
 <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, Baoquan He	
 <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 Minchan Kim <minchan@kernel.org>, Oleksandr Natalenko
 <oleksandr@natalenko.name>, Brian Geffon	 <bgeffon@google.com>, Steven
 Barrett <steven@liquorix.net>, Suleiman Souhlal	 <suleiman@google.com>, Yu
 Zhao <yuzhao@google.com>
Date: Sun, 27 Dec 2026 11:23:11 -0500
In-Reply-To: <20261227122107.169580-2-matthias.goergens@gmail.com>
References: <20261227122107.169580-1-matthias.goergens@gmail.com>
	 <20261227122107.169580-2-matthias.goergens@gmail.com>
Autocrypt: addr=riel@surriel.com; prefer-encrypt=mutual;
 keydata=mQENBFIt3aUBCADCK0LicyCYyMa0E1lodCDUBf6G+6C5UXKG1jEYwQu49cc/gUBTTk33A
 eo2hjn4JinVaPF3zfZprnKMEGGv4dHvEOCPWiNhlz5RtqH3SKJllq2dpeMS9RqbMvDA36rlJIIo47
 Z/nl6IA8MDhSqyqdnTY8z7LnQHqq16jAqwo7Ll9qALXz4yG1ZdSCmo80VPetBZZPw7WMjo+1hByv/
 lvdFnLfiQ52tayuuC1r9x2qZ/SYWd2M4p/f5CLmvG9UcnkbYFsKWz8bwOBWKg1PQcaYHLx06sHGdY
 dIDaeVvkIfMFwAprSo5EFU+aes2VB2ZjugOTbkkW2aPSWTRsBhPHhV6dABEBAAG0HlJpayB2YW4gU
 mllbCA8cmllbEByZWRoYXQuY29tPokBHwQwAQIACQUCW5LcVgIdIAAKCRDOed6ShMTeg05SB/986o
 gEgdq4byrtaBQKFg5LWfd8e+h+QzLOg/T8mSS3dJzFXe5JBOfvYg7Bj47xXi9I5sM+I9Lu9+1XVb/
 r2rGJrU1DwA09TnmyFtK76bgMF0sBEh1ECILYNQTEIemzNFwOWLZZlEhZFRJsZyX+mtEp/WQIygHV
 WjwuP69VJw+fPQvLOGn4j8W9QXuvhha7u1QJ7mYx4dLGHrZlHdwDsqpvWsW+3rsIqs1BBe5/Itz9o
 6y9gLNtQzwmSDioV8KhF85VmYInslhv5tUtMEppfdTLyX4SUKh8ftNIVmH9mXyRCZclSoa6IMd635
 Jq1Pj2/Lp64tOzSvN5Y9zaiCc5FucXtB9SaWsgdmFuIFJpZWwgPHJpZWxAc3VycmllbC5jb20+iQE
 +BBMBAgAoBQJSLd2lAhsjBQkSzAMABgsJCAcDAgYVCAIJCgsEFgIDAQIeAQIXgAAKCRDOed6ShMTe
 g4PpB/0ZivKYFt0LaB22ssWUrBoeNWCP1NY/lkq2QbPhR3agLB7ZXI97PF2z/5QD9Fuy/FD/jddPx
 KRTvFCtHcEzTOcFjBmf52uqgt3U40H9GM++0IM0yHusd9EzlaWsbp09vsAV2DwdqS69x9RPbvE/Ne
 fO5subhocH76okcF/aQiQ+oj2j6LJZGBJBVigOHg+4zyzdDgKM+jp0bvDI51KQ4XfxV593OhvkS3z
 3FPx0CE7l62WhWrieHyBblqvkTYgJ6dq4bsYpqxxGJOkQ47WpEUx6onH+rImWmPJbSYGhwBzTo0Mm
 G1Nb1qGPG+mTrSmJjDRxrwf1zjmYqQreWVSFEt26tBpSaWsgdmFuIFJpZWwgPHJpZWxAZmIuY29tP
 okBPgQTAQIAKAUCW5LbiAIbIwUJEswDAAYLCQgHAwIGFQgCCQoLBBYCAwECHgECF4AACgkQznneko
 TE3oOUEQgAsrGxjTC1bGtZyuvyQPcXclap11Ogib6rQywGYu6/Mnkbd6hbyY3wpdyQii/cas2S44N
 cQj8HkGv91JLVE24/Wt0gITPCH3rLVJJDGQxprHTVDs1t1RAbsbp0XTksZPCNWDGYIBo2aHDwErhI
 omYQ0Xluo1WBtH/UmHgirHvclsou1Ks9jyTxiPyUKRfae7GNOFiX99+ZlB27P3t8CjtSO831Ij0Ip
 QrfooZ21YVlUKw0Wy6Ll8EyefyrEYSh8KTm8dQj4O7xxvdg865TLeLpho5PwDRF+/mR3qi8CdGbkE
 c4pYZQO8UDXUN4S+pe0aTeTqlYw8rRHWF9TnvtpcNzZw==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, 2026-12-27 at 20:21 +0800, Matthias Goergens wrote:
>=20
> +++ b/mm/vmscan.c
> @@ -1118,8 +1118,13 @@ static enum folio_references
> folio_check_references(struct folio *folio,
> =C2=A0	int referenced_ptes, referenced_folio;
> =C2=A0	vma_flags_t vma_flags;
> =C2=A0
> -	referenced_ptes =3D folio_referenced(folio, 1, sc-
> >target_mem_cgroup,
> -					=C2=A0=C2=A0 &vma_flags);
> +	/*
> +	 * Don't wait for a contended rmap lock, to keep the latency
> down. But
> +	 * a CPU that splits a huge page may hold the lock of most
> of the memory
> +	 * there is to reclaim. When about to give up, wait for it.
> +	 */
> +	referenced_ptes =3D folio_referenced(folio, 1, sc->priority >
> 2,
> +					=C2=A0=C2=A0 sc->target_mem_cgroup,
> &vma_flags);
> =C2=A0
>=20

I wonder if that sc->priority > 2 thing should just move
into a reclaim_can_trylock() helper function?

Then the big comment can live above the helper function,
rather than inside folio_check_references().

Also, this comment seems oddly specific to the one corner
case you have observed. Maybe this comment could be a little
less specific, because this bug might not be huge page
specific, either.

What if we're looking at filesystem pages that are behind
a contended mapping->i_mmap_sem?

The code in __rmap_walk_file() shows that flipping
the try_lock behavior ends up modifying the behavior
of that code, too.

Maybe the comment could be something like this?

/*
 * In order to reduce reclaim latency, skip contended locks.
 * Only wait for locks when the system gets close to OOM.
 */
static bool reclaim_can_trylock(struct scan_control *sc)
{
	return sc->priority > 2;
}

If we want to go one step further, we could also
rename rwc->try_lock to rwc->skip_contended, and
the function above to reclaim_skip_contended()

--=20
All Rights Reversed.
