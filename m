Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796591645;
	b=HzVedBeaczsnGFhreLFqElM+9ZJ+nehoImiHYSxX0zrxfd0XMUohIGxKsFP5DZShLldq
	 bgaze5H3mxxLDi32B3rLyxgK5UeKJujfYyXJG+ASHdHzqk0nKYyUSJQssbBywUENl8JnG
	 ueIdPEONQvEzMI0hnh0ZdxM6/J9G1n4v5+/xjLcnb1BP3uld8sHyxXvK2GRoIlbRNVLwn
	 kNxLa8aa5SI5RTL2zKoM5jARKfPMz5o/yvGI54/V+xaAe9PsSv7I1N15RMd/8V/liKKkx
	 8kx3PfyjZ7TfhP9jcbDG6X2SyJygZqsT69OSJnUbdE6UO6RcS7Y3lef7b2VLmxLDqUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796591645;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=m/vKu1Q7jJf7+C4+tBtZ2iSsQonHXyjk2BhnCPDmcT4=;
	b=sR/SwO17n7zUvokooOIRcQII9nArkcgvW6uVyrSRI8fekddxdxTeksROhRBOi7SJd6T7
	 VhWRtdSWWnEhGAdtCn5jl9ybgWVzgaBbM5M9+CsaWrsFK8zEeVvHgBKcLbFEH9JD9FaPp
	 vgNCXDurAWD7LksB7HYkU9oP70yirq+R8ZhOqzsojilPtHejRBdv79Q3fVdoBiDCfaJI9
	 UFnDCdkTt2cDs8kJiw7FKXpFplBhySdOHadCbCijr7gyU4L9e+DcCcTPB4grMoxUEFZ4f
	 /NXr0arTem2adxJSvEi4r7vBbtK/fazlXJa9Bk4b9h6NNy/aJLSSy7Zuuk7Qc7j0R2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P4eCApZM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E570606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 21:14:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P4eCApZM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5DEA1F0092B;
	Sun,  6 Dec 2026 21:14:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796591644;
	bh=m/vKu1Q7jJf7+C4+tBtZ2iSsQonHXyjk2BhnCPDmcT4=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=P4eCApZMPxy2PDl6fsiSZ2IH2kHzLmfOb8gTz2mFsSRyhee/LcGOi6mQT/O6PjzHu
	 D6AI26J6dcUPO8dSGVsUVsFwVr1DQIymNPQptQk0SE/8LXKg18jOrFGiWSOBBT6kLh
	 tlzsXqiQ5vusqv/3Vh+4RCWs9KoNNfEpPkBp6HE+GaWaHM8VR47DxTpBKp/8pJhAVn
	 b7i0CNa0xKh6WpM8qsMr2pF9qBRLobyQClVaTNUyhVNtXXYIe7k10SgfgOfajONIM1
	 g9Wx14X+oTrofothGhd82CY5XQ8QipxbsgXdreDd55hZT/LSY6Ty795UfvF+ON8S6I
	 6tToog8GJsjQw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 993143808236;
	Sun,  6 Dec 2026 21:14:04 +0000 (UTC)
Subject: Re: [GIT PULL] tracing: Fixes for v7.4
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261206144950.1ec89b00@gandalf.local.home>
References: <20261206144950.1ec89b00@gandalf.local.home>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261206144950.1ec89b00@gandalf.local.home>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git trace-v7.4-rc5
X-PR-Tracked-Commit-Id: f19be31878d4ad53a0ff709056a697109aec4bce
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 530b1298053f061019cf07dc73e77ddd1448e96d
Message-Id: <179659164303.2761383.17548884785017283522.pr-tracker-bot@kernel.org>
Date: Sun, 06 Dec 2026 21:14:03 +0000
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, LKML <linux-kernel@vger.kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Andrew Morton <akpm@linux-foundation.org>, David Carlier <devnexen@gmail.com>, Lee Jones <lee@kernel.org>, "Masami Hiramatsu (Google)" <mhiramat@kernel.org>, Vincent Donnefort <vdonnefort@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sun, 6 Dec 2026 14:49:50 -0500:

> git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git trace-v7.4-rc5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/530b1298053f061019cf07dc73e77ddd1448e96d

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
