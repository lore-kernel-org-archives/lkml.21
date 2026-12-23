Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798064251;
	b=C5XRraoOlmEWnSFuyAILFi/l+ZvoW0snoAZzHliwO+77HACqqZ1hxhi7GzVmZI/ltyIk
	 JJZWvXNgo52vBdQdlm/fCEcNBjsSzEh0/tQX4IjS1fUzy4TdIfQzVqBIR6snt2RrTqCcu
	 i8O4ntoeiCMu9kF5YaX45lxdoY/nzFdLC2u/nmyMqI8BFD213rBuCp9DEnI2VK259QQ50
	 usZDL6YJHVpc+e2khxCeOOrhqMn0EPlcVxEsHulH4gVyyFGqOkpvQCi3fWh8dgmJEkBi5
	 mUgVUnyi8JvIn5KXnksjrwHRdcJJee5PQYDNZYuWWOafBXnm/EXeoZw2gfwNT8uGg/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064251;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=sX+CFYglqTUCYJnSoZ3HVlsjPv5ZTJ/udf0c/SllR2Q=;
	b=OivLfnOY+JQgUO4U0Sep9idoJsgh95viKYPQ2EffaEVfXnVRPOmLABHFdO8JmFnh+B/1
	 shyyPJZarR47wMjog+j4aTF5w12SGnMR3B0XnHfzv5vBSKGnykNBLxbh1vtBeloHDRf2z
	 oX8qdwlGRJBNWEHJNcEc0byCiQPyw3h60ST3TVnOU7HUfrXUtVY3m3643R/YdFMjFu0KF
	 hLEfiVwhpoJKNl/pFcD3/pULsopHUX6H88POIYnP3S6hOHSLVHd47IfLGKQOtthbWxsE0
	 VK3c7WCM+HmzKL8yFbESYCQxDh+yGpPrGGrgmpTri2M1q+7xr8qaO/lzfKO7NuZNsQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fNEKsc62;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63FBD606A68A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:17:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fNEKsc62
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EF4C1F000DE;
	Wed, 23 Dec 2026 22:17:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798064251;
	bh=sX+CFYglqTUCYJnSoZ3HVlsjPv5ZTJ/udf0c/SllR2Q=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=fNEKsc62rFJkNfA4PaRAw/xEx0CKHa/Rkn6f9rkUBHRNqyAR63qZSaezoYyu/vMCt
	 9a6qw0ASVKVQkWH6k7i1oVsp+zrgbPGQy98RgL/E4zNfebIFPVuaWqhVBMfFwE0SQC
	 9CcKXacjxX1kX5ckDSOq49OC5e8cpd6sKZclk2/Xh5H1361jYndynun83Z1h5Hov4z
	 /tQPhGY5F82izop+EpNuoSzgPhR4IeKAJusdI/LEIyiT0JYbk7t9faVlAd1SC6HDzE
	 LotXCeiWghNVqek9I2NC2DjxgtMQIbNxUIUY/T6fONio5wl4+Kq8XZvbYWVd8IPB/b
	 2eny6XwdAQ4NA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32B6E3808236;
	Wed, 23 Dec 2026 22:17:31 +0000 (UTC)
Subject: Re: [GIT PULL] ring-buffer: Updates for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261221103345.1a56659f@gandalf.local.home>
References: <20261221103345.1a56659f@gandalf.local.home>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261221103345.1a56659f@gandalf.local.home>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git trace-ring-buffer-v7.5
X-PR-Tracked-Commit-Id: 6a3fca9a87b3d4249d3be7f92fceeb65b6a45a49
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: ee58f9b0ecfdc18f6c54a3595bd55a0a832a6573
Message-Id: <179806424990.2001529.16238657762028866943.pr-tracker-bot@kernel.org>
Date: Wed, 23 Dec 2026 22:17:29 +0000
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, LKML <linux-kernel@vger.kernel.org>, Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Vincent Donnefort <vdonnefort@google.com>, Zhu Jun <zhujun2@cmss.chinamobile.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 10:33:45 -0500:

> git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git trace-ring-buffer-v7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/ee58f9b0ecfdc18f6c54a3595bd55a0a832a6573

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
