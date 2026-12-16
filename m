Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436585;
	b=z4Uslng1dbbSYqjUvM09VU7X07l5Ph40s6ahpqAOuQgq6fdwRSyrjBjiiCuwD/RD1E1G
	 7mXGyFntLjL2cvGP5mh5/gJ6XVjeNt5FhLuVYHIoMg9HQAABXltCBpiVkH2Gi7bxrya2D
	 /Td1LaDVwh01y01cgryurX36y3A3JXdEO6zVzT7gzKTpr8ohrpes/LMxZAOk3TBFS/DfP
	 lzO1Kx+ibUR+9QLpMO7WzOmMQ/r78G90f/1tlEi2ZUqexBY4Ho+3uKqAqi8s35ia2B+qc
	 aUTThWkHeC7MLEOwrI+RjGJnZlHNdC5Paj8nH9mUALKbV3QJKIYjtVKPzVpWFcwB8yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436585;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WOyOSNXx102AoCeVFIqeh0QKdNo3IyO5BXQq6bv+RJE=;
	b=2W4XCYd/aDAz3GI2GtgSXn8y4MHNB7mpaJSMz0Cq8EFwaiQI1Ajxtz3JQOgtSJTyu4Dw
	 2JSku4s99NN6diSBQo/ZpBL421rCgLhB1qKFj0kkHbNGNMBydu56uo/wc82pgjgEvjVPc
	 7kHwec9VvWjjtQNxYuNTplzVf0WiFfON6hSHPzQl/z5LCE/Hb/JOHsNbEK5/hX8eKxHvf
	 +4hPe/jpIpFkeXqrNL4RL1rADvUwfy7pXqIi4UiIiC2nNBaclJoemB5/e/xrIVMUivDoG
	 rEFK+xzkTg8LzTbXkN7xNDZS3bwvCNMrZdgtcikCoQZyjMrAaI57HDaVuBR9F1/y0GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ABy714t9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57155606A324;
	Wed, 16 Dec 2026 15:56:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ABy714t9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26EAF1F00936;
	Wed, 16 Dec 2026 15:56:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436584;
	bh=WOyOSNXx102AoCeVFIqeh0QKdNo3IyO5BXQq6bv+RJE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ABy714t9dvf3tsLwV2GDuvXgGezbkRJQQPbPNMqtBJQIX3sxyvqyXpaKkGQeXEzQF
	 OO1uxFzlSF0QKzTYm9oVWpzhdMgkcGclN4dkAT70dRjVFntbzzxI7XesP5XsclHAER
	 kaHScXDmBIGHQEUt4n0lUxzQ2ErtDlqIpzI6TdO/RI2qWEuu4DxOqrViGm2gnPvqTZ
	 eYk6QU2P8+qbDkiDybUtIL6YDBp6B7ioXtWtvcKdtcMaaBbKt+jJ2ZNSOXwfOj/gbC
	 SFRQlvKGxv+A65ZjYe0H82h1fgN2fTQZBNQf+CuBe/jGHasuf4NnDLJbHBBfWOuvnS
	 232OyvlDUCt5Q==
Date: Wed, 16 Dec 2026 15:56:20 +0000
From: Simon Horman <horms@kernel.org>
To: yuanfuxie@stu.pku.edu.cn
Cc: shenjian15@huawei.com, shaojijie@huawei.com, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, yangshuaisong@h-partners.com,
	kees+treewide@kernel.org, chenhao418@huawei.com,
	tanhuazhong@huawei.com, linyunsheng@huawei.com,
	lipeng321@huawei.com
Subject: Re: [PATCH net] net: hns3: shut down timer and work in
 hclge_state_uninit
Message-ID: <20261216155620.GK192805@horms.kernel.org>
References: <20261210080227.4194167-1-yuanfuxie@stu.pku.edu.cn>
 <20261216154932.1002112-1-horms@kernel.org>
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
In-Reply-To: <20261216154932.1002112-1-horms@kernel.org>

On Wed, Dec 16, 2026 at 03:49:32PM +0000, Simon Horman wrote:
> This is an AI-generated review of your patch. The human sending this
> email has considered the AI review valid, or at least plausible.
> Full review at: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210080227.4194167-1-yuanfuxie@stu.pku.edu.cn?part=1
> ---
> net: hns3: shut down timer and work in hclge_state_uninit
> 
> This commit changes hclge_state_uninit() to use timer_shutdown_sync() and
> disable_delayed_work_sync() instead of timer_delete_sync() and
> cancel_delayed_work_sync(). The goal is to stop an in-flight misc IRQ, or
> hclge_reset_event(), from re-arming reset_timer or re-queuing service_task
> after they have been drained during removal.

...

> [Severity: Low]
> The Fixes: tag points at 7be1b9f3e99f ("net: hns3: make hclge_service
> use delayed workqueue"). Does that commit actually introduce the race
> described here?
> 
> As far as I can tell, 7be1b9f3e99f only converted the periodic
> service_timer and service_task into a delayed_work. At that point,
> hclge_reset_task_schedule() still queued the separate
> hdev->rst_service_task work_struct, not hdev->service_task. That
> commit also did not touch hdev->reset_timer, or the ordering of the
> misc vector teardown in hclge_uninit_ae_dev(). This change would not
> fix anything on top of that tree, because the requeue path it closes
> does not exist there yet.
> 
> The pieces this patch deals with seem to come from other commits:
> 
>   - The uninit ordering, where the work is cancelled before the misc
>     vector is disabled, goes back to 466b0c00391b ("net: hns3: Add
>     support for misc interrupt").
>   - hdev->reset_timer was added by 65e41e7e6838 ("net: hns3: add
>     error handler for hclge_reset()").
>   - rst_service_task and mbx_service_task were folded into
>     service_task by 1c6dfe6fc6f7 ("net: hns3: remove mailbox and
>     reset work in hclge_main"). That is the point where
>     hclge_misc_irq_handle() -> hclge_reset_task_schedule() starts
>     re-queuing the delayed work that is being disabled here.
> 
> This is aimed at net and stable, and the backport tooling uses the
> Fixes: tag to decide which trees need it. Could you recheck the
> history and pick the right commit? That would be 466b0c00391b for the
> ordering problem in general, or 1c6dfe6fc6f7 if you want to scope it
> to the unified service_task path. Should the reset_timer half also
> reference 65e41e7e6838?

The other issues raised by this AI-generated review are pre-existing,
and I think we can treat them as out-of scope wrt this patch.

But I think that the above issue regarding the Fixes tag is correct and
should be addressed. Possibly by the maintainer updating the tags when
applying.

I recommend:

Fixes: 1c6dfe6fc6f7 ("net: hns3: remove mailbox and reset work in hclge_main")
Fixes: 65e41e7e6838 ("net: hns3: add error handler for hclge_reset()")

The patch itself looks good to me:

Reviewed-by: Simon Horman <horms@kernel.org>
