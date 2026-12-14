Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.210.91.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249874;
	b=so/Y1vhZvkU6YKJ6olm1rmG7DXfanlfoV9yza4820yg72bEsIUkgJn7l0D20Urvd7b9O
	 87Um6BV2z7ZvxUm0AG6dffu0xWSxTvq+OwhgBWr8WR/NFvRVM8vEwbRj0Mmcb0mBw7cyt
	 lzTMUhAdBpQtna6Ay4fGIUZV/Mfz2Zbc2IT9BONh6KXOc1zFPOKu+WzxEdcLVeYYfe2wW
	 dHLTj8b4Hghn2cwUVtl2OplU9D7CL/vSlAf3A2Ci3NeSIVjsiBXguTagFAm8SGHrAWNmf
	 Bp0WwlnTwxMlV7/k29lpnwDbH4rFp6SIGkdDJtJMr3o5gkdDF+tMmVnjbURGflVgSFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249874;
	h=DMARC-Filter:Received:Received:Received:Received:X-OVh-ClientIp:From:
	 To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=m0bp9Te7dnavRNccoc1DDAxjZe1e8Mk9NdJoA47hW8U=;
	b=geSqj6C54H0eifmX6+Ch5kXAkESYQYWRoZ1IgWz31KzDs4snouqiVrovEI++Ex6hUhu4
	 lhzSbEjYBjrxHawelEXFgxZfkkv1zkLoRsatJ8wWewIXBe6lL1yr+vLUjYk9vjkwX5lq5
	 YiPtDtcMpuSOV6jv60HxKwv2Dx8S6BLGqytBuOdIbVCb7j4aBNRiDpWF1I/8eYEHsN2A4
	 0be4bdtAPhjDz+fYejPHSTpvigYdfCkL0keBxw5NhF+xqjis0QACWj68KLZIYK7UGaJEg
	 WAZMgTnMK/8GDSM6wQHU3S+quvINCbmbin21DUOz78jCyer6R3cULo6yfYRMqav/ExA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=pixelcluster.dev;
	spf=pass smtp.mailfrom=pixelcluster.dev;
	dkim=pass header.d=pixelcluster.dev header.i=@pixelcluster.dev header.a=rsa-sha256 header.s=ovhmo-selector-1 header.b=wjUTGC9c;
	arc=none smtp.remote-ip=51.210.91.48
