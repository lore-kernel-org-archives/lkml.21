Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.90
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905263;
	b=kFXnDGNc4Viufs/mXOwKbToNd3o/8lRbLrvRAb/OFZlWA8gqdl2L6NBSCjbMsqNUgAqs
	 lLJIFMyhOpD6ttDdm19GKRRANlsLL39Z83lLnKwkLz9axdAc9ZzlL6AhGacKJ2PRIZ18t
	 C1yJXtKEde0LxE0wMMiY/0lUZCsciBeNKR3PS1d0N/plYjDMfLiOy1Km0RqNHdxQRhkZj
	 Hb8AX0vdjtrVZZq21oGYwOuj7gQ1Jg3PzIPmjKc80e3lGcfxSduK89uNgt9BOV+umQh9k
	 c/lEAdK/3pzp6mAZGLlh6QXaBTlLwG++bQhyAhur1m6ztVhQeRM1iqXQiq8pd8t701w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905263;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=YWxTQ4PFvd3ik2/KeakHsfTdVKyZ6NkkGtq261KlH3I=;
	b=TAJM3T8dncGv7jz/05YXOKIMhuEIzrxgtmzZV/IXHkExqaKZvWlnHKrifxyS44P8TrVI
	 x7BIMKye53YoXvU4iJY8CdrAD+XYLiexMtESuJ6BM39OH2shz+BsjapLpWMpIATfTL1pF
	 n6rSM2s8NlHIDibqRbhnqaQfmsaJx9FtNRSj/VlKNBSYNGnsQedV/ssZlKClOzwOrG7NR
	 0QZDSPEnoVb0oExhEHB75X6k7iBnhfHr3pNEWYcbMZsur2WKa34//UYi4B2fpRoMvSdTc
	 onrATwqvXcVoYc2Y84YXydVxn9Dmy/WUrdS7oYA7Pd/eqUiztvcmFry4OtadXGm6iYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iwd4oa63;
	arc=none smtp.remote-ip=95.215.58.90
Received: from mta1.migadu.com (out-90.mta1.migadu.com [95.215.58.90])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B744606A334
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B744606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iwd4oa63
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Yw2RNduQY76cuaAucLK0+u+CPdkOn3OJ4qYvByOUmmQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796905260; v=1; x=1797510060;
 b=iwd4oa634da7RAS9QDWPYMbkghZSglTwlmpVY4P3GoBXOJAYq6+YncEeeB3zJRikw7hwc8C6
 AYmwp8i9h0mqx6NvrzvGomtPTwJP+fGzc+cpTp4w6DuiriNMPwxxbetAVr4flQFiBZSwpSCO9VK
 alUsyl+gJutx+DAN+xQQuGW4=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id aae1dd296feaeca8;
	Thu, 10 Dec 2026 12:21:00 +0000
X-Mizu-Trace-ID: aae1dd296feaeca8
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
Subject: Re: [PATCH v2 5/7] mm/hugetlb_vmemmap: add hooks for live kernel page
 table replacements
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261210115613.2684136-6-hca@linux.ibm.com>
Date: Thu, 10 Dec 2026 20:20:38 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>,
 Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Luiz Capitulino <luizcap@redhat.com>,
 "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 Arnd Bergmann <arnd@arndb.de>,
 kasan-dev@googlegroups.com,
 linux-mm@kvack.org,
 linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <7CF7BD0F-08E4-4C0D-88EC-5AD4009FFF1C@linux.dev>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <20261210115613.2684136-6-hca@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 10, 2026, at 19:56, Heiko Carstens <hca@linux.ibm.com> wrote:
> 
> The HVO code replaces live kernel (init_mm) page table entries when
> splitting huge PMDs or remapping/restoring vmemmap PTEs.
> 
> Currently this is done via pmd_populate_kernel() and set_pte_at().
> However, architectures that do not permit direct valid-to-valid page table
> entry transitions need to perform the replacements differently, e.g. by
> using special instructions.
> 
> Introduce overridable vmemmap_update_pmd() and vmemmap_update_pte()
> helpers for this purpose. The default implementations preserve existing
> behaviour.
> 
> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>

Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

