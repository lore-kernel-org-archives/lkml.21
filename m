Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011064;
	b=PnvswHMghF0XdLPG7SWqpUb2PXFBZZVDkwd1mfVneFHuzabkD5mQ2rWUOYwDylAAB33T
	 z8xUii91BpEk23X0AxQ7PWgsZDTzoeHHDDXrrfoloIDy1cOrF873C2MTre80hk+pqj9K7
	 PP3G4AMmDjjuZbHIz6M4A8D8o5FXC0Zclv5JqjaCGzcFnasIMwy+87Sb5jo/PobqgEkBB
	 CNkIY1HLjKKSBSZ85Sk5pIpwphdDvffS5zfq21TL+dU0WJqne3BYoFMRc8yXCaXSxDcEW
	 6t4piDUANATmINY5TS+jFEUXxoreqfz0jP78xvOmnC9sAFMLQj7EYaEJzjQ7v2B96yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011064;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=VF9ESHYefRKsNlRZQwBo56lgZzAM+W/SimmbK8lUabg=;
	b=SPzg4C/+wCGhEXVoVvCqMyoqa/pElxTXJQMVBvzEDjDDkbCT1RqLqk3uhYfKJkLJKCkh
	 zzRPDLDGDk03eWbFxTiwtqBD1HvZJKK9fRHhiI264ZONBhQtf9Orwwbx/ilhgORR90DVb
	 Xwltb5iLyj66kCzeDuvIWaZvQxqmy8Y61VcxxTprN/o9kLQlELYC3gWe5VqBtL0QAhNhA
	 xqrwvjZObW5h/2tvrWveW1ETTrlQK0fyVYvdudfkVPpZRLhGp8k22dz302kSwjrC8FxQG
	 E1MMU87qrTUCK2j+OEXfbXXhPwt3AiOz8XsU64aTDKQBX9rmkoLEsX75VtFvs9KtNcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ExYyrtDZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63DA1606A31A;
	Fri, 11 Dec 2026 17:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ExYyrtDZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F3071F01564;
	Fri, 11 Dec 2026 17:44:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011064;
	bh=VF9ESHYefRKsNlRZQwBo56lgZzAM+W/SimmbK8lUabg=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=ExYyrtDZonIG+D9cyrJeYoN3CV9WYHm6DjzNaVVRxXDg8GCL15TPTwXxf7vBpVINo
	 slOZKNIFnuSOaOcEngclBU96n6hGk2n1LVDa9oaA7KL7dYzZ+3MnhRY1tWgFyHgIks
	 kyJqMF37gDlebIkroALi8ms4hKL1nJSb/uycVPNbNjKLCGEZdedA+WoSEusIdQ4Q0z
	 WecoojdxEK9zVCW7qmCSFnH1iXeu+WrwE2pesRciFLtIYX9ePkoGgQ/kBnncv8R0Xk
	 aOcmi8x8l2bHarhNLWCgATTLvofs96D9BoXdzwYU24fBY9iNgIW5go8yHdr70VvqCt
	 eiQFDzfwBNNGw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CB3A391B071;
	Fri, 11 Dec 2026 17:44:24 +0000 (UTC)
Subject: Re: [GIT PULL] soc: fixes for 7.4, part 2
From: pr-tracker-bot@kernel.org
In-Reply-To: <3cc368eb-e97f-427f-a6f6-b2903422c664@app.fastmail.com>
References: <3cc368eb-e97f-427f-a6f6-b2903422c664@app.fastmail.com>
X-PR-Tracked-List-Id: <soc.lists.linux.dev>
X-PR-Tracked-Message-Id: <3cc368eb-e97f-427f-a6f6-b2903422c664@app.fastmail.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git tags/soc-fixes-7.4-2
X-PR-Tracked-Commit-Id: 3d2181855c9afbde630e876f204a0ad8038fe676
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 80c9866ee460b253a89d97bb726e3d711b219d6b
Message-Id: <179701106279.839526.6733639927837121407.pr-tracker-bot@kernel.org>
Date: Fri, 11 Dec 2026 17:44:22 +0000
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

The pull request you sent on Fri, 11 Dec 2026 16:53:10 +0100:

> https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git tags/soc-fixes-7.4-2

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/80c9866ee460b253a89d97bb726e3d711b219d6b

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
