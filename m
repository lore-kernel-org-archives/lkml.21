Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798279543;
	b=zvbZen3BUTpNSHvGuXmYHFr+ODULMPCekpw62r+sVnVvG0oimCaSlK/D8XpjcHCwHy8l
	 +0mFv9oMItCQRST0RFl6eQaqCGn7xiw47rx314dyZ4S7f+dlYSSyDpn71b4bPokus59CK
	 cDIcyUcQ2qDq5M3we3/L89G+1dpHBA2w0uy06CcNCDkrJCA1JC0WodtCIoWcpL1IQyEii
	 3v7GiDmXtg6aQW3IB8qF40ORuZ+PzHTB13nBk+Nih0XgaovP0d7AOU/E32GiL8SpdNUD1
	 +r1f4ZuGc8z9lNtE+I+BE8WeE5l0FbZP3MX9Zk4lG/pHK7nzS1nxpubbRiXQOgQtKtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798279543;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5FbI/PHg+Da5BG/rNaWzDMSsjXs+oYYZSqS1SVxkGmw=;
	b=pz6yHy2dxoaii4a2Nt3Hm64G2xOoCZdnCuNcTEbYyozTrOTuWik1Z6Mm5eOinXOZRqN/
	 RG3Dym3sY4ptWSm+p7sbXd6wqh3zA65wums4u2WLZco1BVthoSLADB2LWMaUdfEWUphDu
	 RC6vUd+CwVlt8kTpYoooJJndi/SmxHdSwTypNJ9J/fgEF5Xven2vyOY5GsrzY93yZF1tH
	 kfTUJlltKZDt2gSXy1Txfw9rjAJdXwWHTPHdqdnWHrTMl9xdrnJHzItiwEGPyYKSAIXg7
	 MhvzmbqV0xj57xTETadpcfUA3497AWsm3Bi3loKeI5yK2nJS2vkY+YtalTdbgjCxIxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fNIP3PNe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51FC4606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 10:05:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fNIP3PNe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E1051F000D9;
	Sat, 26 Dec 2026 10:05:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798279542;
	bh=5FbI/PHg+Da5BG/rNaWzDMSsjXs+oYYZSqS1SVxkGmw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fNIP3PNe7148suRz97PolPBkJ6yw5VPJE4y8cSBV08ENFdjlOY5uo2Mf0roJco5yq
	 7CSllfoD4j5lcLMyPLvPQ4H7JQvuspsr3TLbrjT2/ZpxKxy0jVumVHMessg11tpnUa
	 ckqk8oAPMue62NFGDw2XHioTW/affABMMAxQGK9HR5wdzKuHwmvg4hWTD9MTfQdNJ5
	 wxnu8YfzqkpG7MwsPjjgiSmjxNCSPJkIGwtnuCiI+y1g5JJ565MZGe69ptZhi/el7V
	 MzNG43pQwNIPCFznFAQ+ri8F4BxhrMVZ5rcSBH4DHV6yGFpCoyWjNDp/mC4MRTwXhF
	 c8wIACKJ4666A==
Date: Sat, 26 Dec 2026 10:05:37 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "Liam R. Howlett (Google)" <liam@infradead.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	maple-tree@lists.infradead.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Pedro Falcato <pfalcato@suse.de>, David Hildenbrand <david@kernel.org>
Subject: Re: [PATCH 43/45] mm: use vma_lookup() in lock_vma_under_rcu()
Message-ID: <ay-RQtvBIgcEZwRM@gremlin>
References: <20261222031645.121343-1-liam@infradead.org>
 <20261222031645.121343-44-liam@infradead.org>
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
In-Reply-To: <20261222031645.121343-44-liam@infradead.org>

On Mon, Dec 21, 2026 at 10:16:35PM -0500, Liam R. Howlett (Google) wrote:
> lock_vma_under_rcu() set up a local MA_STATE and called mas_walk() even
> though it only needs the VMA pointer.  Use vma_lookup() so it takes the
> lighter mtree_load() path without maintaining a maple state.
>
> Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>

Happy holidays! And LGTM so:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  mm/mmap_lock.c | 4 +---
>  1 file changed, 1 insertion(+), 3 deletions(-)
>
> diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> index cadd85b304eaa..f989c5aa49dd2 100644
> --- a/mm/mmap_lock.c
> +++ b/mm/mmap_lock.c
> @@ -322,14 +322,13 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
>  struct vm_area_struct *lock_vma_under_rcu(struct mm_struct *mm,
>  					  unsigned long address)
>  {
> -	MA_STATE(mas, &mm->mm_mt, address, address);
>  	struct vm_area_struct *vma;
>
>  	if (!IS_ENABLED(CONFIG_MMU))
>  		return NULL;
>  retry:
>  	rcu_read_lock();
> -	vma = mas_walk(&mas);
> +	vma = vma_lookup(mm, address);
>  	if (!vma) {
>  		rcu_read_unlock();
>  		goto inval;
> @@ -341,7 +340,6 @@ struct vm_area_struct *lock_vma_under_rcu(struct mm_struct *mm,
>  		if (PTR_ERR(vma) == -EAGAIN) {
>  			count_vm_vma_lock_event(VMA_LOCK_MISS);
>  			/* The area was replaced with another one */
> -			mas_set(&mas, address);
>  			goto retry;
>  		}
>
> --
> 2.47.3
>

--
Cheers, Lorenzo
