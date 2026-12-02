Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210052;
	b=0/82IPb7FeMHVosF4o4fc9BRDGK4nVoPW2lwMIfKNF+s0/W6V/Pody+IPA1eYiw5ZLA0
	 KvCJSXfl7NupRKICarp2HWJR2wEc0zhU8h3fI8GWu0mlNDVS4YlS+QqYD7G1nldiLFAHw
	 uBEtMgA9+RWw9tuksEa2iALyyIoRuYlhvXPLgWMtJRi8HWoLNw7P2MuDja3Xj83NaXMfC
	 GAZkoQkV4+Hm7zY5HJWoFOmoAPDzAKOjFlj2Y0GpUmb0Dji5cJbvWabcgsvZsqFNqht7f
	 FbOmhV7Yi2WyURNR/ILNQehE/UuyjnZyiM7W1icpTlPEBTHIyRhjJGQiP9ZfKOoxf5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210052;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=d7Uvzzp3SR8Q0ESf0LGAjLXxxd8UGwcNk6ArtMo/JQY=;
	b=lC4jYhR6yjlSDdmjoaMSlXjXLr+Ib2pUacNJ1kcjXoVylQskx4pmc9hJULCJiPts9Y3x
	 E5VA+wV4r1vcoWcoFRQYJPDnzqef/YszngyGbsRHZgvy6vBhX2sYXlYvpC2CzK9mbIuNS
	 5svqWERjT0urci6NilRNdpVxQVtr3tIyjOkjfZ2bZjtbospnomHohnsQgLgC8L/QL23xz
	 PFMqHav2cm4KWel1YC7nodxRNSL/iXRxCRpVejNw5XiJEWVtVUBxvmv1zwG3WkhaUegwS
	 /OuZbZCUx/tXc/e6WYvqZNrZ8J97Bt6IE8u+kXDOcxmn+FX6304/CvyF8zqLt2078ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U8762WTv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4B28606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:14:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U8762WTv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B7491F00893;
	Wed,  2 Dec 2026 11:14:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796210052;
	bh=d7Uvzzp3SR8Q0ESf0LGAjLXxxd8UGwcNk6ArtMo/JQY=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=U8762WTvZji08h7Z0UB/Rh7lXRv8u5kZn/6y/VKO6J3G3tsaU2y44zIj0lR4TTlJs
	 d+5f8c+b7CH3JnxxAzaVzlBwPLP1V9Mc7pCyIn67CXo891Jx9dKa0hTk4oNKQfAB9z
	 9g7DbfU1d0gkg9CK6J1T0ob6C9x9WZmD9jrftOYg5AXimwLPL30RBFAW4IoH++B/Xm
	 rb2BLARgeQ/B/12CKYzP27Mc+iKqLln5qUE5uVdHHaOrvhCV1YTAXE7sfuZBrCuDFV
	 o3fIOWoRuVX0vqqSb6PlzsR4a+urNwZA/UObisMPwYCGajlGwv+PEGDyroyvgSTwJD
	 wNUxfD17SNywg==
From: Pratyush Yadav <pratyush@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: rppt@kernel.org,  pasha.tatashin@soleen.com,  pratyush@kernel.org,
  graf@amazon.com,  kexec@lists.infradead.org,  linux-mm@kvack.org,
  linux-kernel@vger.kernel.org,  kernel-team@meta.com
Subject: Re: [PATCH v2 2/2] kho: drop the handover if preserved memory can't
 be reserved
In-Reply-To: <58bd4ca045b33b71cec8509e893f4ff81e372dc7.1796126791.git.chris@chrisdown.name>
	(Chris Down's message of "Tue, 01 Dec 2026 22:32:11 -0800")
References: <cover.1796126791.git.chris@chrisdown.name>
	<58bd4ca045b33b71cec8509e893f4ff81e372dc7.1796126791.git.chris@chrisdown.name>
Date: Wed, 02 Dec 2026 11:14:08 +0000
Message-ID: <2vxzfqwgue7z.fsf@kernel.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Tue, Dec 01 2026, Chris Down wrote:

> kho_preserved_memory_reserve() reserves each range of preserved memory
> in memblock and marks it noinit, but ignores both return values. Either
> can fail when memblock has to grow its reserved array and can't find
> room for the new one, which is unlikely but possible. The boot then
> goes on as if the range were reserved, and two things can follow:
>
> - If the reservation failed, memblock_free_all() hands the range to the
>   page allocator with the previous kernel's data still in it, while its
>   KHO user still expects to restore it. A memfd preserved through LUO
>   can then get back pages that belong to someone else. Oh dear!
> - If only the noinit marking failed, the struct pages can be
>   initialised later, wiping the KHO magic, so restoring the range fails.
>
> Let's return the error instead. The walk then stops, and
> kho_mem_retrieve() logs the failure and drops the handover. The boot
> carries on without it. Ranges that the walk had already reserved stay
> reserved, since freeing them would need the same array growth that
> just failed. The rest of the preserved memory is released like any
> other free memory.
>
> reserve_mem= revives its regions from the handover before
> mm_core_init(), and relies on the walk to reserve them. They have to
> stay reserved when the handover is dropped, so make
> reserve_mem_kho_revive() reserve its region itself.
>
> Fixes: fc33e4b44b27 ("kexec: enable KHO support for memory preservation")
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  kernel/liveupdate/kho_core.c | 18 +++++++++++++++---
>  mm/memblock.c                |  8 ++++++++
>  2 files changed, 23 insertions(+), 3 deletions(-)
>
[...]
> diff --git a/mm/memblock.c b/mm/memblock.c
> index a450092a80fb..7b29b657a348 100644
> --- a/mm/memblock.c
> +++ b/mm/memblock.c
> @@ -2746,6 +2746,14 @@ static bool __init reserve_mem_kho_revive(const char *name, phys_addr_t size,
>  		return false;
>  	}
>  
> +	/* KHO reserves preserved memory, but not if it drops the handover. */

Nit: I find this comment hard to read. 

Perhaps:

    KHO reserves the preserved memory, but that happens later. Handover
    failures can leave it unreserved.

Or something to the tune of this?

Other than this,

Reviewed-by: Pratyush Yadav <pratyush@kernel.org>

> +	err = memblock_reserve(*p_start, size);
> +	if (err) {
> +		pr_warn("KHO reserve-mem '%s' could not be reserved: %d\n",
> +			name, err);
> +		return false;
> +	}
> +
>  	reserved_mem_add(*p_start, size, name);
>  	pr_info("Revived memory reservation '%s' from KHO\n", name);

-- 
Regards,
Pratyush Yadav
