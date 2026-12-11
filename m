Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007339;
	b=mloA/IXqHvyZFURDG9vkpqVXCsL0Cw6vAp/kqccSTdT826mlhGVHmIgZg5Iq6k2qAT+E
	 T/x155dskbkmW9gXsni4X4qw+6AA0EWTqpWc/kvcPreOxgyAaXzHwR71xTgT2IVpmTHJ1
	 H2ojITOs8+nPGTQiSEtbw6WeHX7yrQQbSzRzSfKfsbERAGODaXBpADWrcPj3Y3sJAfOvd
	 Zh2G2u6uxfZzos2LHTdIZcDYN966LlcrJVPq7fKIv9E3BYB9pxOEngkcj0wcrM9AZ68c4
	 9jp1Xo7KqT41PEFyKNMXtjmG3vSyRc8uyUfW/USKSKU/n5Nh0WbGS52YoiMSMjwEsYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007339;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=kI+PPrfxC4iC2ghQ4FNGBEx3Cj8IY2o8qh2hp61xjBM=;
	b=LadIXfTau+TF5a5iSdW1TfYId0ZVofKUs4HomK8wC901ySGu3er3m52RzEYQ93Gaf4DQ
	 LNR9fx8K07JufIklARk94oDhNAhLPBuDNtVSis/9t2vrIaaZuRfD5AxwSwrP/sNXlzF5k
	 9ByMKeHSjKe4biXuFA/j16odP/GjSBck46BEy8t9w+fbxcvOhaYo20yvuV00JAgWaxWEW
	 QBGPWiLUZ72FsftlTzIQNhRE6zIPU/NeZVt2PAacfAnBkrYuPaRuY9FzmFnbcE7In9nQM
	 mqeUWwgu6JghQ3hp2rKOPillrgXdwPm8Iho2zQKifT2DC3xsvtdG8xSV+lSZCOKeB9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=CqZ5zYPx;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95D66606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95D66606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=CqZ5zYPx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=kI+PPrfxC4iC2ghQ4FNGBEx3Cj8IY2o8qh2hp61xjBM=; b=CqZ5zYPxUrv1li22+GUUsmHxFj
	t5xPb3cxQAD7PLo28a11XNHXcweAP6OFAGZ0i1rNQyA5HP77jDHWBnsUFHScytFbKkhoEtbbH/xQH
	jaMWmJwSzGMKNb+HOzxJSFwVw6kZTY3FvbPuup0kcOWJYrbR/hB03V7X0LkmFC7kiJbNo5y7xFe4Y
	u4o6KCVcgrX2T7ydOKObf7ZNdvmkSxcIB/5lBXir0aVV5/8QLdXg2k3ZBlTT0paO2AU1rQ0zuSMnS
	O7KorTtlxoZTrd9J8tXqHrssNVLD/wfqj8KaKSkD+l7P5SbwFwMlGUkzSsdQz+bioNSR9r9VAf/iP
	9OoUCUew==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3h8-00000002qr6-1bd1;
	Fri, 11 Dec 2026 16:42:06 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 231DC300756; Fri, 11 Dec 2026 17:42:05 +0100 (CET)
Date: Fri, 11 Dec 2026 17:42:05 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>,
	intel-gfx@lists.freedesktop.org, Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	xen-devel@lists.xenproject.org, Christoph Hellwig <hch@lst.de>,
	kernel-team@meta.com
Subject: Re: [PATCH] mm/memory: don't let apply_to_page_range() get any more
 users
Message-ID: <20261211164205.GH2668804@noisy.programming.kicks-ass.net>
References: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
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
In-Reply-To: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>

On Thu, Dec 10, 2026 at 11:38:10PM -0500, Chris Down wrote:
> apply_to_page_range() lets a driver write user PTEs directly without any
> of the checks which vmf_insert_pfn() and friends do. Drivers should
> absolutely not be (ab)using it.
> 
> Unexporting it needs longer term discussion about what to do with i915,
> gntdev, and privcmd, but for now let's make sure the tumour cannot grow
> any further in the interim.

I once did this:

  https://patch.msgid.link/20210412080012.357146277%40infradead.org

it is also cleary something I had completely forgotten about until just
now.

> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  mm/memory.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/mm/memory.c b/mm/memory.c
> index 7a0ed3a9ed2d..9abcc4e3a06a 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -3740,7 +3740,7 @@ int apply_to_page_range(struct mm_struct *mm, unsigned long addr,
>  {
>  	return __apply_to_page_range(mm, addr, size, fn, data, true);
>  }
> -EXPORT_SYMBOL_GPL(apply_to_page_range);
> +EXPORT_SYMBOL_FOR_MODULES(apply_to_page_range, "i915,xen-gntdev,xen-privcmd");

Acked-by: Peter Zijlstra (Intel) <peterz@infradead.org>
