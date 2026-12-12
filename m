Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797111008;
	b=UnZr97X+iGnYPAeOkhI8u1Ol6/azQjqKL5OghXj5yYgACkprLrBTbATas+Nws573Ja+D
	 VbP8m//pgDBHkakGyWtOl3/MIpTKxa4s2tDQP82AXWquGUQN2J82+wMHCrCMC3PUPgjWJ
	 KyMWIKfCMXq8ZLJxLdvFldQQAaToo4/s5JHy7zCOMDrVZfwuWrvRe7QTWZXLK4GgY2nv2
	 B653jUKlvf8l78b0yCPfWKA/JW5vgIat4QgPgK9OOS3ryylMrjgtwvI0N28ov+LL8ENlW
	 bfoL4kzqqinCBph/6kx3myLqb9bakhZqvxRz1HrQmyicZ7btrXcPvwiBUPruO9J3pJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797111008;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=U5Z+N1jJKe3sldAEQ6ISrrRK4Lt/COeeongMPjzxQZ4=;
	b=LaIR1w9xYC0aHmrXudJ9MZRnKUifw6limq157KjSn38c56F37fGx6t443VV4Wn/tdp9Z
	 mbsJpfGMy6aKpZ/3VFpgQyE5jJBwA+hAH+2YCGfCU9/dT453yKRWu3qxbFtZbYAUKVXJj
	 oKT9OgG/VE1Z/UtfwfmGmhjH3N6WE7JDWGk76xM2/P09NeTV6dmtrPIQOt6yzCg+p5aBB
	 /trl75ozTf2Te81yrSU2UqD/S/fwaYjQrIKCI5QRQJJBNFtQSFRKaRb/0MKlgX7O2zAYT
	 ca4m1m3UZxGX+tDq2aVlF0oHLQ3b0kVsYEvCV1C+fsWO2rIGnQ8xMYCxMW7SzfTO2BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mbu+kuQx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DBDE606A330
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mbu+kuQx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E08561F01565;
	Sat, 12 Dec 2026 21:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797111007;
	bh=U5Z+N1jJKe3sldAEQ6ISrrRK4Lt/COeeongMPjzxQZ4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Mbu+kuQxq1p7bB9Bi8dWVWcd0OKARMj6lJ7yXRw6XiBIcUED3ViSUzI4253ZboqFG
	 jyiC77btLXyTcNvxCY0Fkw9vhZpJ4Z+koXg4dPUIg8jTzcVJsg/hcOx8Veg6N39T9h
	 lfhMuuBpRFuy47H+STwHf4NP2RIm3z+ov97rWz8Dg6SjBakJ1iml89NTNvQ4/eZcKS
	 4cJNyJwFIokYSyxSmyPb5fQIdGHYIjjec8IP/iomdC+AdiSR2fFUdFh6qiLWCWsZrq
	 juYduwaMe6FIdWelKxw3hS/+2D3Rhq81xx7u1QgH9DjJMEGI0UxfxpDEuDu33QsrdG
	 Py4KhflcYb1mQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3ADF3808236;
	Sat, 12 Dec 2026 21:30:07 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH 0/5] f2fs: fix error handling in direct-write
 fallback and compression paths
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179711100639.1495101.1472696312626569292.git-patchwork-notify@kernel.org>
Date: Sat, 12 Dec 2026 21:30:06 +0000
References: <20261207141258.4085122-1-jprusakowski@google.com>
In-Reply-To: <20261207141258.4085122-1-jprusakowski@google.com>
To: Jan Prusakowski <jprusakowski@google.com>
Cc: jaegeuk@kernel.org, chao@kernel.org, daehojeong@google.com,
 ebiggers@google.com, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net

Hello:

This series was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Mon,  7 Dec 2026 14:12:53 +0000 you wrote:
> This series collects five standalone bug fixes found while working on
> xfstests generic/250 and generic/252 (stale data exposure on failed
> writes under dm-error). They are split out from the v1 submission [1]
> so they can be reviewed and merged independently of the deferred
> block-address update work.
> 
> [1] https://lore.kernel.org/lkml/20261112143355.2923939-1-jprusakowski@google.com/
> 
> [...]

Here is the summary with links:
  - [f2fs-dev,1/5] f2fs: compress: avoid sleeping in atomic context in f2fs_decompress_cluster()
    https://git.kernel.org/jaegeuk/f2fs/c/9b55d6a0e60d
  - [f2fs-dev,2/5] f2fs: compress: abort on read error in prepare_compress_overwrite()
    (no matching commit)
  - [f2fs-dev,3/5] f2fs: keep old block address when out-of-place write fails to allocate
    (no matching commit)
  - [f2fs-dev,4/5] f2fs: propagate errors from buffered fallback of O_DIRECT writes
    (no matching commit)
  - [f2fs-dev,5/5] f2fs: compress: don't update i_compr_blocks if the write wasn't submitted
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


