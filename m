Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550211;
	b=LACckljnW54QJyRqxAFC4PcX0nt0tzHPEWqZpGWjkSU0mha2x1G4GOKmg0bl7Q8Bf58h
	 lcRQ+jtU1W55+77I7QFDXxOure8na67tSQpPMndRpfeAMLewdzCqeThQjfZACONe+k/mC
	 InEtNBX2nTsNalM+ikRcvKVIdTI04E4Z0w1j+CasOeVIQKm62GFfCgVUW2jA7tqgC0Ntm
	 nTX2njFRA2S7drMjqrAfLeSMKYkvpfdTCXWgRGorZPuLF7cFgMFoRRJQOLKfZjc4XdUxD
	 k2gdbheJD64Hdjfz10czDgfSBkDXEsU3RsXzKDkHsil22VOsHyT8C9t+Ud+Z4UnhUJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550211;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=1HFvk9n/MxJFb56xujpmTPw1gJClsdL592DhS9zROSw=;
	b=aTnOGFlCFgVvixrHJzDVLbXmQ0t2AKNHHOuOkiNEJ8Uwd2pr+xxIroW0NSpIRyfBd7VZ
	 a7wfgmwO+6zYH9PXb7MoxbGr2G0LgSzJvnbttyWTZwqGoVswf0hSBaBuqfnbwgAofDr7f
	 fvEziUMCGPJ1bLv+GcIAuc5eNwh/RGNXd47SWK17Np+ISIscYiADkmtrsEMQAzqp0ooq1
	 X2Q9ccl3tUfklq+8q/IjBcP/qSvx2zU3HLwdpXEks5/nlwmp2v9PXk03oGCWGZ0baPcUN
	 ZSBGSjYxndz/RV2mpJLhZ0hS+3Us76YybaPusAJc9ppf6SKQbTksQAzELm9lt3ERxMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BMSO2Jr1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBF83606A336
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BMSO2Jr1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8C171F000D9;
	Thu, 17 Dec 2026 23:30:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797550211;
	bh=1HFvk9n/MxJFb56xujpmTPw1gJClsdL592DhS9zROSw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=BMSO2Jr1pmM8QihHkzL7wdOFhBAECIxrq1wFKwNUnxvUOt5gXpCSZR/ABN5VTpvUE
	 nCCZvBlDzIvhVqZE+1q4cAWVcrUhibGTxt3IUnv4liFGNPLp9Vjr0d0qiBApTPExt4
	 xBr6pToFSrLpo9aP55W4cM4xle6p+QIxVafgkSOX+UXQelBjEJVbtdfzJO9UuZ/NpE
	 says4TQ8l2dEB0SDlvpX22JvjNCmEvo5lzK6hyD6LJYLIlC4GcnSNZPYtYub7wk1UR
	 Ox4Hp8W/EkaXhv/omccZ80VzjJSkm0Av0vJVlxE0lYaSctLF8Qs1p6q9k8qVzIBjbx
	 HFdcDKCZwLnlw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACAC1380823D;
	Thu, 17 Dec 2026 23:30:11 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH] f2fs: drop data area in folio.private layout
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179755021023.775786.10702376860377742945.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 23:30:10 +0000
References: <20261217112410.3621073-2-chao@kernel.org>
In-Reply-To: <20261217112410.3621073-2-chao@kernel.org>
To: Chao Yu <chao@kernel.org>
Cc: jaegeuk@kernel.org, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Thu, 17 Dec 2026 11:24:11 +0000 you wrote:
> From: Chao Yu <chao@kernel.org>
> 
> After we use metadata cache to cache compressed block data, we
> no long reuse folio.private to store compressed inode number,
> instead we use struct f2fs_cached_block.ino to store it, let's
> drop comments on folio.private layout.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: drop data area in folio.private layout
    https://git.kernel.org/jaegeuk/f2fs/c/7b9e3243d8c3

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


