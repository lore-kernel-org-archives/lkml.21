Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795985483;
	b=NBq7VAQ5eyPMhHn+LME6UpmVCvMt8K9w/wahEsQ4jJy2KmPenkTamCPhU2IJrAF2M7mi
	 BkRYlGIHc+PMpEqN9vwKvCfOkMEPczEjXqtdos+Pv4GB0sBNddE74OVq5kgRnwuLKuYD6
	 Cptms8SOdnI9VbeyNYkLtRXu6haL5w5+/16HHKclOJSdx2UDu5Vu+gERnUyr7DdoGi9dl
	 LXPDmaTIpsvkp1U4w9ho4aw2UuaTeKszH5dZ2GD0TcOR98CRSfP4Jb1ISHaPxOsPTqD4C
	 hwtP7FcoghjWPzVg28L16CZH3YoTnF8CDknsjr28A6zzRcHWOFz/gymxavAQQNvu99A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795985483;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=W1oAZYpcuvd2hqF3ITleKvXYYcCSoV+UvUcmzK2j1Ks=;
	b=LGTn4nCDTHhkVzTQB5ZjAUJPoENfFHrTiKzPV2OoJiI2JrmxCrfVcnKt3h6zwEodfoko
	 fxlcSQIzAMhbSFBzRYLyCO/EFNKV9DzyqoyabFGOdbQK318mDfO5vh3ywlnmOsRpiYAxN
	 TP7ZflOVNrVf9ac6q/+Lsm3W9DiknDCJIvMfHmGgzGF28nFqQOjpZTXsg6khABR+QFtGU
	 cD9Nu80ViQy8oFSJmX4iw4+8ZNuSGBReRLEtIywF4B0cdGSoF5B1YbBr1VB47KfulQXPc
	 aASCc4PTCnUzoUpkMDAAQ2Yx4niLVc27T3QkENJeR+PcM6WU9KYY82qP2l45ho1Jrrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MZ7KXm1v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F46D606A31C;
	Sun, 29 Nov 2026 20:51:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MZ7KXm1v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B805D1F00896;
	Sun, 29 Nov 2026 20:51:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795985482;
	bh=W1oAZYpcuvd2hqF3ITleKvXYYcCSoV+UvUcmzK2j1Ks=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=MZ7KXm1vFSAr9c+N0Pysp4BDy8w8OrvzEkTZxreUY6m2MyiaRJdXorTaYcCo9TTFM
	 TRjItIqUWvt5pnFAoLf+uqT01ro2ak57vtCt6ul04KYFzq61+Dc1iwkKFewFZHcxgi
	 HyCfEaC8jKC3df2tkk4opRTKDq82TKudwUCoQvXxMOY/geN6SQHINYyGB8nJItbU98
	 04/RAx0E9r7jn0GH9JptOrTAVTM5Svy1KyRf7az/fywFrqovVnCR2xPGStHhisT7U2
	 eD/ogPtqjUZvgUqEq44KdzRfKibEXPjHmSFG8BWFZSFDaBN0mfNHT1GJxdeIkh4pYY
	 /HGMovSZlsUEQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE9BC392E9E6;
	Sun, 29 Nov 2026 20:51:22 +0000 (UTC)
Subject: Re: [GIT PULL] security-bugs.rst updates
From: pr-tracker-bot@kernel.org
In-Reply-To: <878q2bk0al.fsf@trenco.lwn.net>
References: <878q2bk0al.fsf@trenco.lwn.net>
X-PR-Tracked-List-Id: <linux-doc.vger.kernel.org>
X-PR-Tracked-Message-Id: <878q2bk0al.fsf@trenco.lwn.net>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/docs/linux.git tags/docs-secbugs-7.4
X-PR-Tracked-Commit-Id: 9fb6d9a19e51b413ef88f257e09f331febd0ee75
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: a30be8b2de97d6430a91246d7d72e36a3696c2fd
Message-Id: <179598548130.2430692.3013280447745341320.pr-tracker-bot@kernel.org>
Date: Sun, 29 Nov 2026 20:51:21 +0000
To: Jonathan Corbet <corbet@lwn.net>
Cc: Linus Torvalds <torvalds@linuxfoundation.org>, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, Willy Tarreau <w@1wt.eu>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sun, 29 Nov 2026 10:36:02 -0700:

> git://git.kernel.org/pub/scm/linux/kernel/git/docs/linux.git tags/docs-secbugs-7.4

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/a30be8b2de97d6430a91246d7d72e36a3696c2fd

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
