Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962694;
	b=SRkKO+tlNevapUrS+eF6W58lpKdxVmLyofV8ziRgTSySPg/ZndT0hxWSNLYaZL3Zp12O
	 9j2fh5PyMVNyYv0+7v9LQmtoIZ2F8wJ9MyX870fhsMD2+v+KpKloUL9aHTKj2aoXGA7qg
	 SD9d4tkUh0p2YLJWCdH3V2JvZG4RNhxi14vKwLnXyU4+S5X5AbdrJW63IZtyunHdoI2Xy
	 NHIUanjWhlK9OmIwKPdOaOfhcNIPngPD8vOwUc7Jxhg2dErDFTd6baXFh3E+VXNpyuDUA
	 RnGoql1WYUblJ8SNliXACTWUsQk3FFJxPgXCFSUv2CMVRql5yfs+jWlriJmOHl0KJWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962694;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=65BkPw908x3Y8nc4u/BWcfZfIDE3XltdoCAwWexilwc=;
	b=MfO+yQ9UA9ULpYq+I+4HPkOW3ExSB3DgD2NobIsUWuJhikpHzIYuLj1ZksRQdMIts3Tf
	 Lb7X8ioEsI8/JACz75ew6Ty2ol+8dncOR/wYGP4FHnyGTBwKSIPwsWzGdlB+yiy7NXOOw
	 ywO8Luz2XhRTtLctDYh/N4IF25jsGMSzYS2bRA9bbhPlE7pLGZuwX7WDFvqor7GCm78pC
	 YRp99EM3XG1QsT7O3OAhREsrrNYXi1wI88dZppBZhwNwC86rTUNeV5JqLrASIOntlWrBm
	 EymfiCCg+DMj3pWzzpFqXf+hpWCeldsZjUcLNoxWgAVTTjmlLgPgYLR4PfdoCuOFdOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IA/j8ydJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D71D7606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:04:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IA/j8ydJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4C6D1F000DA;
	Tue, 22 Dec 2026 18:04:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962694;
	bh=65BkPw908x3Y8nc4u/BWcfZfIDE3XltdoCAwWexilwc=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=IA/j8ydJK0Dw4MJRwH5o3Q140l1y1lCxYnm8ulcQrIp7ErWsPxOFjvxBXXbWclJ1Y
	 4SXt0pozZ1nNugayBIJ7BSlwrTxVGs/627hAxL/Kxb9ftY2rseDB5uU1IE+gVgEQ2/
	 U8HwlIASNQZoTzMitBtabWHcDZLSTqrwvgArBGslkdX3/mw4Y+cXxSSmXLoNW4b0HO
	 RvZV5yXNEHfmiBlplVNJG1VIm5jZsKY3uVpPXmghXNnPY5n1jDRHL+hm/y2+ZfOl3b
	 /cV0KBZWHykN1+kqNxxvQGvbqEkESPW2TffGMlirT8F0gsfmO/z5VQEIaExrUQlRch
	 FyD7lixpvWF3w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACCE93808236;
	Tue, 22 Dec 2026 18:04:54 +0000 (UTC)
Subject: Re: [GIT PULL] configfs: Updates for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <ayWgpdesE9v8PXp7@gmail.com>
References: <ayWgpdesE9v8PXp7@gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <ayWgpdesE9v8PXp7@gmail.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/leitao/linux.git tags/configfs-7.5-rc1
X-PR-Tracked-Commit-Id: 186d41de77a76112a1036ee1a11d4206a23da911
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 31c198164e6b3efdc5c09be6223c47ce140fbd21
Message-Id: <179796269326.1050280.11616699950171904117.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 18:04:53 +0000
To: Breno Leitao <leitao@debian.org>
Cc: torvalds@linux-foundation.org, linux-kernel@vger.kernel.org, a.hindborg@kernel.org, kernel-team@meta.com
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Fri, 18 Dec 2026 13:08:15 -0800:

> https://git.kernel.org/pub/scm/linux/kernel/git/leitao/linux.git tags/configfs-7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/31c198164e6b3efdc5c09be6223c47ce140fbd21

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
