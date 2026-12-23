Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991767;
	b=xf1CVBEP++G9OcidRJdDqhMLP0d/o4bJNDNa1RDZg1otdfY4jYcsEPwcUHVsqboHWK5P
	 V0FXHsdYDmj9FaDOEn+6Z4egNCeaCN+2RJn71ROREH96tZS3fSiIlVZt/tNp2NogJL1I3
	 xw37nUOw9bGoQm6mUKyiAT0To3gMgbhZAOh9DJQkLrKz+SaW+Zp6sWnAmL2weCy70Bdm/
	 pSiK1nuLj2fFUghSbMILmB1jt8Y1piuBR/p5VD1WJ/cJqC9AHIvxbDcqPMs2xNfzAUe1A
	 S8Q49kEdcY3pRsvNoiUtJJxm/+e0jA/bDjvmPtFM7xqFgd712OK+O1XcT3ELRwJNI3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991767;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=AazEou6Tu4TPnoqM/1gTzTtN0HUMi2O+R+173SKdp9w=;
	b=XjoJDFDJ+lkIqseSYT22szTvbYKUtnWJRVp4eI34hnMg4MT0yYSvxb1HiJNUFiJ8DnwG
	 usx9sxI0YBeLNMRzTk2JXj1m0FXhJrnT5rCQ1vB0zeietMDc0iZu8ueGiJfO1hZrnxFc6
	 rH26A+EhZQx/28Y3AzV6CYlAWYLtppIfwyQVvrhC6ABbn3FePQgg0W1e4ZMeY7nchtSqh
	 U5hINTshJYH9Ue9IKuAVkDewlZxCtLs8VjaxjHdYg1K8hZz71eVvoncZ15s2eq+ckCaZE
	 TfVUqKSVqQq1eSOfRUqUmof2LskBgoZ9C1R8zYdbgobYU5Vg5tw0jXpttnJ9a0sIbKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ty/hy0hH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 434C7606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 02:09:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ty/hy0hH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B2C11F000D9;
	Wed, 23 Dec 2026 02:09:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797991766;
	bh=AazEou6Tu4TPnoqM/1gTzTtN0HUMi2O+R+173SKdp9w=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=Ty/hy0hHqMU7deKOyRVMLIQWTvKQcl3HM5aNiU3tJDihv3nRWmJrkFwzNr+Ld7xto
	 kRwYc0022JzaPCY0tsq/6/0UnN4KrxX/IUyWyd5Kzksu1k/I3hGp3+ThE+7oLa4I39
	 v+PeaCsM0sji0J5GFEW2U2DeSKrHeQoWonqLIOX8JcTSJwJs61ixKd1V2K1fi+PLFQ
	 +bUyHKNXkqSfPXs2BSODc6vX4rhocZp92IaEafPg4+FutFKhOYT6U4Gofc4jG6pXW7
	 OlsEZrdDPkkAzrYatBaqIl+q3v8IwS5lHhBJdNhBSeeDRVXfkNswhKNhpX1YS0bccK
	 YelhzXVDioGxw==
Date: Tue, 22 Dec 2026 18:09:25 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Yuho Choi <oss.patchbox@gmail.com>
cc: Juergen Gross <jgross@suse.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, 
    xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] xen/pvcalls: end the ring grants when create_active()
 fails
In-Reply-To: <20261212174841.1056612-2-oss.patchbox@gmail.com>
Message-ID: <a691490b-3bd1-8a32-15db-24368f71a94a@kernel.org>
References: <20261212174841.1056612-2-oss.patchbox@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Sat, 12 Dec 2026, Yuho Choi wrote:
> create_active() grants the 16 data pages and the interface page to the
> backend before it sets up the event channel. If that fails, it frees
> only the event channel, and the callers then free the pages with all 17
> grants still active: the refs leak, and the backend can still map the
> pages after they are reused. End the grants as
> pvcalls_front_destroy_active() does.
> 
> Fixes: cb1c7d9bbc87 ("xen/pvcalls: implement connect command")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
> ---
> An LLM helped me write this patch and the reproduction test, and run
> the test.
> 
> This applies with or without my earlier patch for this file [1].
> 
> Tested on xen/tip for-linus-7.4a 2b66f2cc7532, as an HVM guest under
> QEMU's KVM Xen emulation with a local, test-only pvcalls backend. A test
> module took all free event channels, so pvcalls_front_connect() failed
> in create_active() with -ENOSPC. Two seconds later the backend could map
> 17 refs it had never been given, and wrote into them. Without this patch
> (3/3), page_poison=1 then reported "pagealloc: memory corruption" 10
> times. With it (3/3), no new ref could be mapped and nothing was reported.
> 
> [1] https://lore.kernel.org/r/20261212155943.905304-2-oss.patchbox@gmail.com
> 
>  drivers/xen/pvcalls-front.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/xen/pvcalls-front.c b/drivers/xen/pvcalls-front.c
> index 3e7aa807c317..4c2471f6cb00 100644
> --- a/drivers/xen/pvcalls-front.c
> +++ b/drivers/xen/pvcalls-front.c
> @@ -455,6 +455,9 @@ static int create_active(struct sock_mapping *map, evtchn_port_t *evtchn)
>  out_error:
>  	if (*evtchn > 0)
>  		xenbus_free_evtchn(pvcalls_front_dev, *evtchn);
> +	for (i = 0; i < (1 << PVCALLS_RING_ORDER); i++)
> +		gnttab_end_foreign_access(map->active.ring->ref[i], NULL);

ring->ref[] lives in the page shared with the backend, so this trusts
backend-writable data again, which your other patch just stopped doing.
Please use the private copy instead:

  gnttab_end_foreign_access(map->active.data_refs[i], NULL);

with that:

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>



> +	gnttab_end_foreign_access(map->active.ref, NULL);
>  	return ret;
>  }
>  
> 
> base-commit: 2b66f2cc753243a6adb3e9a5c038b0fc59ba7ec9
> -- 
> 2.56.1
> 
