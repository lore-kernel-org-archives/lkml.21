Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992474;
	b=uQQJRdHfDsUKiGDmmC294ZhozzS5liyNNlVxt4soZXQwFpns740bJXkMmmzlOSMg+Hsf
	 MngkIV5o95XTzBmVf9mcVg7jpmhd16mlaJV8WeDV0WZQ6ZGoFqD+ZsNTwwtvlwrSQz3zm
	 jYPtQyvQ4z9scmfANo7yi7Su676YkhxhZpT9zQtkWXi/l/9aNYuIBoLRPn3uSJYS6ScFj
	 IXy1V8mIgJUf9K6YHNByr/dTI9GNGEBqCNJpk/JXbZs5iFuNEsNy9sl6FZTCTNZSmPiye
	 r3IOMzzeE0MDNeGjkKhsVLRNp3Gxipv8Xksysvf2FxpYjrCFoDWP4+i8Y3Aj3d4FiUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992474;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=lYKaZQoXThlFbTqJJS1cM7oTgwgl8JTIeIeRlVk8sjE=;
	b=LtM/0+X+jcDfpBuBHe0sWWpJFW9XEZB2PU5OTAWkMnon/iaqkCBkMeBzdhT3FHssP/PW
	 JxCUFetjejnu47E0gNj+9uwYxGmCkvz0KW91O3ovQhPFw4eiMi40KojEQVgX/P/s8aV1C
	 /FNhoZsEQRYr/YgeNzP4pDqmiAUu6UTyPp7IMfWRc1RiTSA0hw+4ZZcv1R/tWPys7Vfyp
	 dyrIiJ4R8S223BnsnUIAQDu1Y0MobNxuplBw79GJv6Jc6Wp8qbnUbEIvzTZKoQJFpNVyj
	 KBsAibSIVpMA49CsGOuEAFAgeyk8TTcs2m7Wbc/zD46K+kfD3zrue8FYHf50oLhlJFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dnWLt0M7;
	arc=none smtp.remote-ip=95.215.58.69
Received: from mta1.migadu.com (out-69.mta1.migadu.com [95.215.58.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45716606A33F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45716606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dnWLt0M7
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=kFFPtwkSt8SdReZtK4fFpgs3yqh9B9Sl21F2Mx3wDh4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796992471; v=1; x=1797597271;
 b=dnWLt0M7nBde9n//JmQ6LpKfyZ7SzYFTh6UHFaU6CzXElS1k0UaLVO0R2JgIbltZSe/59/47
 vQEzwMHfcQHvTB7ZdxG9jwV05NKQj0u/kqNvywmpxh0/M/kifrWiwitlMT6dF/iRzhEEAooRYlz
 0u7ThiSCINgoZ1NdpAO8JdWk=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 9b8e512ba68c2ea3;
	Fri, 11 Dec 2026 12:34:30 +0000
X-Mizu-Trace-ID: 9b8e512ba68c2ea3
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
Subject: Re: [PATCH v3 1/7] kmsan: encapsulate per-page metadata access
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <CAG_fn=Wu1Z9OzzNQM8EkvkZvkLSrmGt6HSaGjiFgy5G_z5kkVA@mail.gmail.com>
Date: Fri, 11 Dec 2026 20:09:57 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Marco Elver <elver@google.com>,
 Dmitry Vyukov <dvyukov@google.com>,
 Chris Down <chris@chrisdown.name>,
 David Hildenbrand <david@kernel.org>,
 "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Zi Yan <ziy@nvidia.com>,
 Joerg Roedel <joerg.roedel@amd.com>,
 Lu Baolu <baolu.lu@linux.intel.com>,
 Pranjal Shrivastava <praan@google.com>,
 Ketan <ketan.kishore@oss.qualcomm.com>,
 Mostafa Saleh <smostafa@google.com>,
 Sang-Heon Jeon <ekffu200098@gmail.com>,
 Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Sashiko <sashiko-bot@kernel.org>,
 kasan-dev@googlegroups.com,
 workflows@vger.kernel.org,
 linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 linux-mm@kvack.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <BD7AE50E-F62D-477E-BF8E-F60DF311B061@linux.dev>
References: <20261119065812.89959-1-songmuchun@bytedance.com>
 <20261119065812.89959-2-songmuchun@bytedance.com>
 <CAG_fn=Wu1Z9OzzNQM8EkvkZvkLSrmGt6HSaGjiFgy5G_z5kkVA@mail.gmail.com>
To: Alexander Potapenko <glider@google.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 11, 2026, at 19:43, Alexander Potapenko <glider@google.com> =
wrote:
>=20
>> No functional change is intended.
>>=20
>> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>> Reviewed-by: Chris Down <chris@chrisdown.name>
>> Tested-by: Chris Down <chris@chrisdown.name>
>=20
> Reviewed-by: Alexander Potapenko <glider@google.com>

Thanks.

> (feel free to only fix the nits if you respin a v4)

Will do.

>=20
>>=20
>> +static __always_inline
>> +struct shadow_origin_ptr __kmsan_get_metadata(void *address, =
unsigned int mask)
>=20
> Nit: Can this be named kmsan_internal_get_metadata() instead?

OK.

>=20
>> +{
>> +       struct shadow_origin_ptr ret =3D {};
>> +       struct page_metadata meta;
>> +       struct page *page;
>> +       u64 addr =3D (u64)address;
>> +       u64 origin_addr =3D ALIGN_DOWN(addr, KMSAN_ORIGIN_SIZE);
>> +
>> +       if (kmsan_internal_is_vmalloc_addr(address) ||
>> +           kmsan_internal_is_module_addr(address)) {
>> +               if (mask & KMSAN_META_MASK_SHADOW)
>> +                       ret.shadow =3D (void *)vmalloc_meta(address, =
KMSAN_META_SHADOW);
>> +               if (mask & KMSAN_META_MASK_ORIGIN)
>> +                       ret.origin =3D (void *)vmalloc_meta((void =
*)origin_addr,
>> +                                                         =
KMSAN_META_ORIGIN);
>> +               return ret;
>> +       }
>> +
>> +       if (mask & KMSAN_META_MASK_SHADOW) {
>> +               ret.shadow =3D arch_kmsan_get_meta_or_null(address, =
KMSAN_META_SHADOW);
>> +               if (!ret.shadow)
>> +                       goto lookup_page;
>=20
> Nit: Can you please add a comment here that we assume
> arch_kmsan_get_meta_or_null() always returns either both shadow and
> origin or neither?

No problem. Will fix it.

Thanks,
Muchun

>=20
> Alex

