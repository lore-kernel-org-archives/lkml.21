Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921011;
	b=pdxBf4dqUWc5SoOfclSXFST3B2/afLZPlXG1OBhse660If4QpHeOvuxIz6DrqMnLOY7M
	 nYkU23a85r61PzpsdeCDzbe3LHGAumFoCVlBxBYKOji42teaIXVBf5ckWMS6u7XCFKglx
	 y9WrHPQPrPAhdD6h9vcaQtGshRY880gHOoZvzzC4nVW+xPiWHslyvQ8+YNW1QmN3i771j
	 ZE5AC1Sk1S7yQyMFLYb03nA4FYSOhvJVRcfaUgy75DrU/6AWMJhlPYz94V6fdsw8lwna5
	 +JmY+pSMSqnPnv34wTy085B0V0DMuXKgYXpuTGoDk/6VR9D3JE76g3dQAYr6l+4K4OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921011;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=QBKHfedhJhpUkGZ5Y9rICRMkvo3EjYQveLBAbHxPQDw=;
	b=ldf8rhXmdnrIOM9LyRbZzgKxGmZlXDeOR/HQz8sJ1fGbvXMaXFcZ0g+Lxll2fNFGU4mE
	 Y6S+LyYSw6h8zNyNPHnHKDnuteT/JM8Y7UBhR5En3g4zF273nPZ3UG/fyXZecjYsT3Th7
	 NMOMjxTZEH381RQMr+lgSrwPtlhn+Lo1ZYu7GOVx51zPBXWOB4ofjAK739m3Sw5s/iGt2
	 yw/y6sXFYFhFav17XIzScm5QX61HHbXs81UyKqsoxDX2z7baQ14RzioJEDucAAJI5RNU2
	 DKgeyanMA/cRul09ayhGkoRYORPkCn9eCXow/GlRt1zWEwS22RuZLp76c83R9F2YY3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZw8EII3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3541606A331
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZw8EII3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64F8D1F00936;
	Thu, 10 Dec 2026 16:43:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921011;
	bh=QBKHfedhJhpUkGZ5Y9rICRMkvo3EjYQveLBAbHxPQDw=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=cZw8EII3ViDXMdJCYbCLCcQYRL39tfBfrxWqXOzFHcyrCgx5jMcrKOeEPWXZnCphg
	 91HSnwGTqaso/MjIlK24vZdLlmwheyo8wh5Bxi0y0PcJOxwHQ2Jc8G014ha5Cu6U2b
	 WnAkAKtSWvmWPmhPX+DSyjXKdJTM3aZFV0QerWa942gKoJqgNA4GuAXO0DVY9/i5QL
	 ySAPOroeqRxHZSiKOjm3uz9jUEaZRLh7Y/fduJISpfnFKDQldAJBX2vHSK91gONoCe
	 dfiNXAjmuTCBfF4ayRnglSQ1lruI+k6l9Fy4TcCIrqtOlSkegZIZmABeP6nT9u/jfE
	 Hft6QVzh0vEVQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59B6438068C5;
	Thu, 10 Dec 2026 16:43:31 +0000 (UTC)
Subject: Re: [GIT PULL] Core MM fixes for 7.4-rc7
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261210160022.498085-1-david@kernel.org>
References: <20261210160022.498085-1-david@kernel.org>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261210160022.498085-1-david@kernel.org>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git tags/mm-core-7.4-rc7
X-PR-Tracked-Commit-Id: 40e0fcedf9c39c3a4a0100323c101506b4206394
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: ecdd76e78d56d51bf195362dadf8860d861b0a35
Message-Id: <179692100987.3254094.1510811929174687105.pr-tracker-bot@kernel.org>
Date: Thu, 10 Dec 2026 16:43:29 +0000
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Thu, 10 Dec 2026 17:00:20 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git tags/mm-core-7.4-rc7

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/ecdd76e78d56d51bf195362dadf8860d861b0a35

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
