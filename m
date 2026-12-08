Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753365;
	b=pn0cS70tNiMEjilAnAwh6MWWK2pJzo9Qt03NZgUVckced23bL0iM484ATN3oNYfh+9JG
	 7r56sIQZlrg+U4XQcuaQTBgjGi/2EOe6VTZpMfy1Z2/HJ1OsgQM6itAr4eY2TqVYOLa5G
	 vxiWaAnazWrlVTX30qwM15ay9nyq5LaA8tF4eu0STo/UNiVSujvr5UYw/NMk9J0uEshUF
	 x+87fG6LetVCyhir2JDb/GuWUbCNd3j3K27oELN1dlrOG0+0bQaRmkEWwsFCYCj5szOsB
	 VEI3XjQECSPtbYNyHZIEK0qTKePSnLCVYqSkKo4lIJ4lX4+MDQpvQ5nT0+9ZBL9OaZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753365;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=mCh80aziqp4qOrB4tS7JxPa2fa6Darg+20ZT5vRmJNM=;
	b=ETfO6zNdfToxzfkvGy/wNt3SmtPTG+XmVq1XH6N/6BpPRRYaUUg2y6CWUuH23kAnItup
	 UYrFrh3FZuGBT4TRNOYkuIfSdFwHG5oAid2fWmD/lq7xAI9AyGCgQ6xAUyBAvCbCCYX+w
	 6Lll95ROV7GUfnC/SIsJn72uZfTXAa2456JUtSnmCiIU6IvxSw64bumh2eIsDYUdy8D3Y
	 9+u17grgR9oJX1L30Vaf3SN2hPDIsuE3wyTSOeRBv9cbIP6oF6lvB77NqV/6SHF48ikig
	 HySXKEGIUjtN5thgJu2wUxXmWHyE4CHauVWPRmhiYJOz1kwtVeakxaebb0IyhpkCdbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BoXgqYLd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B2AD606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:09:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BoXgqYLd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A13F21F00936;
	Tue,  8 Dec 2026 18:09:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753364;
	bh=mCh80aziqp4qOrB4tS7JxPa2fa6Darg+20ZT5vRmJNM=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=BoXgqYLdJnuYwQqdlZY2tbuUIhsN/kMwMf3uGt+FIsGN16XFytJElGCJqPww3dzye
	 oX8ZeGToN1Ke2kqiueqHFDjrXE5iMZU0+Zd1Trj6/IXSRWWyYujKSOHzDRo8Sk8aXw
	 8+fEomQ+ANwPDUF+BNdFEYxNX2oofo2LR6EKHOmdbnKeGV76CbGF52esHN+WFmRGBm
	 IJBzfxofD7X/WukZB3gFD2aA+afWcaOvXBvedOXtDqlHdPH1Uj8Yo1OlC9KfEhWH6f
	 fFBs4xQjyb6liccGWU8yDwS4sIc+tvIkkdO2VnwtoGHJvw3Rz+Rf7a5xAg1qu/S2qE
	 vG9qcLZcQHOlw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B4B3808236;
	Tue,  8 Dec 2026 18:09:24 +0000 (UTC)
Subject: Re: [GIT PULL] probes: Fixes for v7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <undine-1796693851918790783-7de6d6d7053f5435@undined.local>
References: <undine-1796693851918790783-7de6d6d7053f5435@undined.local>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <undine-1796693851918790783-7de6d6d7053f5435@undined.local>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git probes-fixes-v7.4-rc6
X-PR-Tracked-Commit-Id: be4c8222d931dc63b69d242b843b44b46fa0b193
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: cdbff996b9c6c0da838ae123222f7454a4888001
Message-Id: <179675336321.1362879.18305297969378854560.pr-tracker-bot@kernel.org>
Date: Tue, 08 Dec 2026 18:09:23 +0000
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Avi Weiss <thnkslprpt@gmail.com>, Jinke Han <jinkehan@didiglobal.com>, Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-kernel@vger.kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Tue, 08 Dec 2026 10:37:31 +0900:

> git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git probes-fixes-v7.4-rc6

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/cdbff996b9c6c0da838ae123222f7454a4888001

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
