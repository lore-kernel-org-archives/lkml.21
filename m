Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529371;
	b=YTn45VXfbLQ7W6wlYIsa3KSWXueiyx+MaxmJ/9M4b+fWSQdDVTQGTDg92CRIYVPhuhq+
	 xxnzjlssac/Tsv6kGRaRwi/Oh4EzIIPj081y9XY/aF4HIQkGyVKc2fnXGEYy73uUftJGS
	 Y++7o1uqAGpAmDFTBdjnZj9koHnDOH0M/d8ULprxkG+cbiQJQrvkzEA+7k3W31m3QuEqV
	 tWGUv+9dHvZ1VCbOq1KOwflDghSmawtzk1TkxVOtvC4DydzQS/pNZ7wl7MaFmazEGRRSv
	 4QphNB7uMV2iEXGBlExcuEHdVw0DLKEU209xWmBvrhyE5Xvr7KSn0SvppTT4ItetAtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529371;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=1FXddkRPV3i5/M560oeG6A2GURXB5B6otfCc+YoRVt8=;
	b=SeSyrdRQTPZqdjI8k04uxjzkcYlWwIW3KIDKOqKaLvfFQyb4wBs0MdCWtdsqkbBrOXS8
	 l1NdWdc+lL8HvmbiVUDkFp3e0yM/kRtb/u83sSgKfhJhzOnBAVloHVAaHggJtz29FPWdV
	 03xYPVr+K8jUP+GnIE6Vj0ljuyVqti97n6qjzHIQkA8Plh4esxW6B9n3uIpADdbnNQk2o
	 v/oORTR3+U6JgELz69rL+YHZsOvWyRstOIRlji6BXncED8YZbIoQ2b1q8OJPAXOrSedhE
	 G4epUDkUH1q6QkvLuVHYvXPPTecsPHQqjkbn14NZHzj2jwB7ofDq+0sFYv+CzxYdfsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=epyzrBDy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60C62606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=epyzrBDy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BE8C1F000D9;
	Thu, 17 Dec 2026 17:42:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529371;
	bh=1FXddkRPV3i5/M560oeG6A2GURXB5B6otfCc+YoRVt8=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=epyzrBDyXTWY8Yv9/c8dTccyQkpvT14l+Ja3S1MyLMGegj8laajbIwQRy82Yr2HCc
	 ve46uU22K5IfcXCL+KS7Sa8w+Cbr6z39lKUuPNMXlSC7UF68Gw9fgAK8ancxUu7ElV
	 kIDOUtCbwX0AGXVYkfvJ5BhGZVLtvjM6n09leYCfulcuOqIWvrjZ2Pkpnf+xYTvVXw
	 /0vm3E4g1v7nxnF17dCez1L/ovd2g9hm6kczb8ou61vxOhvZGbBzU1g+6c9uYAwdGg
	 8HJa/3n/qeGRSA8kmEPEGlGzUMTvEDrnxYukXnXhfGo2ESOYg9eDJKnN7H9KQgBMSf
	 RPNUlePqRaJLA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32A27380823D;
	Thu, 17 Dec 2026 17:42:51 +0000 (UTC)
Subject: Re: [GIT PULL] bootconfig: Fixes for v7.4-rc8
From: pr-tracker-bot@kernel.org
In-Reply-To: <undine-1797506463512134185-605cc44062c3866c@undined.local>
References: <undine-1797506463512134185-605cc44062c3866c@undined.local>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <undine-1797506463512134185-605cc44062c3866c@undined.local>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git bootconfig-fixes-v7.4-rc8
X-PR-Tracked-Commit-Id: 002a3dcb5ed496158fe372343b094db1418c6619
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: a0f8a4f53920864ddf50567c2ba72a923b408343
Message-Id: <179752936977.588269.16259631511200467135.pr-tracker-bot@kernel.org>
Date: Thu, 17 Dec 2026 17:42:49 +0000
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, mahuixin <enjoyyourlife615@gmail.com>, Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-kernel@vger.kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Thu, 17 Dec 2026 20:21:03 +0900:

> git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git bootconfig-fixes-v7.4-rc8

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/a0f8a4f53920864ddf50567c2ba72a923b408343

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
