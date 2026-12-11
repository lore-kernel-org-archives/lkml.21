Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973628;
	b=EoBr23qX4v4Hme+P3qSNBaQHg01F7Wa0rd5HUL4pvZceID98eI2ovFi+42HAXvU9Pqfd
	 GEOlQrDPqLpKFaca9KKcGVEcs67XTAbtnLmsBOMc+afixrFvzGwBkcagVAKPVy5bfOpve
	 J9HUq7HjgasCHTRKdMs2IrLQGp41wnPTAZ9CLorzjgoh5PZBQw+6x3f7sL9Ygs/dgnEiW
	 5q/Vu/lezJpE0U65t9OJWVwJO2CbBbNWOagqGOOXLbxRBybAXbpsLj+xVuOS7ckjdG7FP
	 b7BHbsuEOXikprwFiEaXYSnpNpnW5h0whiXd1EzkkG0jSONKGnhkcraJp5P0dsmED7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973628;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=rljWOecaAzbbdiO/xr7jdgHdy2aMUi7q4dfZJ9iTsKc=;
	b=a3LE9UikJTkqwEsoTFLYtJQ3/6bw3c1/gSrLLU9+iiC3fJ4/pdCD+iUwN55W0yhpOidS
	 SVqS3wbEbc0Not3YuVe/UJ9eaTeHoq9ogekplMgRViF8fEgjVrFL0bk9QYfvv/lnU344J
	 bgCW6zPrXSbdausge+PGXpTUs/SSPg8TrwSTxgdrmjcWVXbQAgQPF9cSS6hsXiTFqPBKh
	 5jCvTiXegD5cJpHrnT1paSRh8QmMQkIfEMOTFKpMy9jkh5VhgLK8e+j5rj13vMSDbHjBJ
	 V466YddX6EqLlAyfxY0JNJ/bATo5V8EGgjQ1w15ongNCOnluLa9+fRi/PEXVv53QVDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LoNfX7qX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D3DC606A336
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:20:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LoNfX7qX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEAFF1F00A07;
	Fri, 11 Dec 2026 07:20:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796973627;
	bh=rljWOecaAzbbdiO/xr7jdgHdy2aMUi7q4dfZJ9iTsKc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=LoNfX7qXY6XehsQ+4fSO5wx/MoHszf6fRZwuCdvZrKwgGKH2LJ9jK2kn1yWHdgmsS
	 eqlbIoMxob1JSgnYfGEzMNLFMngvOwU3Xy6dAHgfrznJnStLrO3hbqm8zQ85WTXHBu
	 ULRkS7FMQInOEaJbYzWvQON5CuljcPMtiJdiYBso6LVMY3oJyEOFA7aDWRRIxp2sZ7
	 7iik8tWz4bN4+tuF5IAV+Oykeg/roCYGg1UgjSVgD+3QTtPBjYOhQW8tkpPDf8C6aX
	 AAvxy/qg2TVEVB0+yqNb+Libknu/2JxlBnV5VSFDokpjoGXFnkVwB3IxBJlti/e0wp
	 Rf4mFCx8P3Sxg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B58380044D;
	Fri, 11 Dec 2026 07:20:27 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH v2] f2fs: fix to keep m_last_pblk across direct
 write mappings
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179697362639.4142832.6598241674762182272.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:26 +0000
References: <20261210104825epcms2p82dc362b3bde4743c2f09e7387870b400@epcms2p8>
In-Reply-To: <20261210104825epcms2p82dc362b3bde4743c2f09e7387870b400@epcms2p8>
To: Keoseong Park <keosung.park@samsung.com>
Cc: jaegeuk@kernel.org, chao@kernel.org, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Thu, 10 Dec 2026 19:48:25 +0900 you wrote:
> Since commit f0a7adfedcc8 ("f2fs: don't break allocation when crossing
> contiguous sections"), a direct write in LFS mode that allocates a
> block which is not contiguous with the current mapping ends the mapping
> and remembers the block in m_last_pblk, so that the next mapping starts
> with it instead of allocating again.
> 
> The value is carried over in iomap->private, but iomap clears the iomap
> between two mappings, so the next call never sees it. It allocates a
> second block and the first one is left unwritten in the log.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev,v2] f2fs: fix to keep m_last_pblk across direct write mappings
    https://git.kernel.org/jaegeuk/f2fs/c/93967fb7245c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


