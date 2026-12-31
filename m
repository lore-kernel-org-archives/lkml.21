Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798740747;
	b=I8J83jhxu6GBA4vH93f2Mf86dVSadFJdkvkjUshkXHvru/0eidpzMNCLMOqXF+iBjQI5
	 UYgsqbySjPOi64T4Eu9Dmahim/Ky2bECGCRr+NDyCuyp2dG+Xl7PdPTAuU9hA/cwJWuSQ
	 FJ0X1jxSii0gY5bsXgKxs0AlprTrwdfWVuOYl7tqO/gi9iAJL0YdQLziNRIGLTGEclkVV
	 Dz1yfn56EwBxpE4+dOTaPRbNyFSoPN/j5GAlDkFcK1jIcaTDovT8F52RjNczzXbglYVDO
	 wc4yDGSG1aIFbKRRmfTKOWA1lPA7pGLV9R3LjVykAc6YPju5zRwQAe2bTDMY2PdETig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798740747;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=sy6nOprNicoROcs9kuu5q8kLujo8IsKYL772vXT2Hr8=;
	b=u9vqCnJW4XZuwU/3F0qjvEfqOejPgQeYIzMvXtNPVHVEK9amydNnrs1rjVLs6RiBzXb8
	 Bcj2uq7JJ83V5fE9xffdm7hjDK98awphsMbrGxgqS0wu6rOmQNFRZIpx2nO7reFyH/uX5
	 vatSZje7uUgz+i9cLeV9XOoDe/xMlWjiJ/4d1yKDg9oPw1nehSsgqz1XkX7oUWPuLPEM+
	 cx5wIsCReZ1XwknsYDheT4Shf05GEDl/krx0fNHcJshWgiB8zrODHPwKfkW1/10wH5Dgk
	 2Bd0ljtIGlDQRf2I326HeM9fzuelKAktDKi5mO06fxLC6XvAkd0c/NNRneBNMT8bgbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QeKOQd7L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33344606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 18:12:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QeKOQd7L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1870B1F000CA;
	Thu, 31 Dec 2026 18:12:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798740747;
	bh=sy6nOprNicoROcs9kuu5q8kLujo8IsKYL772vXT2Hr8=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=QeKOQd7LD6Z0aaf8jyf9+Tb/Esyzpwxy5aLiOWaZ0C1WVrNFXF3hyC/ff4fpNT0+T
	 BB1FyYqctgPZHgzm743UxNTjUmP3BtvsQMjc2Qp56N/JOlzk/zZcEUK5/PANq8mogR
	 ZxUDC9fKYSFpOO0sa0tNi9pxCnG47JSkDFFL2sU3Jr0lwOpZGhroUBMFFIhgXcloBj
	 mtzeicXec+lSzYPomPh+xTu6+jwJ3zEL8newoQvUjjIu/GAL74LuWasESSLMMOsk3S
	 shfLHIDSsKlPIziccUqigl3pQ/vPEvQj6mORCLski1CIZd/ezLKfBcNp+rxLvLJgu9
	 JYbqeCD0S33EQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3FAF380820F;
	Thu, 31 Dec 2026 18:12:26 +0000 (UTC)
Subject: Re: [GIT PULL] Mailbox changes for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <CABb+yY1t0BJa9OHo767XM3gegKfR9y6dj4jtcrZmHwt5_Lk64w@mail.gmail.com>
References: <CABb+yY1t0BJa9OHo767XM3gegKfR9y6dj4jtcrZmHwt5_Lk64w@mail.gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <CABb+yY1t0BJa9OHo767XM3gegKfR9y6dj4jtcrZmHwt5_Lk64w@mail.gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/jassibrar/mailbox.git tags/mailbox-v7.5
X-PR-Tracked-Commit-Id: 378d1cd62e071d086eec9aa9a0a480d432861fcd
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: cf86e7a73ca92a2cb389b52d8234bac1f68aebf6
Message-Id: <179874074572.4127815.10202724716261283762.pr-tracker-bot@kernel.org>
Date: Thu, 31 Dec 2026 18:12:25 +0000
To: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, linux-arm-kernel <linux-arm-kernel@lists.infradead.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Wed, 30 Dec 2026 15:18:37 -0500:

> git://git.kernel.org/pub/scm/linux/kernel/git/jassibrar/mailbox.git tags/mailbox-v7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/cf86e7a73ca92a2cb389b52d8234bac1f68aebf6

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
