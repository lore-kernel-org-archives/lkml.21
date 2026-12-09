Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833633;
	b=kCV1xlANk69SzZvL46DteT0DNG2sEfhkf+vo9fcn+aaB383vi1R5JqeOjvDvH0npRV42
	 SnKxe3nim79Qc5tFrCtjzfs3oEnJ0GaccK3SBarzTykqkVT+Y/Cp/ajzOUoXLDadF41Nt
	 OIT2GUgUjA064O6DMXmnpZogQIPPYDDSFYlDFs0gXXcCdZTO805XUIDMBaFNxSnF4QP3P
	 yE9LAekZhY5Yn5UsHsLvVU7L7mVRY1tNXYQxNzO7YnypHLt4K0l+xOSYop3esaR58Z0LP
	 197WYmRXJySYcHfmMJ2JJ/feNr8566IrZm4G5SelbpKABauMq4xtGBDqkzny0+Iwq4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833633;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mzipuplrs38thMUwZjWAhItlyPRocIXx303+om78w+I=;
	b=1gxGLYDM9hx0WHfkikDsHwOyWmT0cwBKz11EBufA0eJc6BMJNaoi2Len1SUMRh6qpUoJ
	 T7F3VCXl1DRskO1KURR+HKL/mansDNRes7M+ztWX30K5NJkRPQh6x+bhFD/g35AndTpB8
	 L7vfk8Urhn/SK67KJj0PNa+hOJVHu8sON5Cdvv0ezBjDVEaZmLs4xJEuSuWjOc4uPlbLN
	 SeIQXA4cWA29IFPhp5N+FO3x8J3AAMvt6jdEPaLV9a1tiCUNX0s9YzDnoF5OO+opkIPGT
	 c4IOvwQyHVwGwPr725Mxu1T4OgvBMK+MQbRWHswAszfoxGuSZ7AWTN2PkS1OTHMCFrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NfwOIkaO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CEB0606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NfwOIkaO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3CE01F00936;
	Wed,  9 Dec 2026 16:27:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796833633;
	bh=mzipuplrs38thMUwZjWAhItlyPRocIXx303+om78w+I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NfwOIkaO1La1zY320qHuCZto0hM7265N6ZfqnTfVzHdJoZp8J4GgzkMDWqlwaZOj/
	 fBddRKvSseXA+kp4vWtGM4NEDDepAfWBzpoTPxFdVNHYdGXqRqtogFZlgxrnO7HHS3
	 TaTlbmKoc5r8fhMkoAAfr229mqBj27fhGSxoEAjPCLY2B2PoZY7L1ZgKhZQBlay0mh
	 gvKg//Uyc/afkJI0jBOWsGdFD08ObEk3sSFNnzpWgMQYBqofexIRWfmdEHhmsBs9pZ
	 37DbRw5x2m1UQbqtsAfvTwGhF5ni+OFM0pARIAnLvDfUEkqP41uwFV/XxSxnYHV+ZC
	 YTmmggTFfXRSQ==
Date: Wed, 9 Dec 2026 16:27:11 +0000
From: Harry Yoo <harry@kernel.org>
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, Dev Jain <dev.jain@arm.com>, 
	Rik van Riel <riel@surriel.com>, Qi Wu <shijing.wuqi@linux.alibaba.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Mel Gorman <mgorman@techsingularity.net>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Mike Rapoport <rppt@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com
Subject: Re: [PATCH 3/4] mm: page_alloc: move change_pageblock_range() up
Message-ID: <axmBUrT2oLW20n3v@thinkstation>
References: <20261207182441.2810512-1-kas@kernel.org>
 <20261207182441.2810512-4-kas@kernel.org>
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
In-Reply-To: <20261207182441.2810512-4-kas@kernel.org>

On Mon, Dec 07, 2026 at 10:24:38AM -0800, Kiryl Shutsemau (Meta) wrote:
> Move change_pageblock_range() next to set_pageblock_migratetype(), above
> compaction_capture().  No functional change.
> 
> Preparation for converting a whole block taken by compaction_capture().
> 
> Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
> ---

Looks good to me,
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon
