Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814695;
	b=qXzpmhUr2sVcjsksCFm3TfspRFJ96ZBC2HIZBfgttp2PeQQ5oOspENeo0Wag1vm2zFt2
	 ii/6l6LszV6SekJ9y5EEAzhxfKhgsb6U+i0blCl0h9ucpN0TBMmr64z3Geb3bx7pzmBmR
	 DSXNgYJ4vFPyUGBmIiqxQG+5JtlKIINCM/35ENF2f6as++F3S2lyfYKV7bKREEkww6MdT
	 3oVQ1HdDuBgkZMXljdAolLXXQORRvNK+w18ACiGG0dRzPo8JpXzLwJxdsEQOEIXOE+65p
	 cD85ypV9FU75XXhAI2yrIh/WZM+72WyRHRYCqKhSH06UZ3t8itw7hbGGRH9lYn78GWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814695;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OWQlgspHQmHZH9znI0VBdW8Np6LFJImYQEM6z4QOoyo=;
	b=PkrGlbfTdDXkrBNao+6qXnY3IcdpEaPjnB6ac43S4AGKvESjqnDWW4LV3nJcBpaJIngX
	 E5l9o+h4X7yKdXvH+Pr+Bu0JCLAXfnGqYb2mBJtOElorCPFfdxFcDi8dpSTk23SUDtXNt
	 B3JbAULb2bsPNvwuzR82b8JPhX8F5WopeZu7Sf7SS0BJ9AE6b8RCJMQiPxt06P1u4gg+y
	 tlgt9jlFB3RefbqWZfVTtiAJZd9MVq/fSfpzmFfheBxIKJwxnXtw8l101ilO574YCAFcN
	 ux+pS7SIsIaTF7PrLIQvLFWhwt22aEtpJajHCApskUJ5ET9A8nR9+IVCX9ajsvaBXbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rUU6CrEi;
	arc=none smtp.remote-ip=95.215.58.147
Received: from mta1.migadu.com (out-147.mta1.migadu.com [95.215.58.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 546EA606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 546EA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rUU6CrEi
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=NoxknSrSrVslFQrjuieiXLflzk2m+TtDxGYnfV6JjPo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796814692; v=1; x=1797419492;
 b=rUU6CrEi1m3Mo37r+wTdn7cl9hZqlqwdKilUHDKqv6UiTrKySSvdDaYkPRxbYjPc4A8BZyo4
 yPjB5sUvDQ6+w0S2QGQyzPECuU6d8JmmxFlNH796NjVUMfExdwtBznxo76R2NrqJdLhvBgFQWRt
 1AaR0iUHUkbabgrbEwfcPbZA=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 847ff68eff2e35a6;
	Wed, 09 Dec 2026 11:11:31 +0000
X-Mizu-Trace-ID: 847ff68eff2e35a6
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: david@kernel.org
Cc: daejun7.park@samsung.com,
	akpm@linux-foundation.org,
	willy@infradead.org,
	ziy@nvidia.com,
	kas@kernel.org,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	roman.gushchin@linux.dev,
	shakeel.butt@linux.dev,
	muchun.song@linux.dev,
	harry@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	baolin.wang@linux.alibaba.com,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	surenb@google.com,
	brendan.jackman@linux.dev,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3] mm: fix /proc/kpagecgroup oops during large folio allocation
Date: Wed,  9 Dec 2026 19:11:23 +0800
Message-ID: <20261209111123.4932-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <1d6f8913-7f64-4f42-9d44-53089164d259@kernel.org>
References: <1d6f8913-7f64-4f42-9d44-53089164d259@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On Wed, Dec 09, 2026 at 10:29:16AM +0100, David Hildenbrand (Arm) wrote:
>On 12/9/26 03:08, Daejun Park via B4 Relay wrote:
>> From: Daejun Park <daejun7.park@samsung.com>
>> 
>> Reading /proc/kpagecgroup can oops when a large folio is allocated at
>> the same time. Reading the page_owner debugfs file can oops in the
>> same way. Both need root.
>> 
>> page_cgroup_ino() can see a free page as a folio and then load its
>> memcg_data after prep_compound_page() made it a first tail page. There
>> memcg_data holds _nr_pages, which folio_memcg_check() decodes as an
>> objcg pointer.
>> 
>> A PageTail() recheck after the load misses a page that becomes a tail
>> and stops being one in between. Instead, decode the loaded value in both
>> readers with memcg_data_lockless_objcg(). It returns NULL for every
>> value _nr_pages can take. On 64-bit big endian it also returns NULL for
>> an objcg at a power of two up to MAX_FOLIO_NR_PAGES << 32. Non-kmem
>> folios charged to that objcg then read as uncharged.
>
>Why not simply trylock the folio and avoid all that?

Wouldn't we need to get a reference on the folio first, though?
page_cgroup_ino() can be called without one.

And folio_try_get() would miss charged large kmalloc pages since their
refcount is zero ...
