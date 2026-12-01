Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132167;
	b=M3rghxAsY+9SY+X5Edw6V0sKgGbKe6mrty0+WCrnSC0v4/Yteew5cxg2qaxVfjINgpf6
	 3T/Yu9tWnO8L8GJV0CLpceqW2XIKvSlqqgZzLItTzp4eAOXFo56+cnX3Zo+75Rik/aifN
	 HZFVUm1Kp+5peixwT69f3wW2O8qjO6ncI1NTQOCiDsgdcZeQzo3tQ5tig8C72bKbRCg0/
	 jZnHwqa/rdx/1SiKCn7iXWDixQL7Lk23Iv6f0BDwL96Uk3g9pOqtF/3cgCBrZnX+S5k9h
	 wyGHUx6iclg9xpx/zKwEEkDxncXHAXq5lX6x1E4gQC44MWLLqJeGPCNb47eg5LTxOWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132167;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rQfR7vpC9pV4yOhF9yGvTDzX6J78SuIeCTcDBof+DLY=;
	b=LVEBGkBOv9W6CdJDajoNh7+0WdisLijDt1jO1EvxgoKLREjUKfTs3/35yCLiDSz5Vz2d
	 YVoQICJJlW+A8oSZ/DtCm5piR9i1RsMX6Im/C7CxaKQzdxght4TERBLWyscnrjZFeB3aS
	 b7REcm563apiy6P8rO+3whbkGYqv3aPaZL76ynPaXzVA+mRuoSjaCtjWRsDY+GFMl7SCn
	 fLD2u0uXdAs8YXJLpZ0aa7uZvlaGQFxaV5Qk374GylNgUKZM4Km5UL3u1ZQ6cH/7ynGUI
	 6d2mRHqc3qMPrbkb2/WClOXBDrx+1zA+XXDmcRHOIuK8U/o9iUeIqimUbgj3g7f2RDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TV6KGYix;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 660AD606A69D
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:36:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TV6KGYix
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E46F11F00927;
	Tue,  1 Dec 2026 13:36:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796132166;
	bh=rQfR7vpC9pV4yOhF9yGvTDzX6J78SuIeCTcDBof+DLY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TV6KGYixnSVbAfo4WjZdLtPayObnhLhzCKANb5VOIDu0j9666yNdV+/wX7c2SWbE4
	 qt9XW1hnx25jilv47ex37a6+397cJjt3HbAqABbshemvaN1ePerCdbpl3LBQqurXwM
	 LgQaEZNVA75CZHexoKG47jfNgeAax9iQiR6VshIn+upy8oC65YSfLRvc59lhDYLXhz
	 q+yftZFGYu32YR7PGNk7c8tYwXRWk9jpTqblw/keNtAOOLLnt/oC24TYEc1KLLtNrV
	 /LpHwlh+YKxOfGg5HCQms9o41VEtzHw39YdIZ82MphAcPjtnMUCuC7hcRWTjkbpXvN
	 +Sw9w4Kdeh1kA==
Date: Tue, 1 Dec 2026 13:36:02 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "Baek Kyu, Kim" <pocj8ur4in@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>, David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 RESEND] mm/secretmem: Keep locked memory accounting
 until inode eviction
Message-ID: <aw7M4utOwkNBLBFX@gremlin>
References: <179600882107.30666.13893484586058179051.c113-v4-resend@gmail.com>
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
In-Reply-To: <179600882107.30666.13893484586058179051.c113-v4-resend@gmail.com>

On Mon, Nov 30, 2026 at 12:20:21PM +0900, Baek Kyu, Kim wrote:
> A secretmem inode can outlive its original file. An O_PATH descriptor
> opened through /proc/self/fd keeps the inode and its unevictable folios
> alive after the mapping and original descriptor are closed. The file
> release path nevertheless drops the locked-memory charge, allowing the
> same user to reuse RLIMIT_MEMLOCK while those folios remain allocated.
>
> Move private-state and locked-memory accounting cleanup to inode eviction,
> after truncating the page cache. Keep secretmem_users active over the same
> lifetime so the hibernation guard covers retained secret pages.
>
> Initialize private state after creating the secure inode. The filesystem
> root and an inode evicted before state attachment have no private state,
> so skip private cleanup in those cases. Once state is attached, iput()
> handles file-creation failures and releases the user reference on eviction.
>
> Fixes: 97d34aa65c29 ("mm/secretmem: properly account locked pages")
> Signed-off-by: Baek Kyu, Kim <pocj8ur4in@gmail.com>

