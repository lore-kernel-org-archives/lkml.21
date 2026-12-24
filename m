Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114479;
	b=zfm5pbGgtoR5QS5Y0s6HYvL7mEvm65FBUGtERwVw0Dj9TqgXSl74r3L813XtW04TwJ34
	 Z3Yf9Y3Tx7whuuEWhr7Q7hSJoj6zneRwdMQ9RHnuIbH2MI2igqmdkbKsnnHFvJHZzElTo
	 Pp6BLu+ZpQZo+jd+/auU4BJpuxEI0m0I2ie0HMTeF3+HZ0lSjnr3lyvSVVjATMfjEHTZd
	 botonVoWFgtS3neMSFTmc7ykfU7cfq5Boyi8/2W4n2JpurDleSeoAK/1Fx5lrZPTcnfCm
	 PqpzTn7gMIqqRMUV4TdUwYxSFGYST+0IKac52GuIthJv/YrKdRTe3xmO8gDs+8Iqi9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114479;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=WiKh5njWj+dM44vRU6ukiI2OhqZcvgeu+zwPG6+bFLE=;
	b=EcqEgcV/Q7cbfG3xnUeN7c8FmTvZO4ri8t7uw67SiuT7RuMKaQ6OF2OZLqTYrSlX4f+b
	 0d9SApZMqtck+Q/Q1wKu5f2DmJF8RqKghAIb+zAis0efptAsIIUf0ivYyRZz7FDdik1Oo
	 oHN1DuXTpiz+B8ir2ohnidwpVK10Y+JYBTCWKEciJ6B7+sSz8yw2345JGPt8fS68eDNeX
	 kTXNRk5PNVlFjMxwdO3f5FvRzxl7g1BmmW21sx+oDkjxEfGYOUSXkIVn+HBjxabZvukle
	 sPTrenfMvhUBuWaxGuNDlGZsTFFUPamgWtWHo8LYCXwwUousKFSpLu6J9MXAhd+PxGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=vRnavkxD;
	arc=none smtp.remote-ip=79.135.106.117
Received: from mail-106117.protonmail.ch (mail-106117.protonmail.ch [79.135.106.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84167606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:14:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84167606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=vRnavkxD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798114475; x=1798373675;
	bh=WiKh5njWj+dM44vRU6ukiI2OhqZcvgeu+zwPG6+bFLE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=vRnavkxDdX3odYJdweG3vJMQ3S8fc4qs3rFVwALVqBfu61xsKCZoURpMMLSHLRkfp
	 RsePGghXuOAyfUqBQnOrAGUdXQ7LzfbnNULgmDpmWoz3uuiif1hI6hJC1SUxLtSWAH
	 qDtQf5TJmphwfyLbsnZg9ObZWt8b594pyi1qcQDjMUIcWO5MICWP99C8J33HrWYK96
	 wp5dGXCXxn7sY2ccSZyaHbJDESPfIpBcgHc82yjwNFOBCXujNLNftdHi6lQtPz+oi3
	 13CLLpMNrILKGU3QY9aiKALFqHF4vksyyERU1UvPkc73P7uO8HIVfL8lStmywb6N2z
	 UP4iHySkXm6Fg==
Date: Thu, 24 Dec 2026 12:14:28 +0000
To: Damien Le Moal <dlemoal@kernel.org>
From: Miroslav Cimerman <mc@raidlab.org>
Cc: Jens Axboe <axboe@kernel.dk>, "Martin K. Petersen" <mkp@kernel.org>, Hannes Reinecke <hare@suse.de>, Bart Van Assche <bvanassche@acm.org>, Christoph Hellwig <hch@lst.de>, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 1/2] block: reject writes past the zone capacity before plugging the zone
Message-ID: <o8pRywLAJZVqD4Irs1Z_vZhcG9FIDMRVw3J3bggnnebVX1UZr7OJ6vXSIE5GqJ6H2DXDmyPvz_HyYk62bX-3RI-1BqVEEuN0ZwOVQbKyx68=@raidlab.org>
In-Reply-To: <f0d79ab0-0a6e-4652-8fcd-0c6e75afa387@kernel.org>
References: <20261223211516.2422186-1-mc@raidlab.org> <20261223211516.2422186-2-mc@raidlab.org> <f0d79ab0-0a6e-4652-8fcd-0c6e75afa387@kernel.org>
Feedback-ID: 232820807:user:proton
X-Pm-Message-ID: 84ad6ee59c12a5b0dfaab1037b573e514487c84a
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Damien,

Damien Le Moal <dlemoal@kernel.org> wrote:

> On 12/24/26 06:15, Miroslav Cimerman wrote:
[...]
> > +=09/*
> > +=09 * A new zone write plug takes its write pointer offset from the fi=
rst
> > +=09 * BIO. So fail a BIO that starts past the zone capacity before get=
ting
> > +=09 * a plug.
> > +=09 */
> > +=09if (offset >=3D disk_zone_capacity(disk, sector - offset)) {
>=20
> The "- offset" is not needed here.
>=20
> With that removed, looks good to me.

The helper doesn't do what it says it does in case the last zone is
smaller than the rest:

disk_zone_capacity(disk, sector) {
=09if (sector + zone_sectors >=3D get_capacity(disk))
=09=09return disk->last_zone_capacity;
=09return disk->zone_capacity;
}

A         B (last)
|-16 MiB-||-8 MiB-|

With an offset of 15 MiB into A, it returns B's capacity:
15 + 16 >=3D 24, so we get 8.

So if we removed the "- offset" it would EIO correct I/O.

I'll fix the helper in v6 and drop "- offset".

Miroslav
