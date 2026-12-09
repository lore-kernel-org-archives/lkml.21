Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808729;
	b=23u3N1q6lvcAkhE15Un7hS71bJgztjdHyuZ8eT4fESxGm9/3l9kwwDG8IykHcMpz9sFq
	 UHBvr9arvnMYdBPKZqn9sOFu+D9s9DH3CmF09vLtmkRaXvaxyTVlz4CSTCcZ1JJqccvvX
	 gHZx+37aZhBpf2s84ZH3Tl4Tk7obPXh/jX7YnZcsOM5VW7mY3H3aUzowg5AXJUj0ENeWD
	 N7Phdv5Qwm/WSBW7DUBLLJ5Z+r43sfCqcqpq1MnYKDdpzHXpF4UM75Fe6x6CPQyoS3WbD
	 VZGY/jCz7GWuMNa6veCkdgcbP3JXFct9ydeJzY5Lpuli/0gmU3sDPs9RAZELUtO3Jsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808729;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/fHnaxPbe2fd8uoG80YGoeBG2XZTue71r1dQ+X8juZ4=;
	b=f3BrcAH3IYvnf7qEyD8p5rbEJWvhoEZpSlLUKxgSrbUR3KUdMJ8NL+MIj+3I/WtCjLdf
	 4Mp8dIhESH6xBkUVcGV0n0yntW9EArEp1nYqzaZclqgk6/Ciqr9fFAnFLEt/8Ulc2TxPG
	 O7jdGoQYz3DtqPu8YATc58QBCeEQnodufFUSuA6AHOhg3ClmSweQeip+15r/ZGGKbrAKU
	 668Gei6bK2GtY1tI7siLU/lrx/yOpahkquKfKtNw9zV4QvP5I8oe1aT1FRaMAYcaLnU7D
	 suz9po0u/i4rl5xMh+rIL3ORFOswyfaW9h7FKcg4l5UdU+Fivaxhhm8x72d14QErWCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IzN4k5VQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BB2F606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:32:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IzN4k5VQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CED61F0092B;
	Wed,  9 Dec 2026 09:32:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808728;
	bh=/fHnaxPbe2fd8uoG80YGoeBG2XZTue71r1dQ+X8juZ4=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=IzN4k5VQWWqXetkRqv2y3kWDX5eCrNEl/L82BdwsWNCxDbPePZuSoiYCAsqyCO1CQ
	 VQirrn0RucflGn1rRdHrilXEfZ34po8tci4R9+t2biylwNZIuK87gSUHHfq/fSr3rF
	 VCyrCJHUEPthUcrLw9qKXXlAiPl9pONzl5Uy3i3kMZyxYuzerTiocBZgxYJf6RoDEz
	 dzOSj8KohYmn4hDZeTz+/B6nbbyXaqYI6zvpglQdSSE2XFAknQ2XTQqbU/9NzZguOo
	 2DCJPG+ipGoo9blPHc6nZTWYEQacwLScBB9BojNQnUSRFhse3Cb4qRRuas0yE9y1Sk
	 YjWyJU0WuWk/g==
Message-ID: <cb2313bd-f09b-473f-a026-884b7696b45d@kernel.org>
Date: Wed, 9 Dec 2026 17:32:05 +0800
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
Cc: chao@kernel.org, Chao Yu <yuchao0@huawei.com>,
 linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] f2fs: reject a user area smaller than one segment
To: Kyuwon Cho <kyuwon.cho@skku.edu>, Jaegeuk Kim <jaegeuk@kernel.org>
References: <179621422451.2666571.12437649974941883500@skku.edu>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <179621422451.2666571.12437649974941883500@skku.edu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/4/26 00:49, Kyuwon Cho wrote:
> Checkpoint validation accepts any nonzero user_block_count. The debugfs
> status code converts this count to whole segments and uses the result as a
> divisor, so a crafted checkpoint with fewer than one segment causes a
> divide by zero.
> 
> Require the user area to contain at least one complete segment before the
> checkpoint is accepted.
> 

Cc: stable@vger.kernel.org

> Fixes: 9dc956b2c852 ("f2fs: fix to do sanity check with user_block_count")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,
