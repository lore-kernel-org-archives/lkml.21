Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797094844;
	b=I6+5qiCuZK4Qkl+5UnOlP/ALEu5igE1hTO8e+XJpVCSaWSYfCkZq+6of1OPC+zC/Irl8
	 ncTDgw28HH/JBeYMel/OPY84Aj8UgrEOGHrQdTAtsSgR9x5AcI8QROyXSTA7IjJvOr8XP
	 4tQ7QJRKG6D24NN6YBFL/LnK8yD1a6X8KKDcYZqblrI05OEjc6Ak05YiDMAAe+NhfTk45
	 VfySZ7HUEnU/kL8oqrUYowE3kA70FSlgo+AReKk4L3DdaVk09bDsfUwBwxzmxEsQTfsy0
	 78QKnpfcaZ23a++G60ky5uizI0yIoojWAFDfkSeAvlDFhah2K7qCGNXuK/tEAPyuFxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797094844;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=LYwVnVlb1MdcJIlAFBfuwKMuDkX5P8mrbDdfMnQt4Wk=;
	b=36N0Bcj8RKqrf6S3TA893NjysN5jz49fn9+QI7D8G2iR91IXk/m2F4WnITpz/Iv8NQnT
	 kPLvTHtEBFFZKn69/aDVQICRES7iNbHuXRnPN6+k5bXlkg7sF74vau/q0JpsXMfZkB5mA
	 LOkZFr6k5yBj4F8SsfROMaSpkOd3R+WlscozBtBXdXozCIuBZdkJg50AeE7AM1pzDaqkC
	 14JhBa1OdywCUDeCx+jdZ2B5DvgnXL1CLMIdmAZ7p2e4cPGW0v7mn/8rX8+DtusnqrI0n
	 wnaaq41B58nOcCdzOjp+oljtjM0GyUXbkYRHdcbmUv2+dqNAuYKt1Rf6eFQ6ZL4ytSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MeOJQIYB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14891606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MeOJQIYB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A02741F01562;
	Sat, 12 Dec 2026 17:00:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797094843;
	bh=LYwVnVlb1MdcJIlAFBfuwKMuDkX5P8mrbDdfMnQt4Wk=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=MeOJQIYBj+cY0As3LYSd572Rl7sOihCCOrO9tF50aLgghw+vjUkvEJYsVOf+gycJH
	 MxImtR3xYYwxUPTjDhxA0rZk5X8W+i6/hWNxzjhVHLMAXqCXOiat8MZpiBHaiZR4cP
	 CFqgVfMf2WU4buprTThFoMOYqnO3uLbnhoKtDnVo9vayH3oGV+rEZaP11XNgJVkDZW
	 +7jNNae8NBMH0DO6C+yTYFyrpi2/xuv3gTjXW5CQJ2WJV4foRESnJY9hCJcTwXpA2p
	 iYmhz2k2TXobAwd5e/2Zv6mZ6PbOapzlJpk1h/oiibpO2Buxvl3/PZzMkyYFzvROn4
	 7hEcz9P/wvb/A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96C6A3808236;
	Sat, 12 Dec 2026 17:00:43 +0000 (UTC)
Subject: Re: [GIT PULL] perf events fixes
From: pr-tracker-bot@kernel.org
In-Reply-To: <ax0dcuiEzbwgUTUL@gmail.com>
References: <ax0dcuiEzbwgUTUL@gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <ax0dcuiEzbwgUTUL@gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git perf-urgent-2026-12-12
X-PR-Tracked-Commit-Id: 4ce5a917c2c09bdf0891365634514a9461629045
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: b2b9d9a90507470ef5de629a96f9ec625c7c606a
Message-Id: <179709484225.1401694.15174876652021485040.pr-tracker-bot@kernel.org>
Date: Sat, 12 Dec 2026 17:00:42 +0000
To: Ingo Molnar <mingo@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, Jiri Olsa <jolsa@kernel.org>, Alexander Shishkin <alexander.shishkin@linux.intel.com>, Mark Rutland <mark.rutland@arm.com>, Namhyung Kim <namhyung@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sat, 12 Dec 2026 11:09:54 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git perf-urgent-2026-12-12

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/b2b9d9a90507470ef5de629a96f9ec625c7c606a

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
