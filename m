Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676546;
	b=gPWdEhgY9PlA25wfpGr7B0q/56Y13PaYoCZWu/mmkTQ1ZDVz6TyTufFRqR2LBSatzb4w
	 gH+Rg9QH3XrS91a8hbpNcJHP7cHUmLCnW3ltb7jstEa4raCOeExxvCpcOxuScBN1qEONx
	 eS1X1/oO8m83ZqEpMHuTdiHKbV/UVZq3v8NjM5la3umuXpoCX9MSbfiDVL3SQsXkbIwS2
	 tqEpS43TCuTHAuBGO7nQsj+GRQVzj2OPpW1jeSx9EiNsLsx5RMR7rnZhHpfn6/nbD/T90
	 7PULUYHTlL6bdGHUKKckGBYspvFzGh4BfKTZ8QyTOevJpSsIfOUt7JN0qVl3q7zlX8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676546;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=LjotMhKuo7PUv9M9wfSe5/Sj0Z91Pu73Ub8NBhiesc4=;
	b=oBfnhQbLkaQr34w63DHL41YZO7bGxhnLA8iQovh7DIrI8Q1lc68918xdZM+DCGXVzEgS
	 ZHPRYcy9fh3UtyB3we+tYIIbdp65RLFOF2LVV1yDjh+gCrUA/j7jCWuz4YqSD5qrleHsq
	 Zzh1aV87F2kidwEWg4pvn4nlg2erk4IugJPo3nqL2Q4a53rUDIywaDRfjJN1n4Fqx+SYi
	 pqwKYrlzLmy08wjyFU32S9cnD/wBaTm/0ciOzE75oLEQ2hdWZUSoVEbUB3WduCBEM+0wS
	 fWvMylbogtFXyjUO2+oyvgrACNcCc8mlqP93VOr/XfAU10j7B1SXwZLy2K1he/16dOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=AZ3xH13n;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63925606A6B8
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:49:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63925606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=AZ3xH13n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=LjotMhKuo7PUv9M9wfSe5/Sj0Z91Pu73Ub8NBhiesc4=; b=AZ3xH13nNjiiI6kpjjdCsY6xMQ
	kzFkG6uPxkg58R8XOss4odrerMSh63E1ETlnoWllPV4C5Wn1j0pRM/Te5hRaAUX8ZgwKSy4RTnZgP
	AB4nvm8NFnEusvTPHc9lyIcwIFWz3Ynqkgasj9gT/Y+wTOuwivpvR3qEc7bTCkwj4OiJZ7bfaxZC+
	JfRt2hDUdEpmUqIL/GV4mwEKOSoPr66Ieeoo87bKXNXd3WcZQbe9a7o+QSIFt1iFY8CE9p0sVYMS6
	pPDHWE2lcmxsAmtt0W7hf8dhlRLQ8BN8lv58LQP6hrnXGQzKNa9vpjZau2XsnPp4RgXPikBcyHfoG
	iAUyuA5Q==;
Received: from willy by casper.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafdw-0000000BglR-2ZE6;
	Mon, 07 Dec 2026 20:49:04 +0000
Date: Mon, 7 Dec 2026 20:49:04 +0000
From: Matthew Wilcox <willy@infradead.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Shivank Garg <shivankg@amd.com>,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] mm: remove unused vmstat and folio refcount
 helpers
Message-ID: <axcbwFeftioEdeWj@casper.infradead.org>
References: <20261111-unused-sym-core-v2-0-3edc7fb8581f@amd.com>
 <179456369702.3609.11370807693107108517.b4-ty@b4>
 <axcF6uT1__eUMPHp@casper.infradead.org>
 <269b34ad-bbea-4eaa-9988-5bc07dc6e0a4@kernel.org>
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
In-Reply-To: <269b34ad-bbea-4eaa-9988-5bc07dc6e0a4@kernel.org>

On Mon, Dec 07, 2026 at 08:38:08PM +0100, David Hildenbrand (Arm) wrote:
> > For example, folio_ref_dec_and_test() being unused is an indicator that
> > the callers should be converted from page_ref_dec_and_test() to
> > folio_ref_dec_and_test().
> 
> At least the virtio-mem user should be converted to frozen offline pages, not
> folios. So folios are entirely wrong in that context.

Yes, you're right, we shuld be deleting both page_ref_dec_and_test() and
folio_ref_dec_and_test().

> put_page_testzero() is more interesting. I think at least the page_alloc +
> page-frag things are also not folios?

I haven't been too exercised about removing put_page_testzero() yet.
page-frag will have its own memdesc that includes a refcount because it
really needs a refcount.  The page allocator will naturally be converted
to not use the refcount.  Same for CMA.

> folio_put_testzero()->put_page_testzero() is clear.

Yup.
