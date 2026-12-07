Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670957;
	b=Y+osfStBT0VoMvaIkeN/RqqQguspRVsHOUuev7NGRQk7Dvn+4A29H5BPqeP4hxQPRms8
	 27BGN4D5UEgzn6xazMwO7Y808bhmUEVqnPp8YjdFWr1B0jGXpN3Ajfde0RUmmVnYAGrlR
	 rP8yh9seU9/ukm5CwgVKmz/bHV6sLOBP2+GclhJdWGTPU+i1lRgxqMVytTRF/OkdAfp7T
	 Fjqe6QJ0jsGFCMYMUnXVCW7mmTE9P+797V8NT27t79TOFddaVjt9gBkneCMJnuCis33r6
	 prEGMzoxr7RQheSY6dY74R8HGBD9s7bNZkkCtct5epE4Xs9ezWdmh7HhCNL3z63lMfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670957;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=G5oS/r0j4sY0vxzaayyn3hWG+kFgmB3/Z1KZ+QTHWgM=;
	b=IwoukD4X7VqBOF7QAeUEJryetyAU4+PHQOfw15S1u72SokakPUlHtYek62jJPXZGjY5R
	 o4eR3AfviWJAu4Z+uaTOI0l0cwSkq2s6MbCp9TDJFYqA1EaMMILp8jdNecrO28CT5Uw84
	 sMNdhP3vS+65MgQufzfDwJ2V5WV2vFj0OEv7pDMAI6g6aQerHJby97u2QBgm9uTFlM9iW
	 BsyTAWolOqgHsDsDgqFjbo9FyQcGi5NOK0ejIFyGWHlr/bGrhDG/wkMgGtkOWoCv9qxyP
	 z8cKuJn+bBkYjBkV0WXVLsQ0hyuDb3n4G1UYfJ4LUAuV8kIg31S/uHUvkW37cbcmGaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=HakMcm5d;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 524AB606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:15:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 524AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=HakMcm5d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=G5oS/r0j4sY0vxzaayyn3hWG+kFgmB3/Z1KZ+QTHWgM=; b=HakMcm5dug+N3fTEBTxHYoRXFV
	zprwOyx74Xjh0I4p86olOskNLlXNT4IJcRGw2fip5CT+xcqzjGoep3hO8V5WM1yUgCUyNHyubnLxO
	yiy5HvSIWjwKauu19ik/kt93M7eEY8hZECSjFRGv7/hwZCG1ni0+2jUv3wlC/hguMXL3lCiSIffSz
	m/jOE8qs9eVJDwOCmtEzFZ6x7IuGH30/VXKF1LiKzxbhQmL9/hkEx6IKAzf8G9M5SkSANjoDAIZb8
	Oa0KSzI0jqydMjAN2kG9V2lWNK9I7RqPgbxZcxA9RHMDKls/07BgXRNhJtchojwXWqeVa+cMOK+Oz
	U6YaKSMg==;
Received: from willy by casper.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeBm-00000007R67-0ycf;
	Mon, 07 Dec 2026 19:15:54 +0000
Date: Mon, 7 Dec 2026 19:15:54 +0000
From: Matthew Wilcox <willy@infradead.org>
To: David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Shivank Garg <shivankg@amd.com>,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] mm: remove unused vmstat and folio refcount
 helpers
Message-ID: <axcF6uT1__eUMPHp@casper.infradead.org>
References: <20261111-unused-sym-core-v2-0-3edc7fb8581f@amd.com>
 <179456369702.3609.11370807693107108517.b4-ty@b4>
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
In-Reply-To: <179456369702.3609.11370807693107108517.b4-ty@b4>

On Fri, Nov 13, 2026 at 10:54:57AM +0100, David Hildenbrand wrote:
> On Wed, 11 Nov 2026 03:34:32 +0000, Shivank Garg wrote:
> > This series removes ten static inline helpers from
> > include/linux/vmstat.h and include/linux/page_ref.h that have no users
> > left anywhere in the tree.
> > 
> > I found them with the kunused scripts [1], which I wrote with LLM's help.
> > The v1 cover letter [2] has more details on the scripts and how LLM was
> > used.
> > 
> > [...]
> 
> Applied, thanks!

Please drop these patches; they are misguided.

For example, folio_ref_dec_and_test() being unused is an indicator that
the callers should be converted from page_ref_dec_and_test() to
folio_ref_dec_and_test().
