Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593693;
	b=U7hehAopXZrrt+DjoOiyja37YD8IPWu0IgY1fKXpDY39YIqA/ciCQC/m/IuTstFVmWH7
	 4ssF0ez9xhUZXshNjf6iErOgotriG+o7ilGDilUx0hE/caLVMfPuZqoNCE64SyeMk9Ip2
	 efTaS6keIDfP68uLN9b1dBnKmtRnV/scLqkNOPj+K2kLZDAA07RtYW5Eq/oTaVugM5oPx
	 zpFn2SxLsMFlHe9DPzWb14qyonhDG7eN0aiYJygEb6bnjdL9vyZ52ki8sE5aDrWAN2Dui
	 OqILfdZJiY0h5yLJQXinOKaEhp4iXNsdxvugwYVHnoEAodwSELl/OGuODEg9T8AzD6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593693;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=kZC0CyZgYwIwDD0ufKxP6UVxq9/WjWW0oyAqDDwOtAA=;
	b=U8nCr1bS2VK/Xfjytad2IaNYQj0Nkr1zleV8I1q7BriRSuE+wyE2aHeXmmULaBYgiJ4M
	 RnO4meiC6K0DBWyrYc5uW66s5XmrLWMHLZl3z7s3o/dL+WXizzXCdgdctOANnlQCjErmM
	 xVx3WoL0QnpLaltEErbeC9sVYzPym0dpRUfZFqbCo0kGZRlkn5pVo+5qtVQx2+Eq2bR2t
	 cCuH3pDTGZFZ/ywX8Yd5GUTx+7uSvsVSh0X2rFs3j+K7sfzTS+5sDgU8yRNhhmEmlPtp5
	 JfmBFV5vO/mVeMxtsILsLygA8ngE4VN0PfNN/ZHDd+rxdQneFBYgmxOd08NHQiyEiTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ob4Zx6n/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D058606A692
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:21:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ob4Zx6n/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48E5D1F000DC;
	Wed, 30 Dec 2026 01:21:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798593693;
	bh=kZC0CyZgYwIwDD0ufKxP6UVxq9/WjWW0oyAqDDwOtAA=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=ob4Zx6n/1v8V8h1K5EwsOgY8LOYV35kOV12bZa9/KIrwirRHgdF9me9q48U39dEaO
	 8lcksRkXrqC76yOvNEpxiHffPUSCZmQBfkTWUcmROatOGLn5cwKvu5pg7h3emHdcgP
	 amAliolOrJmmmaC4/QA/lHlWfsv/PTDPjWKrMqin6bJHHI+yOjoJwmsfMEuOWPipmU
	 IIDFhwaJm10cAwRXgXIxbLzvXOcnqtbRUmFiDU2kHob2o2gSN+nwogc/CXXHn4/KbI
	 dH7xQbkKvNDqjhKrj/kzgiGsqhMNvSLsTeitp6y/rBUFsAy0bg9tmq8TjZYcQTArYL
	 A0JOicOpHPRSQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3E6CB380820F;
	Wed, 30 Dec 2026 01:21:33 +0000 (UTC)
Subject: Re: [GIT PULL] kgdb changes for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <azPHyATwZZ0eSnvX@aspen.lan>
References: <azPHyATwZZ0eSnvX@aspen.lan>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <azPHyATwZZ0eSnvX@aspen.lan>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/danielt/linux.git/ tags/kgdb-7.5-rc1
X-PR-Tracked-Commit-Id: 2a76ad66546fd370d22792de7958064bc92b5991
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: f69035c81d74357401522b7e4275fa6d7f482a85
Message-Id: <179859369172.3146953.10020563205532776648.pr-tracker-bot@kernel.org>
Date: Wed, 30 Dec 2026 01:21:31 +0000
To: Daniel Thompson <danielt@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Jason Wessel <jason.wessel@windriver.com>, linux-kernel@vger.kernel.org, Douglas Anderson <dianders@chromium.org>, Fang Xieyan <fangxy@xiaopeng.com>, Xionggui Chen <chenxionggui@lanxincomputing.com>, Chris Mason <mason@kernel.org>, Alex Kazinsky <a.kazinsky@ideco.ru>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Tue, 29 Dec 2026 14:46:32 +0000:

> git://git.kernel.org/pub/scm/linux/kernel/git/danielt/linux.git/ tags/kgdb-7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/f69035c81d74357401522b7e4275fa6d7f482a85

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
