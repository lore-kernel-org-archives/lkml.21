Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888858;
	b=kJdKJebXCsyXppqR6KLoVa6sM0iEvhHJoR+9QRqotZ9jzDoZCx1csi3N3cMXzec+idZj
	 wdm2yxDE+SS49Fk7iAC1HKUx2d17Z2ORWlO5m5KRfbDHbjaR2gql5G8Drel8cXverPzPa
	 lOsXY1Ps2NzmQqqsTnEkyuZxhgNqFk63xPFfFTYpQuseX8jvYD+D7SKkfHMFSn8NPVFP/
	 0A97slA6ZR7oTShp+BHPTCLBUL9jO8KHIgU3jwqP4YozIWNwnIizndofcc5B5PfIrWFNu
	 w/Rk4n0Mo5+bkCNEOLr4tFPtrQjnclP9UuWcX/sitQlUrTO6iD6w0UgdLphgBS33nBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888858;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=o+45KVjGYiQbJC+xckun7k1hJvVOKbSU1ieSGg1rRgs=;
	b=xQreFp+3TB2Rr2NNP5ESI3NhpBdZZTtBIOFCQ1MbwDq455rIzEuK/JdmEA6HJHjYQ7Md
	 7R8UGOJiPUxX7LOqAIyP0uIbiH7Ku7luCPqhf9AFttBOpNdVMO7mgn8JETYaUfj/Z7QyL
	 X68eQZAOosMmRQh6VpPHQ7jZUoHh8PSw481jZpryjuLjAIPYJhAsuc2piNBfuQ4Icqs+F
	 q8Lv5OfeLJslO8sKw4cNUN5rYfMOf7wNLQqZj5qL2VBkOHT6fw8Rh29/gxaOXZKO8kt3j
	 PqxOiF0aq5PTxRoxeRPpTK5OLyNDSNUu97KLEVPeu9jVyv3jFJZFDGHLQzdChZUGb5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YbJZJuqV;
	arc=none smtp.remote-ip=91.218.175.41
Received: from mta0.migadu.com (out-41.mta0.migadu.com [91.218.175.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7137F606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7137F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YbJZJuqV
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=h70q/nkKVldd16I+owgYV8RgnG1QfiuR4E1BmGzvVuc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796888855; v=1; x=1797493655;
 b=YbJZJuqVEyLA1PEw2eQwEeC0dtILN6f+7TGz5W0UDwy7KyEFFU+LZqOtvJz4sTJ1ZQo/7aMA
 Dkm4N2StzhKIsqP7JhqBQIHNsQ2Vhx13I0Aw9yppFKR40cA+El5W2nbyGhmEOxafEWYMtdDQe0c
 Vj/mIWruhnFQXept1/MajrhY=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 18548cb6874a091a;
	Thu, 10 Dec 2026 07:47:35 +0000
X-Mizu-Trace-ID: 18548cb6874a091a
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
Subject: Re: [PATCH 0/4] s390/vmemmap: Use the generic vmemmap population
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261210074221.8558A66-hca@linux.ibm.com>
Date: Thu, 10 Dec 2026 15:47:15 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>,
 Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Luiz Capitulino <luizcap@redhat.com>,
 "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org,
 linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <B09E8492-158C-4252-B3C0-6AD079E272C8@linux.dev>
References: <20261208133219.1559914-1-hca@linux.ibm.com>
 <20261210055409.21985-1-songmuchun@bytedance.com>
 <20261210074221.8558A66-hca@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 10, 2026, at 15:42, Heiko Carstens <hca@linux.ibm.com> wrote:
>=20
> On Thu, Dec 10, 2026 at 01:54:05PM +0800, Muchun Song wrote:
>> Hi,
>>=20
>> Patches 1-3 make the generic early page-table paths honor
>> architecture-specific allocation orders and initialization. Patch 4
>> then converts s390 to the generic vmemmap population path.
>>=20
>> This series is based on mm/mm-new at 74c1390e0574, which includes its
>> prerequisite, "mm: Generalize HVO vmemmap population" [1].
>>=20
>> Heiko's HVO series needs to be rebased onto this series before =
testing.
>> Luiz, could you then retest the boot-time case with:
>>=20
>> 	hugetlb_free_vmemmap=3Don hugepagesz=3D2G hugepages=3D1
>>=20
>> [1] =
https://lore.kernel.org/all/20261205032627.4745-1-songmuchun@bytedance.com=
/
>=20
> I'll send the rebased series later, and test that as well, of course.

Please fold this series into yours, thanks.

>=20
> Thanks for providing this series!

