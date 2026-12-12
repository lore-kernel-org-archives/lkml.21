Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797062130;
	b=UhHBOfO0SiIiUehojNjdZf5+hsm8N4EKCnV5mUekyEqfIhCluJ4LppsQzpKhSGxTF14R
	 jq7Xc7RM9pKBCR3PMJhuCnVOujIKQynCtKkLK6vgCaXlQcN8u/SrqXspO5w64fooaygaw
	 Nx7b4WpTo1UpQSemtfP0JVmSMDZBbbKDHl+2/BLdjfwZQQShPX1QvR9mDYQruyHKG6chf
	 cpzc7AoMVhbEcNmsfaiwFoxJC4e4P7ih2AaFtbcnxARrKKLPSzmy+YpUIyN1qw5bj/osP
	 YgprxNW90gV2PiTPcre/vDtGd2p6Rm1cBmM8a63CrgR9mAJ81UnSUctpCDG1zy+4kYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797062130;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VvnY620yY9R8cocyxDELZhAC4uLAmes9eg81qJ0vfNo=;
	b=X0L2jSF4h45CPBHvCqn6mYiVW6dHae0fDBffqOr6jk5lKusQotO6oxbMZU4WZ/SLs8PL
	 YRrIeexSTXw/7TwXkI8db+W9Ekdm8pbVtLp2iqVY121PRnzAmvUXZcS7hDxOaaKnnlXBG
	 1kjSUorfBi8dSXiOaR5gXsk90rYlWb6+qySk6qHpDo3uW4WEDTrep8iGjPSmIZJjVoqs9
	 CgbtMvsctaTlv3s3prPbND5cn5LxlYoVJXSeT0YNKqOEaxqWvNbsP54s0Mi6P1BuV0ROH
	 HK36hGht+ijc+29SVysFOhAJ4pvVdAVdUvBT9yxPVa+ebYNJxuw39qWTQ0cpBi+4wkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QnSutTnu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E17A2606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:55:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QnSutTnu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 815D31F00936;
	Sat, 12 Dec 2026 07:55:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797062129;
	bh=VvnY620yY9R8cocyxDELZhAC4uLAmes9eg81qJ0vfNo=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=QnSutTnugjpfuKV+z/ELL0Z1obtWiHiHNEGkxTYSsHo6qxwU8P0osVyJ8MBFqAgKL
	 XdgQRv0RVn2I7ZF8xji+FHWcSFisa1SooVxQUDaP03C4oiFCl2aD1jaAkcn2ZA0hgF
	 7eA0vzgk3MPdY61TIjOdrmjpEVANmRRTi8Buejaqan7MjKADA7aq+L0xyma5boby0V
	 gnb6l3rWtTrmGDCxB+bSjjlsp+KVz0kltaRZAJ/uSnmkoZJv9i9J3z6nUPBoQQXIFx
	 Vq0D0lDVwpUt6f8mZmPwIQQQgLVUV+X0V0pSRGiHMJglOtc+eM5E0gJCQLCJNd3YcJ
	 Vv2XfqYv6N4Sg==
Message-ID: <7d7c3d10-b9ae-42c3-bcb5-a6d341f73ed3@kernel.org>
Date: Sat, 12 Dec 2026 15:55:26 +0800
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
Cc: chao@kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 linux-kernel@vger.kernel.org, stable@kernel.org
Subject: Re: [PATCH] f2fs: compress: avoid sleeping in atomic context in
 f2fs_decompress_cluster()
To: Jiahao Luo <luojiahao.fs@bytedance.com>, Jaegeuk Kim <jaegeuk@kernel.org>
References: <20261212073701.1953219-1-luojiahao.fs@bytedance.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261212073701.1953219-1-luojiahao.fs@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/26 15:37, Jiahao Luo wrote:
> f2fs_decompress_cluster() can be invoked directly from bio completion
> (softirq/IRQ context) when in_task is false.  If a compressed cluster is
> corrupted and the clen sanity check fails, the error is reported with
> fserror_report_file_metadata(GFP_NOFS), which may sleep and trigger a
> scheduling-while-atomic bug:
> 
>   BUG: sleeping function called from invalid context at include/linux/sched/mm.h:322
>   in_atomic(): 1, irqs_disabled(): 0, non_block: 0, pid: 0, name: swapper/1
>   preempt_count: 101, expected: 0
>   Call Trace:
>    <IRQ>
>    __might_resched
>    mempool_alloc_noprof
>    fserror_report
>    f2fs_decompress_cluster
>    f2fs_handle_step_decompress
>    f2fs_read_end_io
>    ...
>    handle_softirqs
> 
> Use GFP_NOWAIT when !in_task, so that the error report never sleeps in
> atomic context.  In process context, keep GFP_NOFS as before.
> 
> Fixes: ccc6436abb84 ("f2fs: support to report fserror")
> Cc: stable@kernel.org
> Signed-off-by: Jiahao Luo <luojiahao.fs@bytedance.com>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,
