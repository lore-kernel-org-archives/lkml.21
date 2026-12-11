Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032656;
	b=jJsnOpngh8e5ZVMx9SRiN+A6YTZbic9nDgrT5hjLc+FsRZFTCFNishcRBPEsUC222kVR
	 QBYhhkN39MJW3VwtQVKdvK2ehWPXq1ulucccooxIclf0x4Oq9NPyojGuWWJjy6uc/EoJ/
	 zsobUNs6nyrnWu936+U3d2KdH6Wr/baX8uyNfxNI0fkGNz1c3DXhZJZ/RhIkAwtPQnKwM
	 P8OvfVztVdTi+MyGmqxkohOmgtY+PzQgmwGSA3VBsb73N3AEwfQ5W8lobuINhg8q6uiKG
	 IA0dAYrYtYSpehcWLtO7tUwOAH5TxlJ4AuUTXfd5IOaEPaCWY1/Mdb8c62QYWWp5qAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032656;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=5zGLw7o0eRHMQ37H2rkiIz15DEdbkhtsKinUUT2G4Rg=;
	b=UDMaKdHIM5nU6LlOIAl6moDvF6QS0bwuM9uv5wD2MKt5OIf8LqtiP2eOZZltvIeCQKPH
	 fun1pToLNA+zIoJcJQxi9H5+VylUsJMwjWbzSCN1NjedyLTBgmKmfEUXQFHp3UQ0iV8fJ
	 k9+u2CgSpgml7ZCMhwp5Zh7LjmhFWU1W026z8bVLj8Qj/9YtxoOROLeOz9z5YP/bV1Sey
	 pp55kbRIKf/aeBmCwsef15nP1C/ycBif+JA3Oi2r+KoTTcunk++OM790oz0J04bO5JPYy
	 5jEqIJGxSwcx7ru58KLBYEE/SoDvmI3k44Mg3qwTx8dym2V+Ki91GGv4N2ECYcUxrOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JfH1I/Y+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D771C606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 23:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfH1I/Y+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B038C1F0156B;
	Fri, 11 Dec 2026 23:44:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797032656;
	bh=5zGLw7o0eRHMQ37H2rkiIz15DEdbkhtsKinUUT2G4Rg=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=JfH1I/Y+xfg2ylKiuSGZgm2fUGm0nsGQLP8InjAAXvF3Ekob54nl+5xByPF9Whsn5
	 bLMQJeC0T7Zq8GNOVW8jEjWq8jfabtOalyZPz4Vh+bqLXfBOnWan5c42+w3E8JZ7pR
	 18h5mTchP5OizM9ixBuVruQmJcfOusuxmiQPJ2UTvRaDn/WHqcybv9O0QHvyEiBmsb
	 lj/iwcyq6T2KXoZKJLjBzQPUtlncdUHF27YJ+ml34ZrZnFSJw8ucp/R0VzzLysK8U7
	 rOb1TV2agOJ/bwdlsgddeP+j+qTaBiSTCuxKCZS3dnn9IfiFF+5ke4YirspICCpqMU
	 msqcX51ZiVSNA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 992953808236;
	Fri, 11 Dec 2026 23:44:16 +0000 (UTC)
Subject: Re: [git pull] drm fixes for 7.4-rc7
From: pr-tracker-bot@kernel.org
In-Reply-To: <CAPM=9tx4sHob9bXoguoALmxSCP9qAeMQbRwpcd_KZsf0MVXdOw@mail.gmail.com>
References: <CAPM=9tx4sHob9bXoguoALmxSCP9qAeMQbRwpcd_KZsf0MVXdOw@mail.gmail.com>
X-PR-Tracked-List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
X-PR-Tracked-Message-Id: <CAPM=9tx4sHob9bXoguoALmxSCP9qAeMQbRwpcd_KZsf0MVXdOw@mail.gmail.com>
X-PR-Tracked-Remote: https://gitlab.freedesktop.org/drm/kernel.git tags/drm-fixes-2026-12-12
X-PR-Tracked-Commit-Id: 4f7ab90b08577a26e6b31ba4e1786b3afd7bb81c
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: a032b88320b592c08c10bd19ef08e08e811161f2
Message-Id: <179703265515.1020268.8069719405948404396.pr-tracker-bot@kernel.org>
Date: Fri, 11 Dec 2026 23:44:15 +0000
To: Dave Airlie <airlied@gmail.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Sima Vetter <sima@ffwll.ch>, dri-devel <dri-devel@lists.freedesktop.org>, LKML <linux-kernel@vger.kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sat, 12 Dec 2026 08:30:47 +1000:

> https://gitlab.freedesktop.org/drm/kernel.git tags/drm-fixes-2026-12-12

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/a032b88320b592c08c10bd19ef08e08e811161f2

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
