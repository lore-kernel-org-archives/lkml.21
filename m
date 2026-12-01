Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156097;
	b=joZ0WCQtobMP15AnwbGS97O0/pAPr9MCZPv2yBfj1j1K5KqXgRA0C8xxEkr4d+5W3eCB
	 KKXR+2fLS6Qs+GaSW3A6QLpCY6LN1jbOzGFLXQvyHyWtrTiP9GLvlkEFn1bXl5jY0eTtQ
	 K6LGls21sIcKcelafgq3YEX6xTxH9vCmbdoTeAbtLsa/KDNW6ucw4FsqVnqfaM7RpTbss
	 Lse01ndaCmLJQqOloJrOE6FM8ozDDesBG4nPCsXFnOatfjWgYWMSExSd/fNxr3DjyrftV
	 IP5vxbC1visUXPUd8qS7gJIDArrjw1oG6FvZHv3ZgH9ew+xcezHEBcCpynsSkPxVy8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=GNRkiNHyAha/QqwHLkNIvVI8vYNQ2wFAEChQ7sYVw4g=;
	b=4U6xvuPRiCAp8zWTTmFYQ05lLZnIa031RiEsP2tWRsUp/XLWuSKWG23tn/ne1G8OAhLM
	 rAXX5Bevw2cln5YSEbxUbzfCTXBH2PrDVmc3lE8PHyzeH7GoPrjq2SZDgM1APxpr8dUjm
	 opeCtvLAA19TpwywQ2F4iasoPnVZ2grEbX4Hek0+Aw1AwvcyPxD217hLIH4BArZLe2GRQ
	 9FVWhceFJbJLrFJ7OegsPD6jmTRILnwO6ebVgMlsijeOMUtLQU7rRmuKJSbaDHokfAjAP
	 KCB/hEeEaCRkWaygRJ8n+8ga7uadj3h6vuc+6MpVMI248DNfcVcIReSbBmEGzvIzrig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=soleen.com;
	spf=pass smtp.mailfrom=soleen.com;
	dkim=pass header.d=soleen.com header.i=@soleen.com header.a=rsa-sha256 header.s=google header.b=cIQbng2p;
	arc=none smtp.remote-ip=209.85.221.178
