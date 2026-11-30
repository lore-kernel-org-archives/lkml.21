Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053485;
	b=uwVJjO5aDq/YvXJxyacREtZ/Njq1BD0uf57Zk2lyWB9kx1scGDOrXpsgbBWGMrl2U/Zt
	 Xux2JnTRW1aeLMNrU6ilD5zmirEqFScB8jjihs+B7gmm8xwYjvzKz9sefM6XlAt0BGTba
	 goa7QtU3ClzsE5fRhUe+sSrNW7aR2saz0oSFqdvhO9gijrpLmJ6pCwoDH0I5r4A9+tttl
	 EeamkxiCI255ElxeyYs3rFC8kI/re0YoeUFwQNrscap78XXlKBfNbJ/EOaa6Rff+zdp7h
	 9VDcpUITbl5WTN+sgF5V8F9wT4zSOgnGzGc17tsNNk+7KQAWYj4ivVBss966Z0K8PGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053485;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=7NbXJ6ieR02CEGiconi6OGskU6TXSbfEUvuLs1TK+vM=;
	b=1O4SqNarLxZZlwKwQjDm32lDc0OHe499DPC2I0PuEE2F9Qe47/fhXtPovh4gFhO5e7OP
	 Qv4XRzkWO15O/BphKUlKXlcbQnp+ZZLUqVxLS3aS6h9YIlf5IxF5foqHGGYqEA58nJJsS
	 vzDBpUpmDZoxa4uC6Y4tHmYmcbDxKGZ5+s2wIGN9f/DYKIFZqV3pwCpB9JokvCjT5oWxt
	 /pEEBs2kQEsNbu/QwyWn6LB9xcSEtpRh/bchVQjkmciYxRb+L7idTfR6QaU5XkDWyz6Nh
	 QlEp8Tgq0ok0dx4fIT3J1osngYj4CtIXsC0CaeXhfV7p4U6gnrUQAhAPNLbGeiAdd0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dkylHpWO;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5CC67606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CC67606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dkylHpWO
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 10A331595;
	Mon, 30 Nov 2026 07:44:42 -0800 (PST)
Received: from [10.57.63.145] (unknown [10.57.63.145])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 978A63F86F;
	Mon, 30 Nov 2026 07:44:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796053484; bh=ButBiPLMCfe/sCrJ7rNXveqo5f4RwOFX6j9t4oJhC40=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=dkylHpWOJXELg8dt35rCfTmmVmU42288hcCsS3CFcUCKeZt5BZxC9YODYHvnbO1SH
	 6QILi7etGmL9Tt9uCMx83Vj76GTUlCrF2qfWM+DfXvrBWXyNihtfD0SiiHKRH+YB18
	 NHcg0dWAVIGwWZDbQdsnk2/F/1GwE3vsoWwqHM4A=
Message-ID: <45935cdb-ffdb-4dd3-92a6-26b4ac626ed7@arm.com>
Date: Mon, 30 Nov 2026 15:44:40 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/panthor: Fix NULL pointer dereference in sync signal
 cleanup
To: Tuo Li <islituo@gmail.com>, boris.brezillon@collabora.com,
 liviu.dudau@arm.com, maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261113094456.5000-1-islituo@gmail.com>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <20261113094456.5000-1-islituo@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 13/11/2026 09:44, Tuo Li wrote:
> In panthor_submit_ctx_add_sync_signal(), drm_syncobj_find() may return
> NULL. The function then jumps to err_free_sig_sync, where
> panthor_sync_signal_free() unconditionally calls drm_syncobj_put() on
> the NULL pointer, causing a NULL pointer dereference.
> 
> Check sig_sync->syncobj before calling drm_syncobj_put() to avoid the
> NULL pointer dereference.
> 
> Fixes: 4bdca1150792 ("drm/panthor: Add the driver frontend block")
> Signed-off-by: Tuo Li <islituo@gmail.com>

Reviewed-by: Steven Price <steven.price@arm.com>

I'll push this to drm-misc-fixes.

> ---
>  drivers/gpu/drm/panthor/panthor_drv.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/panthor/panthor_drv.c b/drivers/gpu/drm/panthor/panthor_drv.c
> index dc8d0191aef4..8d73956530a8 100644
> --- a/drivers/gpu/drm/panthor/panthor_drv.c
> +++ b/drivers/gpu/drm/panthor/panthor_drv.c
> @@ -364,7 +364,9 @@ panthor_sync_signal_free(struct panthor_sync_signal *sig_sync)
>  	if (!sig_sync)
>  		return;
>  
> -	drm_syncobj_put(sig_sync->syncobj);
> +	if (sig_sync->syncobj)
> +		drm_syncobj_put(sig_sync->syncobj);
> +
>  	dma_fence_chain_free(sig_sync->chain);
>  	dma_fence_put(sig_sync->fence);
>  	kfree(sig_sync);