Looks reasonable so:

Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
> Resend: the previous v4 delivery wrapped the diff; no code changes.
>
> Link to previous v4: https://lore-kernel.gnuweeb.org/lkml/CAGDrb2WMTPt2Aj30TtUPyWn_VtUaaTmpmphERgdWLY-9zY80NA@mail.gmail.com/
>
> Changes in v4:
>   - Restore private-state allocation after secure inode creation.
>   - Explain why inode eviction can encounter a NULL private state.
>
> Link to v3: https://lore-kernel.gnuweeb.org/linux-mm/179586776810.146060.16432032400935006500.c113-v3@gmail.com/
>
> On arm64 QEMU/KVM, an 8 KiB RLIMIT_MEMLOCK allowed the original kernel
> to fault a third 4 KiB secretmem page while O_PATH retained two pages.
> This patch rejected that fault until the last O_PATH reference closed.
> Injected security-init, state-allocation, and file-allocation failures
> returned the expected errors and released attached state at inode eviction.
> The hibernation guard remained active while O_PATH retained the inode.
> W=1 used KCFLAGS=-Wno-error for unrelated GCC 16 warnings; secretmem.c
> had none. KASAN, lockdep, a full hibernation cycle, and long-running
> concurrency were not tested.
>
>  mm/secretmem.c | 30 +++++++++++++++++-------------
>  1 file changed, 17 insertions(+), 13 deletions(-)
>
> diff --git a/mm/secretmem.c b/mm/secretmem.c
> index b3f79ad56..706ef6e1b 100644
> --- a/mm/secretmem.c
> +++ b/mm/secretmem.c
> @@ -189,14 +189,7 @@ static void secretmem_destroy_inode_priv(struct inode *inode)
>  	free_uid(state->user);
>  	kfree(state);
>  	inode->i_private = NULL;
> -}
> -
> -static int secretmem_release(struct inode *inode, struct file *file)
> -{
>  	atomic_dec(&secretmem_users);
> -	secretmem_destroy_inode_priv(inode);
> -
> -	return 0;
>  }
>
>  static int secretmem_mmap_prepare(struct vm_area_desc *desc)
> @@ -216,7 +209,6 @@ bool vma_is_secretmem(struct vm_area_struct *vma)
>  }
>
>  static const struct file_operations secretmem_fops = {
> -	.release	= secretmem_release,
>  	.mmap_prepare	= secretmem_mmap_prepare,
>  };
>
> @@ -274,6 +266,7 @@ static int secretmem_init_inode_priv(struct inode *inode)
>
>  	state->user = get_uid(current_user());
>  	inode->i_private = state;
> +	atomic_inc(&secretmem_users);
>  	return 0;
>  }
>
> @@ -296,7 +289,7 @@ static struct file *secretmem_file_create(unsigned long flags)
>  				 O_RDWR | O_LARGEFILE, &secretmem_fops);
>  	if (IS_ERR(file)) {
>  		err = PTR_ERR(file);
> -		goto err_free_priv;
> +		goto err_free_inode;
>  	}
>
>  	mapping_set_gfp_mask(inode->i_mapping, GFP_USER);
> @@ -309,11 +302,7 @@ static struct file *secretmem_file_create(unsigned long flags)
>  	inode->i_mode |= S_IFREG;
>  	inode->i_size = 0;
>
> -	atomic_inc(&secretmem_users);
> -
>  	return file;
> -err_free_priv:
> -	secretmem_destroy_inode_priv(inode);
>  err_free_inode:
>  	iput(inode);
>  	return ERR_PTR(err);
> @@ -335,6 +324,20 @@ SYSCALL_DEFINE1(memfd_secret, unsigned int, flags)
>  	return FD_ADD(flags & O_CLOEXEC, secretmem_file_create(flags));
>  }
>
> +static void secretmem_evict_inode(struct inode *inode)
> +{
> +	truncate_inode_pages_final(&inode->i_data);
> +	clear_inode(inode);
> +	/* The root has no state; failed setup can call iput() before attachment. */
> +	if (inode->i_private)
> +		secretmem_destroy_inode_priv(inode);
> +}
> +
> +static const struct super_operations secretmem_super_ops = {
> +	.statfs		= simple_statfs,
> +	.evict_inode	= secretmem_evict_inode,
> +};
> +
>  static int secretmem_init_fs_context(struct fs_context *fc)
>  {
>  	struct pseudo_fs_context *ctx;
> @@ -342,6 +345,7 @@ static int secretmem_init_fs_context(struct fs_context *fc)
>  	ctx = init_pseudo(fc, SECRETMEM_MAGIC);
>  	if (!ctx)
>  		return -ENOMEM;
> +	ctx->ops = &secretmem_super_ops;
>
>  	return 0;
>  }
> --
> 2.55.0
>

--
Cheers, Lorenzo
