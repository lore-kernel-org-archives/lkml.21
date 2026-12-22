Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973214;
	b=NiZhD2XuLSSLQZdfMsPaIusBM//BiA2oRRPj5/VKlFje1mXAPIj2+m/Wg7swle01f6Mz
	 vHVq7OXLG8QiOgL9BvYMAnt0ynYRFLNjK03XbURb4XtrRYNh53uK8lsCIA2JDZwKfVHOh
	 L2F+/Qt3VXLiO2THp6ceugMRQBmzvWyzJNQm4/rqO1HcEI4lREGnToiTY+cyYcEE51a/O
	 6Ir9qQdeapZzvRG1MHBjim7zJ+3JsPALw2vI/KqQYREIX7um2/FrGCTYthMbLy+xfvlvA
	 uOr/LQ1GWa8qrd1WtL7DfkfsZk85t07Dkw8J/HPriBdyp+MDAHRC35iD1FIAI3UAdyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973214;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=Q7Bgx6KcwP7dSM/oUsUATowSM3o4ZD0Zk/gDoZtM8xo=;
	b=rJCLPHzc4L7NZm6/NlYJqlo4MuwTHi9Hrkx1fWP0DWuy0Tg3SB4EfKGtYGSdb42QpjZG
	 1gEJwJnR/IG3YMEIIeN3CysFCmTkj33vXFAn+V6UdOhsya8qm1v0KTUt8gH4Bf9G66UfE
	 wNVr4QMDzoPiMAvV38l8I76S2tObB/WQKWH+t6KpI59NMdelAgjhOpezrVVxTVa1AwohI
	 KEg6y5Q3a/Nz9XaLNeRC66rD9D0Djs8g+0i8sAUNfUnzzLg/Tkulk8FYTYaiOAWJ0cqUi
	 XDZ0I8vQGCcpj31ufKsW8+/rAwehuz0Tcs9tdpbplDBYBuqlRHk1pj9OyFjeG78M+Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nkepxdmb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74CD4606A6AE
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nkepxdmb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E8CA1F000D9;
	Tue, 22 Dec 2026 21:00:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973214;
	bh=Q7Bgx6KcwP7dSM/oUsUATowSM3o4ZD0Zk/gDoZtM8xo=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=nkepxdmbqYm85T/ejXUzSs9+cRg5NnYNpE/bCb7gHzVLfmDQ2gNu1F0tBsrnx0E5y
	 0QL0Qugx9GgD0Qkxu0t2KN2KmHwp0LoPhXg4LT+gF+sF9/Xqgd5CMm6tntYgURIRai
	 Kz5XRU5VCsKIRaw5Bb2gZZ4pUiwB064/zwgn081MqEVo4D7K5PZZycHjRHPnnxTFje
	 t10jfaSF9tKeJTbAuHFXEGl+BoVK5oA2s6HIEdg4jwL2ppP/5rTUVAjcgy2CeV+Ipb
	 FMsWRlmAatbTC6FVyeHF6LBbxi5DKUr/OtZcWS/r0s4f9VuTXqMT4H0YIO2s2BVeRz
	 s41lCKlI9mnSw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 4465C3808236;
	Tue, 22 Dec 2026 21:00:14 +0000 (UTC)
Subject: Re: [GIT PULL] Memory Management changes for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261220110132.7237-1-david@kernel.org>
References: <20261220110132.7237-1-david@kernel.org>
X-PR-Tracked-List-Id: <linux-mm.kvack.org>
X-PR-Tracked-Message-Id: <20261220110132.7237-1-david@kernel.org>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/mm/linux.git tags/mm-7.5-rc1
X-PR-Tracked-Commit-Id: b19b4bb118f0b195b778c50f508fc51bdf139056
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: d544377548e72e2c9e3e1f30121799f77030d16b
Message-Id: <179797321297.1264424.17474423994270463204.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 21:00:12 +0000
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

The pull request you sent on Sun, 20 Dec 2026 12:01:30 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/mm/linux.git tags/mm-7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/d544377548e72e2c9e3e1f30121799f77030d16b

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
