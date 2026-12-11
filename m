Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009481;
	b=xm3cItDJNcVq0zdTG2CiqL89XlthK6jbZM08GqNoFzntKWtG4DR57az/9Q+u3y2l1IZR
	 lffRExOmoz3li4xu8c7eKZeayKeurK+tgwB5NvGiRWGGF5J4SZtDoSs1ZSNCHQRlM2mJS
	 488AeZnA1yglYM6z8IMUTTH7GTQJjRdCQJk8NqNBfwDM9XMY9YtnLd49zo8b9exonh420
	 ow0FWkB9KyylhWXpCWEuZGc2wFeqWhS9UD6qnX6hj5piJNCvbR7Zl4RnjLntPyS5M+5e1
	 C0VVcybEUou4gi114yd2pqlVq9Hiy6xA3SNXe5yqajEaOKDWxsHwkZfWR30vVWmkxXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009481;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=GjoetQsaLWiiDvc8gtfvM71nouttWWw+fO+4x4z4LoI=;
	b=hYdD7BfSrIQ/2dvv++ViM/02fhAkk2RiuJGphSgk4+IOnOQlyUXfAblSdeJOEzqCfmTI
	 sT3X7h4PFBv8Ob4cpGXrLESBKsUaeifJMm1cpdFiwHvsFuhFSK78z85jwpOEyy0Nf4AD1
	 QxM7kGep1eNwxjo0JJvFJTUioe2N/q0ITBVB16fAj8XvmpMor0yyaxhlKLzG/uLrAnmSv
	 3C06y1lk5TA+3W5W209F0B1J2jjxFRp9khch227J8HwkLkTeUFdmKgy5fsAD2Hrx9lu0e
	 eADYYKVlLnEgBuE+XpCM5FghAgkJK0GDsx/AdZOnEznD5upecUTYcTUzQZDGQxI5ypA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KqChsmr0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A315D606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KqChsmr0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DE521F01563;
	Fri, 11 Dec 2026 17:17:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009481;
	bh=GjoetQsaLWiiDvc8gtfvM71nouttWWw+fO+4x4z4LoI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=KqChsmr0iVJrqkvCx1BSHMA73avTLt6oS+pBjRry95qI4JU/itvuBehdlQqTw04Vd
	 86mmFSWO7l1+F2kiJkJPknFUby0xAME4952rwn23Wy+01KH+9HKZ8SVgWzAXifjb/g
	 sJvc2S0Qqy9wyXzp7e8iodDyXImh7wQjlRNDwKh5cWfTP12ySA0nPSmHkbBu5sPCnt
	 A9HHQEqhjUIPxv/9xxq1M/qumRdifR7FHES1TbbJSdGVV2OvxT31w1dDX1i5PkLxWM
	 1aAaULoTaJ/jyJBJASzcT0eGu3qQR9rgvucN52eUVjNg4J4BE6ZOh5YiokFJr73pTC
	 X8O7R5q6cFT6w==
From: David Hildenbrand <david@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Chris Down <chris@chrisdown.name>
Cc: "Liam R. Howlett (Google)" <liam@infradead.org>, 
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, intel-gfx@lists.freedesktop.org, 
 Juergen Gross <jgross@suse.com>, 
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org, 
 Peter Zijlstra <peterz@infradead.org>, Christoph Hellwig <hch@lst.de>, 
 kernel-team@meta.com
In-Reply-To: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
References: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
Subject: Re: [PATCH] mm/memory: don't let apply_to_page_range() get any
 more users
Message-Id: <179700947511.2758.16466174603911840036.b4-ty@b4>
Date: Fri, 11 Dec 2026 18:17:55 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0

On Thu, 10 Dec 2026 23:38:10 -0500, Chris Down wrote:
> apply_to_page_range() lets a driver write user PTEs directly without any
> of the checks which vmf_insert_pfn() and friends do. Drivers should
> absolutely not be (ab)using it.
> 
> Unexporting it needs longer term discussion about what to do with i915,
> gntdev, and privcmd, but for now let's make sure the tumour cannot grow
> any further in the interim.
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: core-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/1] mm/memory: don't let apply_to_page_range() get any more users
      https://git.kernel.org/mm/core/c/576b1e39

-- 
Cheers,

David