Received: from smtpout9.mo539.mail-out.ovh.net (smtpout9.mo539.mail-out.ovh.net [51.210.91.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D428606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D428606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pixelcluster.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pixelcluster.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pixelcluster.dev header.i=@pixelcluster.dev header.a=rsa-sha256 header.s=ovhmo-selector-1 header.b=wjUTGC9c
Received: from director6.derp.mail-out.ovh.net (director6.derp.mail-out.ovh.net [79.137.60.226])
	by mo539.mail-out.ovh.net (Postfix) with ESMTPS id 4jnzPP5tKyz43Jy;
	Mon, 14 Dec 2026 12:04:25 +0000 (UTC)
Received: from director6.derp.mail-out.ovh.net (director6.derp.mail-out.ovh.net. [127.0.0.1])
        by director6.derp.mail-out.ovh.net (inspect_sender_mail_agent) with SMTP
        for <arunpravin.paneerselvam@amd.com>; Mon, 14 Dec 2026 12:04:25 +0000 (UTC)
Received: from mta7.priv.ovhmail-u1.ea.mail.ovh.net (unknown [10.110.54.215])
	by director6.derp.mail-out.ovh.net (Postfix) with ESMTPS id 4jnzPP4r4lz45x0;
	Mon, 14 Dec 2026 12:04:25 +0000 (UTC)
Received: from pixelcluster.dev (unknown [10.1.6.0])
	(Authenticated sender: nat@pixelcluster.dev)
	by mta7.priv.ovhmail-u1.ea.mail.ovh.net (Postfix) with ESMTPSA id DA16CB82238;
	Mon, 14 Dec 2026 12:04:24 +0000 (UTC)
Authentication-Results:garm.ovh; auth=pass (GARM-95G001c73b1e3f-eeeb-4990-91e3-299c3c54a34a,
                    6F401B2A3A5E10C823EF55039F5B36B10068E647) smtp.auth=nat@pixelcluster.dev
X-OVh-ClientIp:141.95.41.139
From: Natalie Vock <nat@pixelcluster.dev>
To: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Matthew Brost <matthew.brost@intel.com>
Cc: Carlos Santa <carlos.santa@intel.com>, Ryan Neph <ryanneph@google.com>,
 Arun Pravin <arunpravin.paneerselvam@amd.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-kernel@vger.kernel.org,
 Thomas =?UTF-8?B?SGVsbHN0csO2bQ==?= <thomas.hellstrom@linux.intel.com>,
 Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
Subject:
 Re: [PATCH v8 06/29] drm/ttm/pool: Keep chunks self-aligned when resuming an
 interrupted restore
Date: Mon, 14 Dec 2026 13:04:24 +0100
Message-ID: <8lVuIgB_R5Cuyiv-tp7AJA@pixelcluster.dev>
In-Reply-To: <20261211065042.961733-7-matthew.brost@intel.com>
References:
 <20261211065042.961733-1-matthew.brost@intel.com>
 <20261211065042.961733-7-matthew.brost@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
x-ovh-tracer-id: 15801160768850846012
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTF5Ydvj0BzbZCneoCT8RQ5zamXonlQ1zVdgrTbgWAmm0j/eI4K4oFRzv7u+hUQ58Kz9gNhsRAiD6Ht7vj5N6ixmrTAJ6uiu+sj/JD3Nh/y9c/xJLXDlNadDH2Wm+SBWH67hGTOyK8t+tDdy2DIYpwL32SW4H1WNEKL9W4KmlVBfuaZMQis1vBlivrHLcOydrEXFUhvq3WjFUf+XfPQ0/7V71yoZ2qieHHaDq45gypaZ9MCSIgkd9KsSUankMF9w3QNasytpyf8+wxObA++VJf3900FtdHY18rB0sG1Ui42pAaQmTu41E5NQxqrKKR5tyQSwbBTTsbDrOO2iCbfmKmNTYa2VyefNpmC5cLPGfFLY2gIX+LvWVMxbdVH8broCZDS+kvy1oAaQZn11av0EdWbaIL90RXf3woKLw+C34pFApqVCrgWcRQK1pyU9rwKWQwS9AFg/hD5aJhu9NsR1Wy6jfLiWXUPdBGDZ/5uHBXpkc1wbIqTNpCh5nYFzpapsTRFSKUjhDpK7nznFVHrhDC6Jqt41P71XTQt2gc6/tVfOXHvmMCCrg/SfHnot/LjFrkn8H5ogR9qvXx57s99nGU5VRcobyGW1MCU+w5TblYTuN1kVCrlUjpLz2kc9ON2aVFDTMOm+lrR58OQwmVs4aVVhSEH9sCYSPuEKXFUDrT4MuA
DKIM-Signature: a=rsa-sha256; bh=m0bp9Te7dnavRNccoc1DDAxjZe1e8Mk9NdJoA47hW8U=;
 c=relaxed/relaxed; d=pixelcluster.dev; h=From; s=ovhmo-selector-1;
 t=1797249866; v=1;
 b=wjUTGC9cU2I3p6ijQ4i6+ZJ8lg+j8gGxtajgr9gv27TUW/YtLjgoz23ypP4LvBpLW8Jw9c+R
 Uz0Vle14FIqWx/Jqho8qi+WlcceBnL2FB1ftOq4h0d1hnEaGKfGxv9gqKg90DZyAofk5HDqrttN
 mbXPCm5pGGtGwWYFHLj0xvALUQhfLwHbN3QNiqelCUT/Z3z2HeUXrnctUab0PPQR0dkQm5FR7Do
 W1qq7BG7IfIK2OhAcxUw03dJMaBsj1hGh4lJRGVS/hxNJ/KI82F7KnFPXeZKU+E4KULlvT4VhFp
 zNMvfO3OfHiNrJ0DbBr+nRMScDRk2ENNU01qr3I1AiwuQ==

On Friday, 11 December 2026 07:50 Matthew Brost wrote:
> __ttm_pool_alloc() fills a tt with a non-increasing order walk starting
> at MAX_PAGE_ORDER, so every order-k chunk lands at a 2^k-aligned offset
> in the tt. ttm_pool_restore_and_alloc() however may be interrupted
> (e.g. -EINTR from ttm_pool_restore_commit()) and later resume
> __ttm_pool_alloc() at a non-zero offset. The walk then restarts at
> MAX_PAGE_ORDER, bounded only by the number of remaining pages, and can
> place a large chunk at an unaligned offset (e.g. an order-9 chunk at
> offset 256 after an order-8 fallback).
>=20
> That is harmless today, but upcoming defragmentation support relies on
> chunks being self-aligned to borrow whole chunks from an old tt at the
> same offset. Cap the starting order by the alignment of the offset being
> resumed at, which keeps the invariant at negligible cost: at worst an
> interrupted restore misses a single larger order.
>=20
> Cc: Carlos Santa <carlos.santa@intel.com>
> Cc: Ryan Neph <ryanneph@google.com>
> Cc: Natalie Vock <nat@pixelcluster.dev>
> Cc: Arun Pravin <arunpravin.paneerselvam@amd.com>
> Cc: Matthew Auld <matthew.auld@intel.com>
> Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
> Cc: Maxime Ripard <mripard@kernel.org>
> Cc: Thomas Zimmermann <tzimmermann@suse.de>
> Cc: David Airlie <airlied@gmail.com>
> Cc: Simona Vetter <simona@ffwll.ch>
> Cc: dri-devel@lists.freedesktop.org
> Cc: linux-kernel@vger.kernel.org
> Cc: Thomas Hellstr=C3=B6m <thomas.hellstrom@linux.intel.com>
> Signed-off-by: Matthew Brost <matthew.brost@intel.com>
> Reviewed-by: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.c=
om>
> ---
>  drivers/gpu/drm/ttm/ttm_pool.c | 14 +++++++++++++-
>  1 file changed, 13 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_poo=
l.c
> index 1b5bea248bc6..e12ec266c289 100644
> --- a/drivers/gpu/drm/ttm/ttm_pool.c
> +++ b/drivers/gpu/drm/ttm/ttm_pool.c
> @@ -964,6 +964,8 @@ static int __ttm_pool_alloc(struct ttm_pool *pool, st=
ruct ttm_tt *tt,
>  		.page_caching =3D tt->caching,
>  		.allow_pools =3D true,
>  	};
> +	pgoff_t off =3D tt->num_pages - alloc->remaining_pages;
> +	unsigned int start_order =3D MAX_PAGE_ORDER;
>  	gfp_t gfp_flags =3D GFP_USER;
>  	pgoff_t caching_divide;
>  	struct page *p;
> @@ -985,7 +987,17 @@ static int __ttm_pool_alloc(struct ttm_pool *pool, s=
truct ttm_tt *tt,
> =20
>  	it.gfp_flags =3D gfp_flags;
> =20
> -	for (it.order =3D ttm_pool_alloc_find_order(MAX_PAGE_ORDER, alloc);
> +	/*
> +	 * Keep chunks self-aligned (an order-k chunk at a 2^k-aligned offset):
> +	 * the order walk below is non-increasing, so that holds as long as it
> +	 * starts at an order @off is aligned to. @off is only non-zero when
> +	 * resuming an interrupted restore, which would otherwise restart at
> +	 * MAX_PAGE_ORDER and could place a large chunk at an unaligned offset.
> +	 */

This somewhat of a more general comment and applies to more of the
series, but the comments in a lot of places are fairly wordy but end up
mostly just re-explaining what the code does (I'm assuming you used
LLMs for a lot of this series?).

=46or example, this comment here could simply be replaced with
/* Defragmentation relies on page offsets being aligned to their size */
and convey more useful information (the reason why placing chunks at an
unaligned offset matters in the first place wasn't mentioned in the
original comment at all!)

Natalie

> +	if (off)
> +		start_order =3D min_t(unsigned int, start_order, __ffs(off));
> +
> +	for (it.order =3D ttm_pool_alloc_find_order(start_order, alloc);
>  	     alloc->remaining_pages;
>  	     it.order =3D ttm_pool_alloc_find_order(it.order, alloc)) {
>  		/* Acquire a page (pool / system) for this order. */
>=20




