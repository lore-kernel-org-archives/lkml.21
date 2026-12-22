Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966896;
	b=GC+JFrRtdR8wgM3QNDLckEkvBFTJv41FqDwet1qTsYYlIgM9jUCgXQWTZteKb8O8hhM7
	 SY8c8gvCHZ0V46B1LC099Scf5Urn+q7AzeOlhSBQRXzjUvOZMh9auVBG/WSgf8CUMxxqE
	 CNzCdX/j6N1PI4zjDu3oDKRq5XmJ4NBCPifpQ18sXwzMdaVGoKoPUpAn1yWvTa/EF0fn1
	 Q/+ecWnfBYCOHvNnAFErlvYkUhuODhAFopBuExLwgEUKEibpVtZRTp09qvKdUEPKHTs/D
	 fdfhEYRLPKI4WgALHI0x//MzzPw9+nBLOLzMa8gQ1+oa0IedroAckfLs22fqf994Swg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966896;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=IDg0HALnRnIbyY40k1gPgb97arbkFx5gV3g90cpuUwE=;
	b=bp6DW2pb75zBvirvPZcLUwTUGju3s3D23z3/qyfDWYAlx4c3hgG5O4nOSvtTtFF0eJ24
	 gws6PAY0S5a2oUuIgK3sRT0rIqtZrFWYM49h0n5UrxocmYq/CznWeMFJ56+TweiEzEBlm
	 Y3ljxBT8r1KfGBMLiPFHDUvBCPLA+zN04fZBopgsom4bYq/dTa0gEcRNJhpKIwDXU7hLg
	 U6bGzKsOWDaWknpdC7limfotI21KAHGPiXvh/QdnAMYOtASrUZqntha3QT4S3ivRVpkLg
	 nrCDAod4qkabFwEe7IEZE3C9JHT6Y4yVJ/BC8pAYZDXzA34ZySwxTteaHNSqCOVzmvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U7lyQp4s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24532606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:14:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U7lyQp4s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0067F1F000D9;
	Tue, 22 Dec 2026 19:14:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797966896;
	bh=IDg0HALnRnIbyY40k1gPgb97arbkFx5gV3g90cpuUwE=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=U7lyQp4sulYbk+uXfSDJIBInQx8TPTb5qhyAxeyZKsXBOiUpxnVOzZI16AaHL9bzK
	 kUv+ih1wAzPmKDKPWnUSRDASkJ6MgAk8VAa4IocQf6Elppus2Xa3+uPWN0vTYRY+6z
	 ReKvsboy+hmNPET8oJwg2IWmua24rX+ym/8Go+l3JKJMtqdb/TejLXcVXhobCuvHUz
	 4Xst2BWygjeqTAW7X7Xa4WFfxUzfoWIY0uwudep9ZbJy4nJy+GzRiKtzLpBH6tZRrX
	 EiJi3bjJ4Qwknz133raWUmYFmrOpr58VkSpJemJKSwsBLCugcGK/vWkZ6RSnWIsM33
	 Ha76ALYM7PnJw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9D963808236;
	Tue, 22 Dec 2026 19:14:55 +0000 (UTC)
Subject: Re: [GIT PULL] x86/tdx for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261222163716.3466311-1-dave.hansen@linux.intel.com>
References: <20261222163716.3466311-1-dave.hansen@linux.intel.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261222163716.3466311-1-dave.hansen@linux.intel.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git tags/x86_tdx_for_7.5-rc1
X-PR-Tracked-Commit-Id: 6cde7747bc26c0a2c0597dc81fd64184737e7cd7
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 099d83e03f4ae9c821649800aeb5114272313c74
Message-Id: <179796689452.1112317.5017714832951603375.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 19:14:54 +0000
To: Dave Hansen <dave.hansen@linux.intel.com>
Cc: torvalds@linux-foundation.org, x86@kernel.org, linux-kernel@vger.kernel.org, Dave Hansen <dave.hansen@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Tue, 22 Dec 2026 08:37:16 -0800:

> https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git tags/x86_tdx_for_7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/099d83e03f4ae9c821649800aeb5114272313c74

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
