Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975105;
	b=lsWusR63sSe+naZYVYxS28LNM68iBSvdWHMczPx4CbzVpifq3VU64I2Y8DdwVnh1cmio
	 runSzESDHJ5Bn9lfpv4bvdjEsf+Hd4H8NW+hZohtCkMTRKZ1bJRrydnHWuLQtGFAUBhwC
	 YTXmZlTFK6qs8X8Suu9NKw1yhpbq5fJYTViPoBoq8+5BMhgD+zHe9diAaCJPrLbm6FMKL
	 U3OGi+qLKVvETzbWoXvhtSD6FizSACGWrEqG8PbWYw7ujcgL/e37cfccjN3pL33ia+6qa
	 /tkzar6wFuypFx72G7vG/Aa9Q8EJb7aiCNVee5p0JySbbcefrA9jR6q8Z8oKkqGnHjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975105;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=o8D06sMEfvMEszRvovYa7ZLJqsaf5EDrxgR4WDwiahY=;
	b=TdDQvrn0FVw2e31LNkof8ehEWhSWy8IDEMKNA1N2zUOu/h4L4/9NX001abJ9LwihmRtt
	 G2J8GPQbrePk5GRXSGOQVpXAz0xxC7fS+LuMj7nbnJPmnmkgDRuPRro7gTKZZ9BW9+J+W
	 kucsgK3NGxvqR7RD5QHrMi46buwyyC3X6dYjcTC6svefMAhWYsNI2qvrpIDHWsMBl105F
	 u6rGbZltzkptIDSTWKD/n0sMPg+vFtzs80ceeYHzIyBuHJ+eUEcCtZ2hUz14E9A7jSLQF
	 rIUCr38M8iBwJxCM1NfElCbi+4M5VXYPR4yQ72U3FNhGOZMZfIWhQnDdLBGPmBRb5BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JVnTgKMW;
	arc=none smtp.remote-ip=95.215.58.210
Received: from mta1.migadu.com (out-210.mta1.migadu.com [95.215.58.210])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75756606A33E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:45:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75756606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JVnTgKMW
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=TxnIqHoCsq8lwm3aBBhM1n6vBcwQp82VYV7kc5KFgQA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796975102; v=1; x=1797579902;
 b=JVnTgKMW8PluFBDbdQY+yUuPp62sRoYXWVSDaYA/n5B+YG4BBlkKqa1jEe5z9DBilPAt+t85
 KF/nqHej4WaeIaIarBP+oroYSv3Sruz/cQUbHQrDm5uB3cS30lOIOFIbkW9EpyoDkc2i2rdr+W5
 sQrovwqMaA01z8aECtKcNOic=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id dfdc3cf12d4340cb;
	Fri, 11 Dec 2026 07:45:01 +0000
X-Mizu-Trace-ID: dfdc3cf12d4340cb
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v3] ipc/shm: fix SHM_HUGETLB size overflow in newseg()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261211064748.759170-1-vernon2gm@gmail.com>
Date: Fri, 11 Dec 2026 15:44:43 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 David Hildenbrand <david@kernel.org>,
 akpm@linux-foundation.org,
 osalvador@suse.de,
 manfred@colorfullife.com,
 dave@stgolabs.net,
 nao.horiguchi@gmail.com,
 Johannes Weiner <hannes@cmpxchg.org>,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,
 Vernon Yang <yanglincheng@kylinos.cn>
Content-Transfer-Encoding: quoted-printable
Message-Id: <07FE02B7-62C4-46C9-A2E8-90E634CAF901@linux.dev>
References: <20261211064748.759170-1-vernon2gm@gmail.com>
To: Vernon Yang <vernon2gm@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 11, 2026, at 14:47, Vernon Yang <vernon2gm@gmail.com> wrote:
>=20
> From: Vernon Yang <yanglincheng@kylinos.cn>
>=20
> Two missing size overflow checks on the SHM_HUGETLB path in newseg()
> allow shmget() to create invalid shared memory segments:
>=20
> 1. hugesize =3D ALIGN(size, huge_page_size(hs)) can wrap to 0 when
>   huge_page_size(hs) > 16 MiB (e.g. 1 GiB) and size is near SHMMAX.
>   This creates an unattachable segment backed by a 0-byte inode with
>   no reserved hugepages while charging ns->shm_tot.
>=20
> 2. hugesize is passed to hugetlb_file_setup() and assigned to signed
>   loff_t inode->i_size without checking MAX_LFS_FILESIZE. With
>   SHM_NORESERVE and hugesize > LLONG_MAX, hugetlb_reserve_pages()
>   succeeds and leaves an inode with a negative i_size.
>=20
> So check for ALIGN() wraparound and (u64)hugesize > MAX_LFS_FILESIZE =
in
> newseg(), returning -EINVAL for both.
>=20
> Fixes: af73e4d9506d ("hugetlbfs: fix mmap failure in unaligned size =
request")
> Closes: =
https://sashiko.dev/#/bug/linux-839d5886-6759-40eb-860b-64bf7599f112
> Signed-off-by: Vernon Yang <yanglincheng@kylinos.cn>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

