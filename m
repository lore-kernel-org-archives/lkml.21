Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266727;
	b=aiRYPvDgLGQ0GqJJLS8HYOton2xliyQQJkjKGueCD66Qggp3P0RPF1/nQU0kYD2EwKUs
	 ahCNIzqICz43+YgCzwjbm8Usb+YsX5ZETDp3eAZRmfiONmVHf7+Enq/DI3HKlmeNXbIM+
	 QaI8wT37M1A25qxGiizxjs+dmnv01xJtMYjke2QAgEQ46PdmaTGas06lQtczh2/C/5uSp
	 6KXAD8y8q4hKsosW8XCiRKVX7mxyFe4tUoeU+CXCq77HFGXrnESjj0Jrz0Lo2CJcepILZ
	 HacHLW+knQ7SzOjQDm8Ggo9UuKwo1dQH3GpSqVrwODBN/m/MII7d/276euSV33/1FtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266727;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=GFeBcfe/PFGIFDtUcGJHYMBS8uBgTBEqIFsqDNv0fOE=;
	b=a0jDCdHDDmBf2i09JT6S/w8avyjF0AcrHam+NLyv9Yv0jkPW8zNkY3r+s+k9HYbpRmBr
	 GIWVGxVX6QxILobhljCSDKt2YZi6yC0kogEdt1tsTGcJjKb1kArevFQ4f9U+puvYPTm7H
	 7Trutv62r8cJ2FPvo9yqLEoenMHTU3gCSILOcK4OxUh4xo3/v4zYWnBcwPvxQMTxrsV9q
	 5xCIH8zZFh/lJQohbguPfS2HuB8mF210epoT1UpsZky/Z+DPdUFqNzFVkRzracrDb/xd0
	 AX3k4vps/vuOdCeo+4J3N5zVC/LAg7rbxHl4V1e7UEH9MT1sbGVTvi6e8BOPbcUKVwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MgM27eyK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F56606A686
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:45:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MgM27eyK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BF1F1F01564;
	Mon, 14 Dec 2026 16:45:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266727;
	bh=GFeBcfe/PFGIFDtUcGJHYMBS8uBgTBEqIFsqDNv0fOE=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=MgM27eyKIsRWAwq+DwboNVqcuhLcExiX5cMeWzf4mAZxUwRqJsDnj2mGuzXSM0RMY
	 L5tNpC/fVLaWuw5V+CA4H+nPRyPEDf0R3l3yhD0iQPG6vZuFtkfPt6HMm3IndWEPn4
	 KpWn+wUraOXieiZLvHrPgT6i70ZjUgk4d5cpphflUZU4JUnbLDTELYx0WZURjA/uUi
	 hAbpzhiUcA/sPZ1IqyhbucChmFVoe2DPbinU4JnjqIWJ7OB8bhnTPK/21hsmbK9If6
	 o+/recHbnBR3WfZE7bVBVzXVXdEAYIxPI4TCOvQHW1MSeREMxdehBSJ8IX+66Dug1B
	 ShiJgvBhsdrxA==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 397F2CE0A73; Mon, 14 Dec 2026 08:45:27 -0800 (PST)
Date: Mon, 14 Dec 2026 08:45:27 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Michal Hocko <mhocko@kernel.org>
Cc: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>, linux-mm@kvack.org,
	LKML <linux-kernel@vger.kernel.org>, Michal Hocko <mhocko@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v4] mm, oom: move MMF_OOM_SKIP after page table releasing
 in exit_mmap
Message-ID: <ed0c3747-1cd8-4dd3-8761-1634329d33d9@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <dc25a189-620b-4a4b-99de-320fc705c56e@paulmck-laptop>
 <20261214134257.37706-1-mhocko@kernel.org>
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
In-Reply-To: <20261214134257.37706-1-mhocko@kernel.org>

