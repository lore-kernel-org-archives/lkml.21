Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274205;
	b=xI2clYPwEnKipIjTlnbyWHja7+tUyfOQ5zI5vII3WdvBci317H90G5VGb/0VPR6+JYHr
	 w/U8LGNCrO5SZynOPr6I1I14iWbFFWEIz/9ZzCMNfQcXrkl8QK6knyXYsjrBji79Ceoyy
	 P4UA6BtDv+RMCHkj6EyHb0hKBBy0TkJWEX/PKPIkGgUKc6c5tGutK/pCVzxehJsVX6zKP
	 g+H2/YV5BQ7A3MroIfgaph6QPsoug6XCQomY43t7KHIilItHhtjBX9LNfuT45w57+BsBs
	 g9N0o7o7lXAIS6D+MiXCu6BQ4sX6XeZVnIaoQHtO+nj56Zdj5smWoRNQi++eZVMUPzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274205;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Jcx5X2Fe2wiKYiMYLCDkg+Q0raPqO/pFs+Q4foSdc6o=;
	b=lAOlXzOWwWVkOr1NpoULNrzWLbWAP2OVHlbqqroagnq19wRqijFnefxe7WPYfX+tZ0Fb
	 QEyRUdlHl+ll8KQePW9O7IEUbNd/5P6SSpyjNdbyv/TJ40XRVSUPqE/s9PlOpI1mdwiMM
	 J8gyHJ1nvm+Uf+ZMc4ZNpGq6zNvCaO6fjsKAexrVqP7OAisU14kW5IsXvmvwdmeDBk8ul
	 4zAJwnO5Qt6AEDLVg/HeQw6W4kFNykDxPnnpNZ8goIlMLVQ9fAuN63N5InUlMLnIF28Fd
	 uKDUl2mwWR7wBJMbtI9E0tXjxFZ/8wUlsesnnc67X7+Q1W3vyF6LRFMnhq6fd+sp3Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Qj/7m4jN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4382606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:50:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qj/7m4jN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F9981F01564;
	Mon, 14 Dec 2026 18:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274205;
	bh=Jcx5X2Fe2wiKYiMYLCDkg+Q0raPqO/pFs+Q4foSdc6o=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Qj/7m4jNEGrrIvh74qLWMkifFAa8Z4KtebHa8xTWMofFBTB6cd+lMzT3eAMfXgz57
	 xJ1piX59AR36lyh9kQ7U+mPoU3uydhQyn1addvlU7evwDAhNN5DC2+ZvP8F29urhMH
	 FdinOJCHKRtOTG2XVUDYSkYutX2oDsekQIxZyOVHpvyUtiFA5BVNMBjoXzYSiiK4aD
	 WIXlDJ8Zw1jhlUCblXgJReBVJgYKDiM4VHv+/ZPTt4XFBosLfxxGjCgamWcUDsT4xF
	 QRWw9a9UtjcizmWN9w+bIOHTqIzpCSf0ouEABaxmG45wmthv+GS7amB6FrBjZPpOzk
	 JhpjHTUQtJjSA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BA138068C6;
	Mon, 14 Dec 2026 18:50:05 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [f2fs-dev] [PATCH v2 1/3] f2fs: remove unused codes left by cache
 conversion
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179727420440.3593320.6811293028525953830.git-patchwork-notify@kernel.org>
Date: Mon, 14 Dec 2026 18:50:04 +0000
References: <20261211025157.2630393-1-zhiguo.niu@unisoc.com>
In-Reply-To: <20261211025157.2630393-1-zhiguo.niu@unisoc.com>
To: Zhiguo Niu <zhiguo.niu@unisoc.com>
Cc: jaegeuk@kernel.org, chao@kernel.org, ke.wang@unisoc.com,
 linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net

Hello:

This series was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Fri, 11 Dec 2026 10:51:55 +0800 you wrote:
> The cache conversion left three pieces of unused codes:
> 
> - The extern declaration of f2fs_compress_aops was added for the
>   compress cache, but its only user was removed when the compressed
>   inode switched to the cache implementation. No definition exists
>   in the tree and nothing references the declaration.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev,v2,1/3] f2fs: remove unused codes left by cache conversion
    (no matching commit)
  - [f2fs-dev,v2,2/3] f2fs: fix atomic block accounting on write retry
    (no matching commit)
  - [f2fs-dev,v2,3/3] f2fs: simplify f2fs_invalidate_folio()
    https://git.kernel.org/jaegeuk/f2fs/c/b344835713af

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


