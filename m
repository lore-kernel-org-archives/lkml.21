Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966744;
	b=HMM/btCixzi6hBJB/zaeGbxC+M8eU21SSvjfug2ClDo+wHNI5JIuFj4zxqJ/WP7W7mI1
	 dseOCESVnkCXuEqcKfvGwSj1OyLNvCAx8S3lx8HbHWTgNovCVmsmmCKAFl0FYYUFJSCCa
	 AIL0gizsR9eXpmQHqdL97isEu0kBFFE8cPv8xXLwzlcsU8SjGCiiqDyEk24mRwquk+1hB
	 grBqOqkMb0etcajJyRi3THvhns2G/VFyqfwyrV6E8w01OWdtFo6AEvMhQZ/WSjejW9TRp
	 6+Tsp/GCmB+GFPMTaqwGkfBYa9H1nTwbvWn+oeGWxsAMAQgGGCZSMXs/fc6Hd+wbuxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966744;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=KCBI3mwgUG23Hw/fW8J8+ykoIDXZANaeWFrgFue4s6s=;
	b=Q5SeWUI7t4SXXcQ1LNwjkMO4cLiobkIhhi5NjIOd3VAdnTBIU7UseVPjzTb1hwd16KjZ
	 82UsWCRFuL+Ybiwn7nl2JcDgiEgMG1cNplZOPkKD6SUu/p4ZFsM+nWF/Rr9V872nW7D/h
	 nxls8iJ8DtoTty8Ap9tT3mzHFIQhZ68zj3sQpV/isWmPJduyzMe5eBJAIwu1FD2NfQtAZ
	 BSuyhB7+isZrxMA+hfKFNWeUuXCoZuQ7v+7mcMbbl5BD2suRL65JERBfiSfe2+DbDW/dp
	 lXTCPbDhZz8nrKCEpV3+036xgfmGnspCAciGcOq4kFNdrQQ69/mymhJpaFk//6wKhtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oDDfnVua;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C32C606A685;
	Tue, 22 Dec 2026 19:12:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oDDfnVua
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 793941F00AF9;
	Tue, 22 Dec 2026 19:12:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797966744;
	bh=KCBI3mwgUG23Hw/fW8J8+ykoIDXZANaeWFrgFue4s6s=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=oDDfnVuaUhQSMMaJRzNFRyg0hssQu0JK8l7BJkw/xdOaPcGZnh7IEvEUWdU8LxI33
	 2SVOwu0Px2qgil+1M52m9AKRxqXXr86zuRvQvCLcq9sxRwHK3Dn6wNMsBXN7LLPP46
	 YoEHCBPzISpYiE/gNSFgEKfTHn41LyZfgrPLggYRGROcAuyMzUfjI/7cA5yyIarfg1
	 zcx7OTR5FXGf+q8YRWieHLcl/mlRDNqw4iaZ6rLnSxjEziTYgRZcCb8AhaU5xuI1ra
	 dV6AvUUYQnFz6LR8eGkuDGQ4YezyB5rr8zfWDVyJS4n6/j+dGxi3oaV+oDcDxdDoMa
	 S6Jol+cAQFHKQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FA0D3808236;
	Tue, 22 Dec 2026 19:12:24 +0000 (UTC)
Subject: Re: [GIT PULL 5/5] soc: defconfig updates for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <d03eccff-966d-48d4-b19b-4d3b4d0f66f0@app.fastmail.com>
References: <9221c135-d5b2-47ed-bbc0-a226edc5ac10@app.fastmail.com>
 <be5bdc31-251d-429b-b211-690d58f781a5@app.fastmail.com>
 <635c4f16-b6b6-45f5-a656-e7d41d8028d6@app.fastmail.com>
 <f77ac266-08c1-463a-be3e-654bcde93e5a@app.fastmail.com>
 <9d9b755a-1db6-4f65-a62d-0dc9b505b067@app.fastmail.com> <d03eccff-966d-48d4-b19b-4d3b4d0f66f0@app.fastmail.com>
X-PR-Tracked-List-Id: <soc.lists.linux.dev>
X-PR-Tracked-Message-Id: <d03eccff-966d-48d4-b19b-4d3b4d0f66f0@app.fastmail.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git tags/soc-defconfig-7.5
X-PR-Tracked-Commit-Id: e6553fd396a28330a017a6a961c596321b7d46b4
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: e51ed5144bffe60cda785c4f4cf1538450211eda
Message-Id: <179796674318.1112317.11265125211292761114.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 19:12:23 +0000
To: Arnd Bergmann <arnd@arndb.de>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, soc@lists.linux.dev
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Tue, 22 Dec 2026 18:05:02 +0100:

> https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git tags/soc-defconfig-7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/e51ed5144bffe60cda785c4f4cf1538450211eda

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
