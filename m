Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=96.67.55.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798393591;
	b=R4CBmjG/hHUyVndHttDoy5dKn1FmKrlvMZp7VvNKSrGEhyILNqubDakQ6uEqyO2nyDas
	 J/IUa/hEn6cM41JSdJtWJsCW42U/f+rBcFl4HpsqyUybMqTwjQDgN8odIwJUqc2rbg+eo
	 bcNRA3oHLD54Vaxlpzm6u/sB6zmPJYoEoZallpPUx1I157hWlPebGjhDtDbpOj1lcoO/w
	 B+u5TW+E9Qmo68646lQWwe8FItTufKcNOemAlr2zPEwfW6BW0Iwqh/HYNcHE/avPZwR0Z
	 VchK2RElhNa6tB+WstN8bksFNzg/QMFOrrQ65xI0Re/qHubrOrEgmqSCIGn8ur2IwXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798393591;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=FZhBvwxLj3GJKtoXQjKULJzsb7M5IaaLjkAPN4ebZck=;
	b=M23LpL782ZVHzAGeH6mUlh7DELWBdDPcjJdq3TLs1Tf1KE5rPijEKSCcn4+2o9pXKXI6
	 zk18+fG7RR4TEpKWre5VA/pXd8+6Lm7s9o/4NxrzmV6TMU1SWFpVh8YIp6vYKx8cI7Zka
	 NDyDvOQdagJYqGAjTzu6jWVl7d3ForZm4o/asI7GTjJ2rLh3u4gycPxVnRUokhpFFM7F5
	 Ggio3pFF2bDrrgcKqo8PtaCg6QvSLBMoSAKWS6auZAEggUTHjEFQbHJnkXZ2FJnv3L1mA
	 Zl3P10jeMWMNcb2BN6/D4zzUQ6yOw7J7rBhTLJH9rasVO6yOq7EjZWNBjYfxl3wPCSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=surriel.com;
	spf=pass smtp.mailfrom=surriel.com;
	dkim=pass header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=nkLy8nwF;
	arc=none smtp.remote-ip=96.67.55.147
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E14606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 17:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2E14606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=surriel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=surriel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=nkLy8nwF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=FZhBvwxLj3GJKtoXQjKULJzsb7M5IaaLjkAPN4ebZck=; b=nkLy8n
	wFLlviKloQLGF56D9Z7mH98Y3vARmCBg5NQDDsFE/ieeD9uVtOPP8cFitREuH0zM7CyBCH8G2u1PE
	0yBjukhY+dipPsnYvSA3HcHj7Jbm9NnUlosuSgMTAL8IuPttdLON+Bh2ABmMqjpoJ693DsKAnvDA0
	Z7SvyYr6oFlI4mqxqw4MP0SHEtOwgGsEtgKceZ7c2qleNbJBlHSUHps7/th/z/U/DQS4uvHI+V1cu
	R/L4D3j4sjpPVTaG+Y52zkfvLWd5sA5aq+GBWCKChhJ3yxmik1H/7bE9xvny/1Qdg/lNtvGkpLgCl
	kC6b3O9jDJ10cvR2XShfCudweaaw==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.1)
	(envelope-from <riel@surriel.com>)
	id 1xhsJg-00000009H0M-2561;
	Sun, 27 Dec 2026 17:45:56 +0000
Message-ID: <fd518f74155defa2723cb6f5e6d4ce4d9545353a.camel@surriel.com>
Subject: Re: [PATCH 2/3] mm/mglru: don't let a page held by another CPU pin
 its generation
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
Date: Sun, 27 Dec 2026 12:45:56 -0500
In-Reply-To: <20261227122107.169580-3-matthias.goergens@gmail.com>
References: <20261227122107.169580-1-matthias.goergens@gmail.com>
	 <20261227122107.169580-3-matthias.goergens@gmail.com>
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
> @@ -5252,6 +5252,18 @@ static int scan_folios(unsigned long
> nr_to_scan, struct lruvec *lruvec,
> =C2=A0			else if (isolate_folio(lruvec, folio)) {
> =C2=A0				list_add(&folio->lru, list);
> =C2=A0				isolated +=3D delta;
> +			} else if (gen !=3D max_gen) {
> +				/*
> +				 * Raced with another CPU, which
> needs the
> +				 * lru_lock to take this folio off
> the list.
> +				 * Until it gets the lock, don't let
> the folio
> +				 * pin this generation and hide all
> the younger
> +				 * ones from reclaim.
> +				 */
> +				int new_gen =3D folio_inc_gen(lruvec,
> folio, gen);
> +
> +				list_move(&folio->lru, &lrugen-
> >folios[new_gen][type][zone_idx]);
> +				skipped +=3D delta;
> =C2=A0			} else {
> =C2=A0				list_move(&folio->lru, &moved);
> =C2=A0				skipped_zone +=3D delta;

Similar comment as on the first patch.

Your comment describes one specific failure mode,
which happens today, but in the future might be
slightly different.

That comment could be more generic, maybe
something like this?

/*
 * The found page is in the middle of being promoted.
 * Reclaim from the next higher generation.
 */


--=20
All Rights Reversed.