On Mon, Dec 14, 2026 at 02:42:57PM +0100, Michal Hocko wrote:
> From: Michal Hocko <mhocko@suse.com>
> 
> OOM victim could have consumed quite a lot of memory through page tables
> and those are currently released after we set MMF_OOM_SKIP in the
> exit_mmap path. If the memory consumed through the address space is not
> sufficient to recover from the OOM (e.g. most of it is shared memory
> etc.) then we could go after another oom victim even though page tables
> could have released enough memory to prevent from that.
> 
> Move MMF_OOM_SKIP in exit_mmap path after page tables freeing to capture
> as much memory as possible to be released. We need to wait for RCU
> callbacks to see that memory freed.
> 
> In order to prevent oom reaper or process_mrelease to stumble over freed
> page tables they are checking MMF_OOM_SKIP under mmap_lock for read
> which is synchronized with MMF_OOM_SKIP set under exclusive lock after
> page tables are freed.
> 
> The move is safe from the forward progress POV too because oom_reaper
> will run concurrently in case the exit path gets stuck and also if RCU
> callbacks are not making forward progress for whatever reason and it
> will bail out by setting MMF_OOM_SKIP. Up until exit_mmap takes the
> exclusive mmap_lock they will cooperate in releasing the address space.
> We are going to see less memory freed by the oom reaper because it
> cannot tear down page tables directly but that should be acceptable.
> Please note that the reaper execution is delayed so the freeing should
> be typically done the exit path.
> 
> Reported-by: Chris Mason <mason@kernel.org>
> Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Signed-off-by: Michal Hocko <mhocko@suse.com>

From an RCU viewpoint:

Reviewed-by: Paul E. McKenney <paulmck@kernel.org>

> ---
> Changes
> since v1
>         - restore tlb_flush_mmu after unmap_vmas
> since v2
>         - dropped rcu_barrier from the oom_reaper path as there might be
>           an obscure case when RCU grace period might allocate
>           https://lore.kernel.org/all/ed6c5f64-7afe-45a2-8d18-e4e1c0052840@paulmck-laptop/T/#u
>         - set MMF_OOM_SKIP unconditionally in exit_mmap path
>         - reworded the changelog to better describe the actual problem
>           and explain the coordination and synchronization between exit,
>           process_mrelease and oom_reaper
> since v3
> 	- do not rcu_barrier if MMF_OOM_SKIP is already set to prevent
> 	  pointless barrier (sashiko)
> 
> Lorenzo, I have preserved your r-b because the last change is trivial
> and my crystal ball tells me you would agree. But please let me know
> if you feel otherwise.
> I believe this is the last version of the patch. We have concluded with
> Paul that rcu_barrier is ok(ish) even if sashiko thinks otherwise[1].
> 
> [1] https://lore.kernel.org/all/dc25a189-620b-4a4b-99de-320fc705c56e@paulmck-laptop/T/#u
> 
>  mm/mmap.c | 18 +++++++++---------
>  1 file changed, 9 insertions(+), 9 deletions(-)
> 
> diff --git a/mm/mmap.c b/mm/mmap.c
> index 4cb18b217048..982d50690997 100644
> --- a/mm/mmap.c
> +++ b/mm/mmap.c
> @@ -1314,19 +1314,11 @@ void exit_mmap(struct mm_struct *mm)
>  	/* Use ULONG_MAX here to ensure all VMAs in the mm are unmapped */
>  	unmap_vmas(&tlb, &unmap);
>  
> -	/*
> -	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
> -	 * killer will only skip this mm if it's already freed all it can.
> -	 */
> +	/* Free batched pages during unmap_vmas ASAP for oom victims */
>  	if (mm_is_oom_victim(mm))
>  		tlb_flush_mmu(&tlb);
>  	mmap_read_unlock(mm);
>  
> -	/*
> -	 * Set MMF_OOM_SKIP to hide this task from the oom killer/reaper
> -	 * because the memory has been already unmapped.
> -	 */
> -	mm_flags_set(MMF_OOM_SKIP, mm);
>  	mmap_write_lock(mm);
>  	unmap.mm_wr_locked = true;
>  	mt_clear_in_rcu(&mm->mm_mt);
> @@ -1334,6 +1326,14 @@ void exit_mmap(struct mm_struct *mm)
>  	free_pgtables(&tlb, &unmap);
>  	tlb_finish_mmu(&tlb);
>  
> +	/*
> +	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
> +	 * killer will only skip this mm if it's already freed all it can.
> +	 */
> +	if (mm_is_oom_victim(mm) && !mm_flags_test(MMF_OOM_SKIP, mm))
> +		rcu_barrier();
> +	mm_flags_set(MMF_OOM_SKIP, mm);
> +
>  	/*
>  	 * Walk the list again, actually closing and freeing it, with preemption
>  	 * enabled, without holding any MM locks besides the unreachable
> -- 
> 2.56.1
> 
