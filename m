Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797703214;
	b=rSpxH/CcVCoRKPQptB0rz5/uekdogHaPuPoBE/HHdQtcoIkxSMe7Uzec8mCGNgiM0Oq4
	 0NOc1nenwSJMOJfZk/mYNzc/u70K6JsGGe1PHFjOPxTcrkL+jNsfXhCC5NIN6z070mCAz
	 90RO9caZBm5/VhrS1ySUt4KEXjZ/hoNPxHGwF+fhWMGzBs0Oh5o53RAyzUObK16lIArFI
	 AiLtMx74DfQAnVCFPaLG27yYLhzhc2OpFJTEI9InaVEKdiU8RlZm4RYHTmTRYOkkSguek
	 cT4F7BdIBniewcQLgjmhRNYnZRrOsjIkD7rX+7esLZbQ1e1s5/mw7s7bW72FTPxJQhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797703214;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=PToEJqgar9cdKBWcu9ju44gi49Ugv2KL5fO71VApWtg=;
	b=f5sSEArKL775tGqN1Rcxkk8tunmVpjxvr/4SqALLK8Oj6UCDjdtaz1/RqHlvXTxMBIJQ
	 6VHQnemM0HiOt1s2NCETbuByOU0EmqXs6RD2AN8Q1EJeQ9MuJD2343dC8Qyd/lmw4n6/z
	 BBoqgMkSe/hgNEQk9al6e/D2S6iuWkYwoGZ2VlNUZKtzO61ovqNEf7AWiaIhHDblzRc+Z
	 qci+FfhMy7YNU1I7SnkxOTPu2hs1Un80dJmbif12zwPAu8wHPy1QYKGbG9Nt2S08Q8eea
	 fwhzDxaqHT4pIeZPsmdiSuN6LWc1gtuwbEPU9xB/wk/itdSV2cINQLBRGknYkBJ4ULw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ev85QOoU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A08EC606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 18:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ev85QOoU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 403931F000D9;
	Sat, 19 Dec 2026 18:00:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797703214;
	bh=PToEJqgar9cdKBWcu9ju44gi49Ugv2KL5fO71VApWtg=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=Ev85QOoUBF6EDh6npWnOuq8TM927LbU28N6AtSKT6W3naCBK9f6nT90nNnmEq9erj
	 fczF7p1Iqs52yx2y1dLn4viucwL8jDbRWb/OtVaJ6Q1K5bP7trGNNRh5JZDxDYJjoi
	 H8jvMX3iRXMtax7Ysx2rlJUT0sh9kNmrUrMQo5kumZnGeLd4tpSa0agXunTETzUcB2
	 d7/K2J5wIsrMNyTaKxYzLA2K/1JU0orNVKWRWvNVgl++CpFNk4QkntC6uiVSrMGyUk
	 zbsrdaQL21Y3CjyLsV3mJwyZEKq7bYzlUO0DKxRK7jOxJ4g5cZO/xRJAApCk5rCPmX
	 Cv34QLcdLnMoA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32DD639D0C3A;
	Sat, 19 Dec 2026 18:00:14 +0000 (UTC)
Subject: Re: [GIT PULL] perf events fixes
From: pr-tracker-bot@kernel.org
In-Reply-To: <ayZKMltw35i_kuFw@gmail.com>
References: <ayZKMltw35i_kuFw@gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <ayZKMltw35i_kuFw@gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git perf-urgent-2026-12-19
X-PR-Tracked-Commit-Id: 5be101d64ca8a26a1f513e2f449a9c9fdcfa6750
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: b6c2dc95a2ed30750f209c734a808d68353dab72
Message-Id: <179770321269.2419098.17063316659696611921.pr-tracker-bot@kernel.org>
Date: Sat, 19 Dec 2026 18:00:12 +0000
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

The pull request you sent on Sat, 19 Dec 2026 10:11:14 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git perf-urgent-2026-12-19

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/b6c2dc95a2ed30750f209c734a808d68353dab72

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
