Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500074;
	b=oCbSEVInxRBxoMcYf9M0x+vPktHQngPvS22W3AU9lExW89fM2LDxRKu4xdEbvjRK91N1
	 J6NLXUjRKjlNipVpLwBNZf8NvpsDaiJpdUg/2akMIlPhnBzoWKu06gdKLcImQ/yhqNOZq
	 cKOZrU0A9Kh7PFkDMqiTs9eZOzIltfmTAsOYfJAel8X7M6Mpdzoa48DH+NlAT7A4p2NYe
	 kqf4NWr1xTMr4oZaJvSYCYDmqasy4JwCjaqtZ6Ph+yAnxx8NoBQGLmDisOLcWSQjMG3Ho
	 xLtaUYMfZ3gFUQsGkWox/ClOCoD0OfDXpZd6Zv/hmXTN3NbbGNmMNx2EPuKe7Fo/Wdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500074;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=p6+24PVJefLyvNqg2BNxI43BH72UHzOufQqNu4Wt9FM=;
	b=tClGtC7JSn5V4d4r+E35Q6w78QJ+Tchlt6zGfWT7Ly4TGtx0Yme3KPMay/D5Xo/28cKO
	 GwiP0vi2PHJTefiGrYdvx8siSrhtg5GInrc2zyJd2xLMjZqPr5NtHlxc465/ueLwkcDpU
	 DXCzXAqP0VzVk4B/H/DxeO/0f0r9NM4MXP70BQGpDv2lBJzQGBr3FPhqWbSsg7z3LILA6
	 nW8GHJbFSq0vm+YqWWr9poqa43TCkvd71oW8mGp5F6T9wkSMXb4iHKHmv9xSbOVGSEfAE
	 xaSoC+WvU9E10CFyTP2jgB6OfqVUlHmVn5dawQQuggfSroFJqAmydp3xH5APkQnDICw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsqmQbk0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BAD7606A33E
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:34:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsqmQbk0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 602051F01564;
	Thu, 17 Dec 2026 09:34:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797500073;
	bh=p6+24PVJefLyvNqg2BNxI43BH72UHzOufQqNu4Wt9FM=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=SsqmQbk0IcpynsSq3Aa8NS+3PsT7DC4Bx8DiFhRnMZs63Wg8x/LGglyCQogXOiGdQ
	 j4Y2pgOwnIHY2QygbVrmWyVAK8uLrIqvHbiegH9nlsM3caVU+rik3JULIvA+eQ7n2k
	 0tqLwgdk1ZZ/N+YbS8D3pa7YzvaabQFIueve7cNtL4OtRh1lx66zud1WHgMeucYNKI
	 BZLAWOYnPPNubZq7UWP3QbQFYD3mvAo7dEhLLBAax+GypD82gidI4lXYYZ2/s0mZoJ
	 IQs76G1Wn7XtrQOAMBtn1RMbc5jejJhK1zeeVEcToAWtnwpwFHaYfEoc1yAMyLv9EG
	 GTmTKPXK2AYIg==
Message-ID: <0e8ab4ec-6472-40e7-92b7-57f9ce25001f@kernel.org>
Date: Thu, 17 Dec 2026 17:34:30 +0800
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
 linux-kernel@vger.kernel.org, niuzhiguo84@gmail.com, ke.wang@unisoc.com
Subject: Re: [PATCH] f2fs: fix LFS remount failure with ipu_policy=NOCACHE
To: Zhiguo Niu <zhiguo.niu@unisoc.com>, jaegeuk@kernel.org
References: <20261216054627.153037-1-zhiguo.niu@unisoc.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261216054627.153037-1-zhiguo.niu@unisoc.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 13:46, Zhiguo Niu wrote:
> commit ae87b9c2dc98 ("f2fs: allow F2FS_IPU_NOCACHE for pinned file")
> allowed ipu_policy = BIT(F2FS_IPU_NOCACHE) to be set via sysfs in LFS
> mode, as NOCACHE is only a modifier that disables the IPU bio cache:
> in-place updates of a pinned file are done regardless of ipu_policy,
> and the NOCACHE bit itself triggers no IPU.
> 
> However, the remount check still assumes any non-zero ipu_policy means
> IPU is enabled in LFS mode. As a result, every remount (e.g. ro <-> rw)
> fails with "LFS is not compatible with IPU" after setting the policy:
> 
>   mount -o mode=lfs /dev/sdX /mnt
>   echo 64 > /sys/fs/f2fs/sdX/ipu_policy
>   mount -o remount /mnt
> 
> Check the policy bits that can actually trigger IPU instead, so that
> a policy consisting of only F2FS_IPU_NOCACHE passes remount, matching
> the sysfs rule.
> 
> Fixes: ae87b9c2dc98 ("f2fs: allow F2FS_IPU_NOCACHE for pinned file")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhiguo Niu <zhiguo.niu@unisoc.com>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,
