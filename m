Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973643;
	b=0FVTRAOhAVlakFT7M02hnFhZtvsx4Y/EMz5g/F1fXIKCNeJjhJDecvvSoj9ARFSzl8MG
	 pwIB0i7fEznB1v8sNDt8oWo9O1w2W9ddnHZs9tM+XZHsiPITSK724JxWBq6tP6Hu+PAvl
	 8hH83KIepm148Ro475M4fb7ZmJ05gbvh7crsfux4qp3jLA3k+5IPdK0VOLn7MHRmcRqCe
	 tj+1yY5dV7eqxY5FApLEX8Df3GwWYfSlUjkd2v3bdR/2/yjJ+YPV9SQdDuQFK4zk7/zUU
	 ZTbXrackYADqpV/pzz1fep7q0CElvGmSZy8BevFuyquRIRyIJTwzskD6Szeh8RP7ZpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973643;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=y0Bf0k8zhcSe0g7wA30mXg90pwj/2iauICo6KItGz/0=;
	b=Mh8HWNVsoo8iylwGphUk/EslBEhf7fQWBfpVyI5TMPI8f1cQkDUuGcmmGDqcv+rSpYIK
	 hVfHcXnUiqKQlPwTVld+EM8APIh+3kSc+a+41xutJYXukSjR6q7vOJjzobvI91YytsGHM
	 i+DvTMjth4P2te5N85pE56swpWZdctLrOMcwVUCpepMbZqC0iizkU/UJB3GweFu2oHpnI
	 6Ids5MHF+0uZ3ysnJBwbPalcAk2OJm59wHHCZGCAd7YibpPNsqPgQf/bB801Ufs4T5kaX
	 VagD2srtL7U4nDztdhnZI5Kihg+FsvnhavJ/T/sJD5s09bn1d6MOrajt5l2pttolAGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VwJucRuC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33B2C606A339
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VwJucRuC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF5B91F00A11;
	Fri, 11 Dec 2026 07:20:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796973642;
	bh=y0Bf0k8zhcSe0g7wA30mXg90pwj/2iauICo6KItGz/0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=VwJucRuCpqLk/t6FNIt8FvZscrflyzrvrHmfZEX8JJaFJt2TdYyb0uqYMynAS1Pbr
	 u62I/6qYWmXtYQxasW8D0bZBAQ/tUgJ0QtTdlzNfEklDhp4xin42UGbiAPZhI5jfI3
	 M9oz+VPELOeWrqEiUhFeKHlYQyXdpTVdBBPb6Vv/bENzdMMiaMVbP+PuzVqUfyXVVt
	 qBxP51lDes+ztaVRf/hCjQhN/LitRQwDAvzYCnkmMQinRG1QNFJ0EeYNDSnnjwphIe
	 Kv2svZwxrISMFC6YnpSmECP6lJM7XdIGRsqQw7m0meFY2Veacwi7gIONFG9fzoo1Lk
	 ffiWm8zPqWxOw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BA7380044D;
	Fri, 11 Dec 2026 07:20:42 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH] f2fs: drop obsolete f2fs_compress_aops
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179697364139.4142832.548881553821881628.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:41 +0000
References: <20261210025711.2901842-1-chao@kernel.org>
In-Reply-To: <20261210025711.2901842-1-chao@kernel.org>
To: Chao Yu <chao@kernel.org>
Cc: jaegeuk@kernel.org, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Thu, 10 Dec 2026 10:57:11 +0800 you wrote:
> From: Chao Yu <chao@kernel.org>
> 
> Commit 6a78d0488116 ("f2fs: cache: use compress cache") has dropped
> f2fs_compress_aops definition, let's remove obsolete declaration.
> 
> Signed-off-by: Chao Yu <chao@kernel.org>
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: drop obsolete f2fs_compress_aops
    https://git.kernel.org/jaegeuk/f2fs/c/659a89dc5a1a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