Received: from mail-vk1-f178.google.com (mail-vk1-f178.google.com [209.85.221.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C0F2606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 20:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C0F2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=soleen.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=soleen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=soleen.com header.i=@soleen.com header.a=rsa-sha256 header.s=google header.b=cIQbng2p
Received: by mail-vk1-f178.google.com with SMTP id 71dfb90a1353d-5ee3e658c70so4084476e0c.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:14:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=soleen.com; s=google; t=1796156096; x=1796760896; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GNRkiNHyAha/QqwHLkNIvVI8vYNQ2wFAEChQ7sYVw4g=;
        b=cIQbng2p5lPo6mnbnqnnKtArTp6opaJOnGXs4IJux1NkRg0EWiDKq9+48OknfS/YZD
         45xG2M8/XEX+CcdFBVhMm0FLcpL1mMkAjGbpU4RXJVpuUPwHQcNJ8iqS+bQLwic1BRKM
         GhciPCVnFiAagiCktbHsesQG9V929mpf0q6JnUJYhXqFssNFB0ockhqpPJZVD9M1rGf4
         gtranUe2+4AXPxRlD5vv+b1XvQHry0Oyxom8KbMm/kh1l0djxQP9wnS4gRJdogCdNTrP
         vTsDjem+J+aaZEBvWTQ4Mh0TKFo64VEoX+a/mtTZpG++cu+4UiBsZoMIZp/Knkv7Rgz+
         MJlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796156096; x=1796760896;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GNRkiNHyAha/QqwHLkNIvVI8vYNQ2wFAEChQ7sYVw4g=;
        b=tVcADGVvGUpdAV3QPAHMlGWlAGQJ10Y184gJ3f122D4yF8Z8UfhHVlZHdwx9wKCHHq
         QBgrGOcdz0AAY1x8xfPol6sokzuura5L+Di2GLiyr8AIGfWYlENavwGeI65QggclqH7Y
         ERJ2DQlQmDuuMp9faNHfsG1AYakNcEROMDKPmh/NT4VLy+z/eQlBWpW4/CXdmESXi99I
         Z5AfOAvoG5F3mrcNDlLvi3i76/5fA2lWKxR1JetA4VG69ji+52AMtMlg1ZTSuUKogS9V
         9/w3ZjIB7z/qHdSugMExlqsrMF8OIySY3YtY7qC4HEGmowzv6aO3LV5n2lCODrDH6LWH
         GMhQ==
X-Forwarded-Encrypted: i=1; AL+hErGwqavAT0KIHMxZH11gQGJBnuuCUjvm2/rhq5pqNpDFzlSFO7nqNO06WjIiFVcQgtEUy33vqKYBFftZOD0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/7YSssqOfChra5efgBT4LMFFO1IhylexjzznrRzNNRuVR1ep10
	6iPoYqCEHfH16vXZcNv1rbnMPgxbcfZQaQHa0GmHfX0Ek0a//jzq9MBSjmLnaKN4tlg=
X-Gm-Gg: AZFdTZcZ1Id1v9tdkfWrPQLVgp5YoXE2Ipd+9IBYMa8dmoLse7h7iY7oyEOA2/+PB9K
	OlJCqLg9fhzdSVpWhsX5PR8HjsNlszzSsZqejaWywkRtpud5h6Gg3FsTwDJcw6AgBIYSuNRNfm+
	7Eua7ow0UkTKk0ZczPxgJjaF3RxAwjUNGvst8G/iyonZeFa5M1CD5qKTbRhNKpc9UeB5NDALfy3
	A8P7fMDuO+yWktSut731igp1n/5i1cARVzk0xDmoc2R9A8aRM+vLH9kbWYjpYvIuoyGn5RnyiZ0
	AwN8Ofd4njihr//NyxrSsjFZ0npoxabmicwblnfL6WRM7KmIEoY/q0j28TzsS/HsuN5hav95ms/
	EqStlxJkqpswwUugh9p/OfB9lNIey++B9JUae1JQFZuZM9KuOV9A0BZMhAxquy3Hm/+0AXminx7
	QjiQEI2G91dUmrRI4HmZAw7a+ZivgFh4JKdTgZW0fX/Rs5+lfCzVrYI/t0UOORUbXfhwZnFKVFy
	4kW1h9Vit6p1NNqPuGCRMEBP1Esjp5Bvnk6sjQjuINfXp0lqa/LNyBlirf8D3+qASu5vIxybr4q
	msrtahhlAAwZh2EZYrUrH61XWgQ4wZdSHHxHyWAtpxpx7gjt4yLajHtGDx3z1xKK8JX9l5GB3Ps
	2D2KU2mNzr8fKPwTOdTPDFoA+hmAmJpc=
X-Received: by 2002:a05:6122:792:b0:5c7:a9ee:dcfb with SMTP id 71dfb90a1353d-5ee8aeb7fcemr26067919e0c.5.1796156096275;
        Tue, 01 Dec 2026 12:14:56 -0800 (PST)
Received: from localhost (57.233.150.34.bc.googleusercontent.com. [34.150.233.57])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6df8a29csm38364884241.5.2026.12.01.12.14.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 12:14:55 -0800 (PST)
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
Date: Tue, 01 Dec 2026 15:14:54 -0500
Message-Id: <DN9O72N2S60H.163WY2UQOKKLG@soleen.com>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Miaohe Lin"
 <linmiaohe@huawei.com>, "Naoya Horiguchi" <nao.horiguchi@gmail.com>, "Mike
 Rapoport" <rppt@kernel.org>, "Pratyush Yadav" <pratyush@kernel.org>,
 "Alexander Graf" <graf@amazon.com>, "David Hildenbrand" <david@kernel.org>,
 "John Hubbard" <jhubbard@nvidia.com>, "Peter Xu" <peterx@redhat.com>, "Xu
 Xin" <xu.xin@linux.dev>, "Chengming Zhou" <chengming.zhou@linux.dev>,
 "Kairui Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, "Qi
 Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>,
 "Wei Xu" <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Zi Yan" <ziy@nvidia.com>, "Matthew
 Brost" <matthew.brost@intel.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>,
 "Byungchul Park" <byungchul@sk.com>, "Gregory Price" <gourry@gourry.net>,
 "Ying Huang" <ying.huang@linux.alibaba.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Michal Hocko" <mhocko@kernel.org>, "David Rientjes"
 <rientjes@google.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Harry Yoo"
 <harry@kernel.org>, "Hao Li" <hao.li@linux.dev>, "Christoph Lameter"
 <cl@gentwo.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Chris Li"
 <chrisl@kernel.org>, "Kemeng Shi" <shikemeng@huaweicloud.com>, "Nhat Pham"
 <nphamcs@gmail.com>, "Youngjun Park" <youngjun.park@lge.com>, "Liam R.
 Howlett" <liam@infradead.org>, "Nico Pache" <nico.pache@linux.dev>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Dev Jain" <dev.jain@arm.com>, "Lance
 Yang" <lance.yang@linux.dev>, "Usama Arif" <usama.arif@linux.dev>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Dennis Zhou" <dennis@kernel.org>, "Tejun Heo"
 <tj@kernel.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Yosry Ahmed"
 <yosry@kernel.org>, "Muchun Song" <muchun.song@linux.dev>, "Suren
 Baghdasaryan" <surenb@google.com>, "Pedro Falcato" <pfalcato@suse.de>,
 "Jann Horn" <jannh@google.com>, "Rik van Riel" <riel@surriel.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, <linux-mm@kvack.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 00/17] MAINTAINERS: remove inactive mm maintainers and
 reviewers
From: "Pasha Tatashin" <pasha.tatashin@soleen.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, "Pasha Tatashin"
 <pasha.tatashin@soleen.com>
X-Mailer: aerc 0.22.0-39-g5d7784875be2
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org> <DN9NB8TKFX3K.32Q7JFRX69BHA@soleen.com> <aw8kM-3clJAUhGsU@gremlin>
In-Reply-To: <aw8kM-3clJAUhGsU@gremlin>

On Tue Dec 1, 2026 at 2:51 PM EST, Lorenzo Stoakes (ARM) wrote:
> On Tue, Dec 01, 2026 at 02:33:20PM -0500, Pasha Tatashin wrote:
>> So, we will have a data-driven removal process for the MAINTAINERS file.
>> Are we also going to have a data-driven process for adding people to it?
>>
>> i.e., if someone contributes more than X% of reviews over the last 6
>> months, will they automatically be included as a reviewer?
>
> :)
>
> Well reviewership and maintainership are both voluntary things, so I don'=
t think
> that works.
>
> But people who end up as either tend to be those who are very actively in=
volved
> so I think it'd usually implicitly the case anyway.
>
> In general this series is assigning large error bars to 'are people busy =
doing
> other stuff?' so the MAINTAINERS entries are kept accurate.

Right, I have nothing against this series; keeping the MAINTAINERS file=20
current is important.

"mm has moved to a proactive model of maintainership, and as such..."

Based on the wording, it felt like you were laying out a new process for=20
automatic, periodic cleansing of the MAINTAINERS file based on=20
participation, but I now see that's not what you're doing, it's a=20
one-off cleanup proposal.

--=20
Pasha

