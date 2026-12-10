Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889115;
	b=sQtSOorXJOxqDd4vro/CXNuTyuwF6pP6/lj3PIREmFAsLZri8XNfQYX6q0XB/PXBzG6f
	 04Em/UHFm7CwJafpKF9RyAvBbfCEGBI5NDohO5XZUxvFuHpvr6UZfB0UUeE7CGFSfLGFF
	 bEtXzEuKpTCPm4P8XKmK6QcJnBbfrpJsHAwixVsyVO9x+nmcQcS1/97v5tQCe68JiEeqc
	 ZOP7T1tzgMNPU5LT34jNZukI0f/Nh1YBXvTThQete/ftf5vTf6CaHqE0F4Np9xaqsAd1a
	 BKbCwNtpfsejgRcWCeCraYpuJNRIQJadxTioLrZrW1q/dapfg0tfb91lpFjGEIi4c3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889115;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=gSm6vxH8yqktGnqY891/ZRSgFn+QYkb4yyRVssWbaEg=;
	b=5E1ZeAJxVE80sZPssbVS6AfPf1YD3HrEmPoG7uXhOyGm60YNZnE6YIF18ezp0cL74jai
	 Z3nXp96lr4qghXY6l1uP1AZvfbMjtMmsUzN0yWKTfkBuQ2EHS1Zve9Ccoo2IImeRN+pAe
	 xDdgNXNa4lfg1C9NiYakE8B4ZCXJDfPfb1gYBNi1HSIhl7C34sktiwtdJTV1WNNJQEqUT
	 EPJmfHJnKlMEl+BvHDp5GjjoivOPEszfDrHCPFXJT3WrLWABRdun8IoccIpxOqRUDldNw
	 NZPWxjDNvfxO042577AYtnlH+2Z/XsLirFvCaAx/rrgRUAOfC+qlEZdI6XHhuhgdCJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y+twOjje;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12AE2606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:51:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y+twOjje
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B137F1F0092B;
	Thu, 10 Dec 2026 07:51:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796889114;
	bh=gSm6vxH8yqktGnqY891/ZRSgFn+QYkb4yyRVssWbaEg=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=Y+twOjje5N5tZFBdPjugcDXx5noWGhurAj8hC9HmpqAWBXs6RbAXiJK7OIoIKZnDR
	 aVU9rkl6JrlI2PL/2OnMyACr0zfVB76XJ9pCSQyFUF3HYmMdXQmfc7l5AWA6bIQveG
	 20Y1ik+trtbzfp6AZ5xWHYqaejgfDvlzudPnakxNGOTK7ROcUQniLalsxvEKxzWkqD
	 bGShYfS/qDz0tZYFZo+APzNIXgMHuSiwSe9zrnJpf78mRYJpZ7yqh7p3muv7DDBvJ0
	 g47uKtxvIQEzLMuwjQ3noeUiv39Rj1Ei5opSJ7M1FlXYZKdC1sYmar74fYtHYgXPKL
	 g1FKZHRP9R6PA==
Message-ID: <329fb8ad-27c4-46b8-9f77-f8357bd66e8b@kernel.org>
Date: Thu, 10 Dec 2026 15:51:52 +0800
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
Cc: chao@kernel.org, Daeho Jeong <daehojeong@google.com>,
 Daeho Jeong <daeho43@gmail.com>, linux-f2fs-devel@lists.sourceforge.net,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] f2fs: migrate all curseg types when reserving device
 alias
To: Kyuwon Cho <kyuwon.cho@skku.edu>, Jaegeuk Kim <jaegeuk@kernel.org>
References: <179641229992.1685598.5751326774683414900@skku.edu>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <179641229992.1685598.5751326774683414900@skku.edu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/5/26 03:49, Kyuwon Cho wrote:
> F2FS_IOC_RESERVE_DEV_ALIAS moves persistent current segments out of the
> target range before garbage-collecting and reserving it, but leaves the
> ATGC current segment in place.
> 
> f2fs_gc_range() skips a section containing a current segment.  Valid
> blocks in the ATGC current segment can therefore remain in the alias
> range.  f2fs_reserve_device_alias() then adds the whole range to the SIT,
> and update_sit_entry() sees more valid blocks than the segment can hold.
> This triggers f2fs_bug_on() from the reserve ioctl itself.
> 
> Move every current segment type out of the target range so range GC can
> evacuate it before reservation.
> 
> Fixes: eae3faf210bd ("f2fs: support dynamic reserve/release for device aliasing")
> Cc: stable@vger.kernel.org
> Reviewed-by: Daeho Jeong <daehojeong@google.com>
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,
