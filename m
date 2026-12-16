Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426953;
	b=E9BH8z+cK1npUssXJltMAGH28uQXlGBrwWKtT6+rIpWaJOOO5cZ4TDm6ItzizPt74u1u
	 TooM0+5Nbh8aBTvQc0Pq8qybMdBtrliwKTlmc6EoP0x29ClhCBLNYJanL6XRJjVdAmiJn
	 /tI2arHYf4jPD1z15mtp400fxW5+4lwWUrhzwkT7gEqh5T2u6tasYAMJ5/6S+7DzwLKMZ
	 PZc3qFmnD1bpyrJtYqZNMAStvPVHItMJT8R372drO0b9vdTKwmajeRg5JZE4ykwTJJTH9
	 ba3tcMgq2XQUPgIkGzXW5adQT8noXWnfguCObiadjyhFsAEiLKbyG+k5WOO1wy1d0qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426953;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=P17nZSq8CPsTIq/iLj/rgN1v0lSfPE1b5NgUOgSMQjM=;
	b=nXuTCytc50tlvU5MGIKoIJVb3Wd3loUEQJ48OaxCC/pVTb3PLmGhCScbwq413siyEMl5
	 H4o2q/LE/WTOouoRXX0nVck0u6TfQjmW6czsSADMSNi0y7hNChzslgcvHL1fHTHRi4pDO
	 jsxqR87PT1YAliygfBAxtyULtYIU6sm+jBOZjjEXValYA0RSMYILsSyUgzGAMXhTGswHV
	 fLWT0B2yC0zHHxlVzbTZGvyiXprr9p2Xt0UvzKNG0DtuchVm2jLb2iWfxqUs7gf9N4Pin
	 U9XEgtzNzse/RlVo4ql8HSUUe9ReWcduTu2pa+LRB5H9bUwoFWADNhGk19X/aJSjZeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MV+z9jwU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84522606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:15:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MV+z9jwU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A63D1F00936;
	Wed, 16 Dec 2026 13:15:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797426953;
	bh=P17nZSq8CPsTIq/iLj/rgN1v0lSfPE1b5NgUOgSMQjM=;
	h=Date:From:To:Cc:Subject;
	b=MV+z9jwUUWW+nSNL72zVa4jpFFL3kt3cdx8APp37UN1LbqTEjpixpEB2jEao+3KlG
	 MOL/+/pR2aSq8BTcjb5y5XxAQzb9XYIs4gXT3rRzW5UwN4bAX6+8G91HuoGYmwsgZf
	 y1kjCbNzuDHZcg6CM9xkZsXB5DI1k3sKyTyWy7+rGZZXZE3uN6BRIzVQsHdlBy7VnO
	 FaoNttNJRDieNLaRXPCp9SFWbV4eC3t7bxRMS1yzRsmibs+keDjqABfxreHS8SJJFz
	 Xqf+1tNmgC7sQIDMEBiuJD20jEOdOgeCmyiD+ABb43mW33xIgShqGRo02tyfDidlNl
	 1tuuebCpWCh9Q==
Date: Wed, 16 Dec 2026 13:15:46 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: lsf-pc@lists.linux-foundation.org
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	"Liam R. Howlett" <liam@infradead.org>, Suren Baghdasaryan <surenb@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, David Hildenbrand <david@kernel.org>, 
	Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Matthew Wilcox <willy@infradead.org>
Subject: [LSF/MM/BPF TOPIC] Scalable CoW (continued)
Message-ID: <ayJiguA8a6jdcai2@gremlin>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

An update on my efforts to convert the anonymous rmap into something sane.

So far the work has progressed nicely since last LSF:

* Adding anon pgoff - now _all_ anonymous folios are indexed the same way,
  including MAP_PRIVATE-file backed mappings.

* MAP_PRIVATE /dev/zero is now truly anonymous (removing a weird edge case).

* All page tables are now RCU-freed across the board.

* Added vma_has_anon_rmap() to abstract the vma->anon_vma check.

And some work not by me, which nevertheless helps with the effort:

* Dave Hansen (thanks!) - VMA locks are now a universal across arches.

Naturally the AI-geddon has interfered this cycle, but plans for future cycles
are afoot.

Since last time I shared those plans publicly, somebody fed that into an AI and
sent slop based on it to the list, I am less inclined to do that here.

So you will have to wait until LSF for that ;)

And obviously, by then, I may perhaps have sent some more bits and pieces.

--
Cheers, Lorenzo
