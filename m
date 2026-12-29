Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=96.67.55.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798502475;
	b=ekeVfNT+Vq0Ppb8Yl7jOIyasYmSm6rNPMPL2EL7e/gW3aAgUtAWSLHO+gPgKCl0WHAvB
	 KDOKAe83AgpldihJgOdP9J9tAU5zuK6kLuXQyagiAHi0yyq7OuLkdQLPeIoDl+NjQ2eBR
	 liRK/kUpkRGhFCQLT0hEnxiZW+kEFutHqzpos90Ee2xfYv/MTtqEd5xRdQyUh6qK7ZSiQ
	 T/WltS6GTNLfj4bd20nweior3Jdu/mYCa2tZvP55RcFIRIFBUjdyLLZthQNDL/GvbugF3
	 Lm5987rp0M/PF463oA0w+a9Ozpm3Mll+GpsotjO280Wj8j04EOlAkEzsKPxitXn1nWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798502475;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=V6lULpJPZ46HFypglcgmA9DJD1G+b3zEZogeenWXZgU=;
	b=ua8Qu0APr89SVZO5xkwL7WbwISnygVh8FbPR3Z44OByfdNd/XPTVdG7PQhSRmA0HUmfK
	 dV0w3jEofZE0zzvzNq+BfZHel6odrvk7EqEpw90t+CM+tmKJK65meT2heDhL5Fj3+8PjS
	 +B4nJFcCjdPcU5i6XRhSMM01/Ke/aBrp7zjltP9XdfoZeiwm2V4HzibETnk37nkX8ICiQ
	 FBcWHPTpNBY00P4s56L/Ggo7sDWnRWqEm2oL8vxLWfoD22eoLgCUFhcbPJUl0GLHMEcKy
	 EFq2LT53crU0yWLr3rhQtj2CP3kVpyNiSkzehq88q513eMp3WW0w30rgRFDPF39V6Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=surriel.com;
	spf=pass smtp.mailfrom=surriel.com;
	dkim=pass header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=W3B3p9Sf;
	arc=none smtp.remote-ip=96.67.55.147
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE571606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE571606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=surriel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=surriel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=W3B3p9Sf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=V6lULpJPZ46HFypglcgmA9DJD1G+b3zEZogeenWXZgU=; b=W3B3p9
	SfMmLu27kHQuud0rN1kvvwA8IjXFt6tVbibqKRZj4czvlUGL0iZ3mSdr0BEzWklVEoAft/zJSrOaI
	RkmigNGy1yUexU2QUUra32RhPBrDrYq1ofGeA7fMxLGLzAp/sCZLykxBSuAenD8LhkjTd6ezcGL8d
	qkESAmTKgQIeU3n79S25aaCom/SxoLp9wFKxX4FNcQ6t7HqmWgN//Nhjb4e6Rchggk2Kp+CpvuZEw
	rlH6WTdFZJfxC7ZKEv/lG4gRI9kJmTms32dpF65P0gkkH9BkK5cMEW3YpW5sPoeEzjI1B5xMtzACp
	UcrvDXnbL0UqZVZkjj1Oxf+1bJ8A==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.1)
	(envelope-from <riel@surriel.com>)
	id 1xiKdf-00000009s6J-2XFK;
	Tue, 29 Dec 2026 00:00:27 +0000
Message-ID: <cd126f77379fc97ee1c340c1cc40181202505e89.camel@surriel.com>
Subject: Re: [PATCH 1/3] mm/vmscan: wait for a contended rmap lock before
 giving up on reclaim
From: Rik van Riel <riel@surriel.com>
To: Barry Song <baohua@kernel.org>, Matthias Goergens
	 <matthias.goergens@gmail.com>
Cc: akpm@linux-foundation.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,  David Hildenbrand	 <david@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett"	 <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo	 <harry@kernel.org>, Lance
 Yang <lance.yang@linux.dev>, Johannes Weiner	 <hannes@cmpxchg.org>, Michal
 Hocko <mhocko@kernel.org>, Qi Zheng	 <qi.zheng@linux.dev>, Shakeel Butt
 <shakeel.butt@linux.dev>, Kairui Song	 <kasong@tencent.com>, Axel Rasmussen
 <axelrasmussen@google.com>, Baoquan He	 <baoquan.he@linux.dev>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Minchan Kim <minchan@kernel.org>,
 Oleksandr Natalenko <oleksandr@natalenko.name>, Brian Geffon	
 <bgeffon@google.com>, Steven Barrett <steven@liquorix.net>, Suleiman
 Souhlal	 <suleiman@google.com>, Yu Zhao <yuzhao@google.com>
Date: Mon, 28 Dec 2026 19:00:27 -0500
In-Reply-To: <CAGsJ_4zezi+HyztTteNKD=AarNYVTPe+wdUwmy+1Gohzu=GNPg@mail.gmail.com>
References: <20261227122107.169580-1-matthias.goergens@gmail.com>
	 <20261227122107.169580-2-matthias.goergens@gmail.com>
	 <CAGsJ_4x4C3fZjPFKfecu+MRwJkJ2S4X3k8TLu3Qqgdq7Dj2f8Q@mail.gmail.com>
	 <CAGsJ_4zezi+HyztTteNKD=AarNYVTPe+wdUwmy+1Gohzu=GNPg@mail.gmail.com>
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

On Tue, 2026-12-29 at 07:54 +0800, Barry Song wrote:
>=20
> However, the fix might introduce a regression in workloads where rmap
> lock contention is rare and we would rather skip contended folios
> and quickly reclaim other folios. On the other hand, adding a counter
> to detect whether reclaim is stalled due to rmap lock contention
> seems like overengineering.
>=20
> Could we wait for the rmap lock only at sc->priority =3D=3D 0?
> This would address two concerns, at least to some extent:
>=20
> 1. Unnecessarily blocking on the rmap lock at priorities 2 and 1.
> 2. The potential impact on kswapd, as pointed out by Sashiko.
>=20
> Would priority 0 alone be sufficient to fix the issue you reproduced?
>=20
Speaking of rare, how often do we reach priority 2, anyway?

The kswapd thing needs fixing, but priority 2 might be a sane
threshold for switching direct reclaim to waiting on locks?


--=20
All Rights Reversed.
