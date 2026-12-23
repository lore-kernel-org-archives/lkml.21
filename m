Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066469;
	b=4/lfBoBYcl7v+8lf4hJ8Db4BIIfla1X1TobCgUyxz7z1RIQ1SSUXzz97kLwi97w4OC/s
	 cZMQNn4Oa2WRMegthZ4j9BkksyeNyrVc8kbZYa1Du/WK0Or0OqK/Fep0UarbSwQiSgacg
	 KmnbxHU0JOR+uxha7NEzcMYxjyZPW6cssp0TEnpLvyTbM26PioyCD6iL94fW6lHMGpL6X
	 WmgWhAUtfulgI/Mt/3m3k+nVPvC8bGshgKaOx69MJz+elnM45N4d8b/Fv2rbyXCB0UX5R
	 S0SR4neKI/HQNgmpvemRMxhlc2gEWFsTe1HNSgdW1B817VaClZOhYLEYVL8BzKs2M5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066469;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=PdBpZYjTfAD/U/jyCcCMPaJVWcrk2QEHHNlbeC0scAk=;
	b=zRhDcmt8WOS1ZLaTPdXuCq+/ksQ9vuPEpHqB+Rhc0715Xai2ncNcpc2Ep4QSQExIyUYs
	 wtxORtUr9eOMH8YidNAmBK3K/Exh5mp56Onl942pL2b9LjwEqgNJ0D2dSU844cTzPW/O6
	 k1CE//A0BsMuW72utR7BFNbGTLMwWR+F7Dv63odPJX53PSueqa+ZJ5AbLCKEmGZIlpq3Y
	 bDu/wQXsEPE/UuUdgLbEzY1RMWfZ/Htt9dSd2vKmxbYQXyr8dp5Ox0YK32GCPWg6Nrc/m
	 gIPuXNR6oKWHgyhmXyF2cWQ1hXPqL5Lbolyy+p0NtEW0L9QRu3OL3e9O1WLclj5bJvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjAz2hhN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C9F606A681
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:54:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjAz2hhN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 449A01F000DB;
	Wed, 23 Dec 2026 22:54:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798066469;
	bh=PdBpZYjTfAD/U/jyCcCMPaJVWcrk2QEHHNlbeC0scAk=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=BjAz2hhNWlH1yHTQ+E39qxOerP9/EZKmk9ccp9l06H4WjLGTYYdMndcArGZNPcmHV
	 Ew2l8NqHgcrhMNxjcgYdEI3rcQaUvwlDUyrJqTyX9nWd25UsknGfoX8N/xfs+ocKbS
	 +SvjMyyS16MmOIhBm3qGumJ2tIP7t2uR3awO5O5O+H9m0+UkB8zFxGbqprwHISwolK
	 DZlgjNQE/jL/j1UbWlDmRQHUobwW7d0EhWfDYrcV0WQvqGPC0R46ldHwGr3euQ9uoo
	 gkxxZuQvo+qOPwpmUTAOpaWrXAUt/1Q+eldAdSd3jVGJ2jqgiWAFhJe+sLPLH1nNVk
	 c94Eyh+QcSBLA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3535C3808236;
	Wed, 23 Dec 2026 22:54:29 +0000 (UTC)
Subject: Re: [GIT PULL] probes: Updates for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <undine-1797955006248075349-584f1073c1626ae8@undined.local>
References: <undine-1797955006248075349-584f1073c1626ae8@undined.local>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <undine-1797955006248075349-584f1073c1626ae8@undined.local>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git probes-v7.5
X-PR-Tracked-Commit-Id: 2bfe7e5b87100719a75135550618cd19798bb589
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 3f602e6ea4b6a6609707a6c65f9efd6d958fa480
Message-Id: <179806646782.2017617.7861431709607519797.pr-tracker-bot@kernel.org>
Date: Wed, 23 Dec 2026 22:54:27 +0000
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Jaewon Jung <jaewon8868@gmail.com>, Rosen Penev <rosenp@gmail.com>, Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-kernel@vger.kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Wed, 23 Dec 2026 00:56:46 +0900:

> git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git probes-v7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/3f602e6ea4b6a6609707a6c65f9efd6d958fa480

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
