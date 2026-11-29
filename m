Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795991309;
	b=QPjCIxwDt2O0Il4QdElP6MKf9WL2gWFS0Qqu8virFpapv2OqdcyyTBdUek6ReJuXYYD8
	 ppnWjKYomHa0FOwxwbAZ0l10BgwwNunTaqdGIHi18j02PsXuaK37+69Qtl3oUqI//iI/n
	 pdjMXyYdAcXYXMraGmj9AFEWkE2S8zmQdB6r3voKpEOc7IB9U/7/y7FSXqjbbFj6du7bP
	 MIw93D/5/vWWTFp6smxUqdtZHVuwbua9Ed2lmp/qTm9OnxsEK13+9QBVo/g0BAbkv5tYi
	 KetITRM9N3KhRl0OzsErhA/PCW37RJYcXgBVa9DqpbLwA5eDypNJuW44i1MaHOJQlCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795991309;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=YW7KH+F9ivs1Te6Ly36CiegGxg6Hv2HL9Y0CDjnvN4I=;
	b=dJS+6QysGy8GFfQhEC985aYewxFCxKhxOZlGHXlz7pCqG13H89zopTMVUvBdR31AO/8L
	 n/eE3J92iNSmBRgI+zczpaAMI20+utv5o1EePRijtkuOM53Kk2htcIY8HS8iyKK6B2rog
	 4PcwnqR0PmCRnSU1uFKXyStNvJPjvbDqYsJHKpuCojeX0nu6p8Dq/f75dTw2Yv/rBwjkf
	 Tgp/sOatRMV1uC8qxu8GCc0pNJ2whmXe/YXiRwIvDhquWrdPxq5o542MKT0maA1HadQll
	 DrQj+pD0jovL5J4Sj+kype+oqDaPnWDBeSJUxEVVa5IYgh9NLPb3Gn4PmCG6diQkrLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6zUNazX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B80606A327
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:28:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6zUNazX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BD9E1F00896;
	Sun, 29 Nov 2026 22:28:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795991309;
	bh=YW7KH+F9ivs1Te6Ly36CiegGxg6Hv2HL9Y0CDjnvN4I=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=j6zUNazXnsouoSxoCrNgLSOLKCp7+cYdZsY8cOcRlyfMDRT3yQZnM9JKnbhEjuHoA
	 YMUNPSOr7/IZSrChk8SBSxtRrj2W4LDhPDysUx6M7s+dNZlbcj3Gq/E0HguQM9sztb
	 xI+AXe8kxebAhxKswOr/rqN4gYlqAC/6OpfbyVoQd5lwYilrT+qwqW4DHgeIwYfZNW
	 +2Z9glM92cQ9AOd7pMhUBlqnimVYhKw0MNBMMgl2Jz7SJ1lT6EscyyPRnerBLVsPl7
	 Th4Uxd6iDf8faLRWd+06nzU3uc3SGIMQBN7uWlpR1TGHU3xP1s3GYqExpC8o9xfscH
	 Px91YuzGJee5g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 717D4392E9ED;
	Sun, 29 Nov 2026 22:28:29 +0000 (UTC)
Subject: Re: [GIT PULL] scheduler fixes
From: pr-tracker-bot@kernel.org
In-Reply-To: <awwwY8hActOg4A7U@gmail.com>
References: <awwwY8hActOg4A7U@gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <awwwY8hActOg4A7U@gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git sched-urgent-2026-11-29
X-PR-Tracked-Commit-Id: edf8ee40167473828c1ae20ab9c6442f2e66dded
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 945795c627313ecb805efe6d7cfce35ecfd65787
Message-Id: <179599130797.2457256.6671892654371819745.pr-tracker-bot@kernel.org>
Date: Sun, 29 Nov 2026 22:28:27 +0000
To: Ingo Molnar <mingo@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>, Thomas Gleixner <tglx@linutronix.de>, Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, Mel Gorman <mgorman@suse.de>, Tejun Heo <tj@kernel.org>, Valentin Schneider <vschneid@redhat.com>, Shrikanth Hegde <sshegde@linux.ibm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sun, 29 Nov 2026 15:02:11 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git sched-urgent-2026-11-29

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/945795c627313ecb805efe6d7cfce35ecfd65787

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
