Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066472;
	b=OB+3JzRkGpL5NMCSFOZvjFLAI4ElDs7ZssIuGoxCUyIa9su596E29i+lPeFcXM46OyXN
	 MU1QPv+CUMVTmaOyE4TUMBrqNw7jIQetjG6QBHtC8sYmhl6tfqAVVznvV7qnMShk7nWAQ
	 nkXl0r43YbxhIJmKnjfJeu1bsgaVLjmgKR/4TWJ640IATHd1eUrVcfH+h9zIAC113/QGu
	 XlqUXXfPWhMSeDXSACs7r1f9kObL1gytqheio1cXOhh2Y1W4X1Yr5FDv6yPgJ3hBDRptM
	 tr5DANOIHZgHMlgiNrJTa568wMAxNv4Nt/+AWeQoU+ZVtdzu8Zq3beGxbXXd83M2TfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066472;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=eyq3b8ZfL7Ds22Rw4pneIqgbx+4Ue48XV4LkMqFeLoc=;
	b=o71Z+/0ijUODDIWMOEBO2QYrAHPh6Mqtl7dTY5yMU2YnlqFov8E00dm+Zu82FrcGfUYD
	 Anx5QOxKp0P9BsjCfL1Sl8WjnE0zhzNA1WuhFsIn7lGVBrOF3ccrv+7uxNwfk2O+DazBA
	 R/81UxdVfMu5M2kxQ+qsPka8LmY03TKTLKHDtgbxQLoamGZVbbBRbCuRFr1y2UaR/xdVb
	 M5eLIjbYNOZx2Y0HKJZxzlxOgSEbmPTLzEPxedJOkGpw2kWc6aOTKzLPi4+auQL4A+F2N
	 TTg2h7sm+PqqKMCWs2kSNH6wQzOiRRdUOV5boh6C40YgDsFVBMzqjBUqM2DcYft5uFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jG+wP55G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61376606A337
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:54:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jG+wP55G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B6FB1F000DB;
	Wed, 23 Dec 2026 22:54:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798066472;
	bh=eyq3b8ZfL7Ds22Rw4pneIqgbx+4Ue48XV4LkMqFeLoc=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=jG+wP55GR1nVuOnRwVfcwLxRNJP+UloOOELu3FPVpXKdBMTYSRJc4NX0dbf4Lemff
	 k4pw8Crj6vWYdxsY6Tn9H3hZNFya98CQhmfFW8xZQl48qvUuhydQ0d/n6jGH4bAQKP
	 W7fwUwIhvU2swEDH98B7TkYUand5ep5jyP+Ag3A3RhlH28IVArgX8zd9nmcTUt8O0a
	 B10FedSrShBe5z9PAwZkV/yjnwaYhgeWpiW5lpPvqmXyygrONbQ97MYTnYDfbPXPsA
	 +/s7EljdrS30pmf9qW3WWTWYJfG73gWBykDKyRjzJ4ItdIHxH/ROLyFnoF37Ip/30B
	 SWAluNqBRlC/w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32C063808236;
	Wed, 23 Dec 2026 22:54:32 +0000 (UTC)
Subject: Re: [GIT PULL] bootconfig: Updates for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <undine-1797955025430876479-ff018fdfc7e2f352@undined.local>
References: <undine-1797955025430876479-ff018fdfc7e2f352@undined.local>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <undine-1797955025430876479-ff018fdfc7e2f352@undined.local>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git bootconfig-v7.5
X-PR-Tracked-Commit-Id: 91865e81e5b79643549160e529078aed181b2ddd
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: e6b0eb46651d498776aabd3d00e438187db6f289
Message-Id: <179806647065.2017617.4290089562824422934.pr-tracker-bot@kernel.org>
Date: Wed, 23 Dec 2026 22:54:30 +0000
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>, Thorsten Blum <blum@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-kernel@vger.kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Wed, 23 Dec 2026 00:57:05 +0900:

> git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git bootconfig-v7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/e6b0eb46651d498776aabd3d00e438187db6f289

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
