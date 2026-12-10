Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907367;
	b=KxDz1VPr9PErDfVFi+wB0Tq2/WQHxEHWtfGCdaU7jcgFVVC+GKwMf6ijvhuQGH92Y6Qc
	 kkG57/S/G/6a98sNnHZoyqjoSw524XVYzxkZ1nMLolrzK5QrkZLbTvJbt6rtMKt0dI9Xb
	 +jiVhUcN3Ilwtdd9fvHkt7hEQQvecNMVLz7XdiYylX2VipbbsLundGHHs4zcjBfbKBwHn
	 vDKOy+FjjGv/2M00R/DqR9ov8i9UzkC691M7M3FCYX8VJl4VsB2IZnlYO2Lomu1kZe3ru
	 flMNgIModgF73nBhOXwclgEiIJOlSAjc12Z3w4qWz6MxFbb/MzGBL/FbABjBG03KOsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907367;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Content-Transfer-Encoding:
	 From:Mime-Version:Subject:Date:Message-Id:References:Cc:In-Reply-To:
	 To:X-Mailer;
	bh=xhKpp5VmstqPF+ui4IP6+NJabKXlBlPlHhHcLHw9xlo=;
	b=HX3mHy+fBQY2FXOk03q5GeUSG1AhKuqcsjM7XpvEJJ63HCzfOph+Gzm0ObNWyx6LArlq
	 Wmkw+thdg8RyOpADiOoaUzaCYfXsmsa/aHvOIUWpoykg3b287wXwDC+2mn/isA/iyfzhp
	 tfoxHoujSqBd11YAI+cr4z+F4q4C3Rix3at7LVMtDXUWhPqF4LOQy9OSIVnWPc5a/y0ZR
	 FeZUKlTWWqrk4ewTFgNaiS6MJv6h7QyKXSLnhpUPkeEUra95+DO1o1YZuPzOibwhp/0YA
	 Iv+wA8PPHX+rgWJXsva0XEkNvmWse9bK1FWm+BPpG+DGJ1Xtbm7qcugu6tjEgwFE4gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X3o8VjIf;
	arc=none smtp.remote-ip=91.218.175.10
Received: from mta0.migadu.com (out-10.mta0.migadu.com [91.218.175.10])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57A40606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57A40606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X3o8VjIf
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xhKpp5VmstqPF+ui4IP6+NJabKXlBlPlHhHcLHw9xlo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796907364; v=1; x=1797512164;
 b=X3o8VjIf4Q2t84ezdNackVhOy5QaijbiFaq+WiNd3PaTcpjyXS5yDn6KI9pUPjJOdhTfyGpM
 WhQY/XGFClj4epIRHOJFlagmM7FjGa06q4pTFOl+KVZ+L+nmxp2YDyXV3paoOUcBrgYiOXp640z
 NwBmCRpNUUYWMgINUlRI5q9s=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 373cd1eceb29a845;
	Thu, 10 Dec 2026 12:56:04 +0000
X-Mizu-Trace-ID: 373cd1eceb29a845
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Muchun Song <muchun.song@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH v2 7/7] s390: Re-enable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
Date: Thu, 10 Dec 2026 20:55:38 +0800
Message-Id: <6DC78405-5D2C-46F4-881C-A0F5090FF784@linux.dev>
References: <20261210115613.2684136-8-hca@linux.ibm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Oscar Salvador <osalvador@suse.de>, David Hildenbrand <david@kernel.org>,
 Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Luiz Capitulino <luizcap@redhat.com>,
 "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Arnd Bergmann <arnd@arndb.de>,
 kasan-dev@googlegroups.com, linux-mm@kvack.org, linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261210115613.2684136-8-hca@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>
X-Mailer: iPad Mail (24B156)



> On Dec 10, 2026, at 19:57, Heiko Carstens <hca@linux.ibm.com> wrote:
>=20
> =EF=BB=BFCommit 64e2f60f355e ("s390: Disable ARCH_WANT_OPTIMIZE_HUGETLB_VM=
EMMAP")
> disabled HVO on s390 because the HVO code performed direct valid-to-valid
> kernel page table updates via plain stores, violating s390 architecture
> rules.
>=20
> Now that generic HVO provides vmemmap_update_pte() and
> vmemmap_update_pmd(), implement them using the existing
> ptep_replace_kernel() and pmdp_replace_kernel() helpers.
>=20
> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks=
