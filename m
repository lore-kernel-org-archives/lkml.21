Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528008;
	b=HX2u9Dt9/Ov5cAXzWJAdZVGIO0cBPGl2q8u2SAUjen0aQPLGH+R5ymkUnPG30Vt/qsy9
	 5ehsG3DCNcGpIx+oCvGn/wovwHoIRAQsZ9ppexm7Dswcutnrf7LnpKcNaF0+8aJP9iysg
	 qd/SyHd7NiirbXWJP7irTNiNQ6L/4Yxk+SOsVK5/lR5VqZ90aWtoDO83937w/W1YPHuy8
	 QLTiT0RcJ23PALbTMytDx/yinw+gBrn4WEye75cYs3ezwxJ8Ppyw8J2T7hS3sdFQEm4rO
	 bVEBnbD5CRBP0WIzgZdJUYI8TLHEqzEYsKK7pMucU+pTkftayvsfF6T/bXL5lUxCTcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528008;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=GC+AeEjSWjqqakLJGa3CsQz+U3MwvMWl87bIGv1CVgw=;
	b=jirZLe1DtPlWHf5l5bQ4LTgekoEdKRNst9tDPAU9ZgVJ596oozDOhTHuMhD/qmSJEmoX
	 oDNBcQmAwCWhbPbrVRAWfslKXou6GzUK43x2lZTDKTjFq9vtgcnEE+g2SwGsw/zCyTHaH
	 GBugIW1vJ5bHtz3OxngicW1uI79KeDF/2qaGj5dM/q/x1gmlr8rm4yb+4gdG2uSnsM6mT
	 +PfKzRO06Drd2Vrqq7bNfEpCwChV3aPpVMqwlNZx5yYcf61QbEVmagTfdU4UpEDIFhORD
	 EqBcfYa6IfAUV/wjBJdW07cvTazzT9U+p7VFvfkiRZTKgUyEUHcmGXBt52druC9QzzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IzyMJqV5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5741606A33C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IzyMJqV5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E1EA1F000D9;
	Thu, 17 Dec 2026 17:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797528008;
	bh=GC+AeEjSWjqqakLJGa3CsQz+U3MwvMWl87bIGv1CVgw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=IzyMJqV5Mxawuyaj3S/TB46wZtfJOl9jxhMFZjaR/OB01efG75aB7CHWBOir515fj
	 17tOLa+hyWRfkt+3x8fShG3VgwqGQxQMXyOpGq7hXRG9iSEgmtaYpcI8TF818gPq8R
	 aN01UkvQfZh8cNjj4NInPjaGZ9kn77KjlNVBQtjixiU7C4WJdsib9one6Myv14Tl2j
	 mBGWDFkyXwC892chGvhcTzQvMO7DEilREmvJPHUkRl/ymEHm/s/+2qZ1GVM1ZCkgki
	 fzVa90a3hucM/GgwImo1QoH85qOJVvGYMK0cqvS7y3pXkTGfDl3Fm5fCNExBWoBceY
	 ROZLN3kR6gDrw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32B73380823D;
	Thu, 17 Dec 2026 17:20:08 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH] f2fs: fix LFS remount failure with
 ipu_policy=NOCACHE
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179752800674.574744.14245744897087188686.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 17:20:06 +0000
References: <20261216054627.153037-1-zhiguo.niu@unisoc.com>
In-Reply-To: <20261216054627.153037-1-zhiguo.niu@unisoc.com>
To: Zhiguo Niu <zhiguo.niu@unisoc.com>
Cc: jaegeuk@kernel.org, chao@kernel.org, ke.wang@unisoc.com,
 linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Wed, 16 Dec 2026 13:46:27 +0800 you wrote:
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
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: fix LFS remount failure with ipu_policy=NOCACHE
    https://git.kernel.org/jaegeuk/f2fs/c/772e8b2754c2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


