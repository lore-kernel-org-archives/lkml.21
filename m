Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816270;
	b=CHCgCQR17R5mQMTK75eewTFuCQMA5uxpgPo07zzcf5hee/ElakKTNPqjncF3GZeCtXww
	 vv9vEHDQRj8NJFNtuM5e1iRMbRCSzi5XefcIWOctAmdEokNe7DyxYSJLpY6V+L8WJin/U
	 Eh2KiLtBImvcTNiO5nQ0BrQHV3Z2P3ndBb9AFHGMY0sgIpcX8TbUUKgWISGhP/mhRO5fR
	 VSiBc0CIUwEoDuu7d67GMxou/adokpD/0EKRA3qfN0MWQl0VTt4zVqm4sejuX4w+DCir0
	 FYUjLvsnnjLG4tdCWUx3bfPri5LPIQpFP4CiFS6/GaHmE22feBgc010+3KqgG/ivudQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816270;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=f2yYXFXRDPKWoThwo20CLXsiG8kceq9RFHrrMo+npT0=;
	b=eO6vJPNHbaKw8fTnQN2I5DBrLs4VrkQVK3GlVPLzoSbYihjkNSlkIZz9wgevaedJ/VkR
	 GEAE/Z4eN8pHxVcK+E6IyASHXY5FISjWww81WxIEzNE9tgY3v1djbQYSgo0gBkxUudpKO
	 Tz2igFSp6CiEKs3IO63fTod0wVOr8Dp1bRfRUPs1aVIAEMPDw3Je9KmdKtuZeYD0RJzBu
	 9f970bQmoxNhVbaGMq62Id7Bo4RcSQ91wJ6SGPcBgSU0n5GB8nIKa7zlw2YrkX7Tclspq
	 qHuyBjE0MF40gygK0qpdw9O43iEmcHE4PN3Y+2hLPTvRkDQfnYAs19cBYzftuyZ49cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hN/g+Ul9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E17C606A334
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hN/g+Ul9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C91A1F0092B;
	Wed,  9 Dec 2026 11:37:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816270;
	bh=f2yYXFXRDPKWoThwo20CLXsiG8kceq9RFHrrMo+npT0=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=hN/g+Ul9KbcimcfyNaTfNe+aBnr86kgLDqK+YTwtromPMQhaCqRL3z3JTcWU4gw4v
	 42NlPYz5dXX6dlHAW15Azv8IY8yaPK/eqvnU5MkPx35T6Jjgf0T50X9nq8r9eZyzhz
	 GIbhYndbU9uBbLL2udaZOTAZfISg3JJVskAW7OH/+e4U9Drd+gx/9OKkcGn2wSkKE0
	 9Np24O7XjkVccHeP44slyvCT9yoV2f0COYJcQj1lgnKTRpuR5qs2rdvp7MZQGVn4Gn
	 0u1+trgsKrd33Can3ZX+XqIsZJzw17qRLdEbBhHvFWJFsWDPDYwuzMRQTXfxHwWjS7
	 ViXDif8+l9D5w==
Message-ID: <611d546c-7a3c-47b5-9dfb-3ddee0e95686@kernel.org>
Date: Wed, 9 Dec 2026 19:37:48 +0800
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
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] f2fs: reference F2FS_IOC_SHUTDOWN in the going-down flags
 comment
To: Nikolai Dokutovich <ndokutovich@gmail.com>,
 Jaegeuk Kim <jaegeuk@kernel.org>
References: <20261129014106.57296-1-ndokutovich@gmail.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261129014106.57296-1-ndokutovich@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 09:41, Nikolai Dokutovich wrote:
> The comment above the F2FS_GOING_DOWN_* flags claims they are used by
> FS_IOC_GOINGDOWN.  There is no such ioctl: the flags are consumed by
> F2FS_IOC_SHUTDOWN, which shares the _IOR('X', 125, __u32) encoding with
> the generic FS_IOC_SHUTDOWN, while XFS_IOC_GOINGDOWN is the XFS ioctl
> the line above refers to.
> 
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,
