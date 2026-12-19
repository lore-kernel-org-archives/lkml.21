Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646359;
	b=1E9xj9Sd5BWZehcJjmTj5cx7Z4/Sr2CX74zkrsNYB5q5E8UWZ957zzfmx5aXb1o1sy7H
	 5izxLWI09g85v+67ddtUFAnFFxHbJSTuYLjD+jIRGbUsbJSq12zikq00Vsd8zo8jkLMSx
	 XLSbJh5c94x9jqhhDwVZwQ1AXX3aeoDw4/YllVZQe5EbFAVCi58snQ1xsyNDnTxp6nNsG
	 7YKweH9ML02kXCsZBYtXrsRjgGT0iAYlphbI16SkX8XnrpZ1uHDE7c/KgXekDB1IL0Glz
	 Unov5IWESFtTub8QRzkNzHPe3W9pUU7n2ZQLl9k91P9pRjew/yIWqCf66lY8TvZlQpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646359;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=QKzv2Mer3zHnUb7ikGQ/+qfzMTriWR8J1dG6EcMAVLc=;
	b=WL9rr7wWlKochXg9UB904RRYGeWw8RrrtQknQV6r/Ewv25kyEro05Ha45dcn8ob0XMRr
	 psk1DPrZ9B0joD0zzaWuMRmg5lHqJVYKvGP6omQCsvJ/Y3WD4I1fEP9HmdGu5mO3q7MGY
	 Mc8wzgxTxCLR3KCS9piYe63LhKEgSVhnbELfHv3A6N+E865D+LGSSJhYwXik9WAZiYKRK
	 sQdy8bkUQ3hLlzi0CJxvKF6rUIy6VVuXUAOmApWdodVm/yKYgv/pc5uS/DqTYq6NVZmuI
	 7YXABCoWLBOI9IFACKTSWHlAhMzO4LzDbOTyKWuiJwm3in2NIGqOxscQmZl6aVYWzdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GfPxaaKG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D8DD606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:12:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GfPxaaKG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 477C21F000D9;
	Sat, 19 Dec 2026 02:12:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797646359;
	bh=QKzv2Mer3zHnUb7ikGQ/+qfzMTriWR8J1dG6EcMAVLc=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=GfPxaaKGi8259J3hjd8g2jqHKDXu/Mmy8PZCQevunGm0E3G9G9PG69btIzcgzgmYy
	 o0hDpuyzhJw9/bi8H9fBXg5/1Sx2aSnNveWgeJxtxiPD1PTA72hyP9iWRaYYLxbSjP
	 gL8kNul2zNkLcIxsVKKsQ641C7nNZb8E7fhVJkLD+oBLyifjRjwGvIdZEsiFGnghmr
	 i5TvGnko35QZ9YroyR1rLlteUFKxJpjklq5GLydH0ffwaa0MWOUbnNRD7b3hy30n+9
	 2iS00cr3vc6xHn+GXl8wpQoCoUCfWrSdmvECp/XApvkgSHDWZra0dDI+kQWvoT1tl+
	 Utz6q48Qzkcpw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32E403930210;
	Sat, 19 Dec 2026 02:12:39 +0000 (UTC)
Subject: Re: [GIT PULL] Core MM fix for 7.4-rc8
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261218221100.11943-1-david@kernel.org>
References: <20261218221100.11943-1-david@kernel.org>
X-PR-Tracked-List-Id: <linux-mm.kvack.org>
X-PR-Tracked-Message-Id: <20261218221100.11943-1-david@kernel.org>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/mm/linux.git tags/mm-core-7.4-rc8
X-PR-Tracked-Commit-Id: 09462829c7cb71d458fe3214fbf169e15c031adf
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: bd9c4c05c9d179dd6cb75f90dcf74ff6c8e3986d
Message-Id: <179764635770.2089077.5818296626776438725.pr-tracker-bot@kernel.org>
Date: Sat, 19 Dec 2026 02:12:37 +0000
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, Chris Mason <mason@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Fri, 18 Dec 2026 23:10:58 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/mm/linux.git tags/mm-core-7.4-rc8

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/bd9c4c05c9d179dd6cb75f90dcf74ff6c8e3986d

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
