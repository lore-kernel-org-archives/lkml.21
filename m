Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935452;
	b=0WdwJkO1ai1SUeCz7niOgrgZBq02vlmN9qruRlXHSQUgJdSQIRjGtn+Y6PeXe3t5TGbS
	 BAr0vcU2MOpymJ27kqieAq+gUjULs2rOGKpF884BRFnPcbNpVHM0erwR+WDxb4GzUlxo7
	 vlC1gP6Mnyz7gVpbd55DoHmUH96PrXA3mFuzhq9C4jD3V+Ix/uLc9XR8A8yKoGJ9vmvPD
	 RL3dMZenG9JMEuOpD7cd5RmNrrP3zJbs/HHxuSImjExTNWz+9aTftFyARk1BJ9UDNQbvZ
	 wqKYqxG58qybP637pc0EqefnKzMb7ak+35Kb2TsSa5s3YyfiT13ptX522/l4GB7d9iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935452;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=fm69JxW99pXoX81i6I+amvogzzETuF82809h2Do24jQ=;
	b=cZpYKt4s78CgOnM4txGeD5omgLKNVQvPSiqtkK3f+jZm/dE4S+ecfySg8DtzZReh5T8R
	 nCUZzGWyrjrIWUPg54yYeAPCeEV8W8Ef6DzW/r4ZTzcfKz7TRC5ZSCn8rczcb7PNJMQ8t
	 fT/ZQZM7QKIWq7cTdnV4LelmdfGIL6MmPtjyQJ0H8EOusCNA3EUqKha+lypqHGXdIvxXG
	 VP6PdNk1CStHAiupbWXOmkDPQxpF39fkHDzpdISQXOUNZ6R3PkBtrIJi5SCAJ8OntgF99
	 c/Jz1C53JINsDzqDtoOGbO0tYEIgKSAdvFfVvjFA5OjS0fOjJNCSiniWX5pIi6TE1EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHkkBXzT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A754606A31A;
	Thu, 10 Dec 2026 20:44:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHkkBXzT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 250771F0092B;
	Thu, 10 Dec 2026 20:44:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935452;
	bh=fm69JxW99pXoX81i6I+amvogzzETuF82809h2Do24jQ=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=MHkkBXzTHEsvKgeaxwboZFoq1K8MbXUbK8F2w07eLhV3hP53e5+9aveD9BWFTufCL
	 lytaY9YKaITa7PnTTHhut8wEn2cg/yPbGqWrM5JoGLBPgdxIedKJ5GEBKjzw2kasKG
	 vfNEYfqrSMaFRY0zPQn7qLQJvT0R5i4gQo2EkaLHqnXzXcFMfMyj0gT0EkJ0qVT7B3
	 kBGYNko5w0NYcS8wPCaACSp4P8RtjhWtiByzeSAs5IWA6V3dxo10PURncYLNdEPxoI
	 YwKX3HJyRPBTnpRoHZJLXXd5yl9/bBrutM0VO1C5l2UZbb/qVy36yjOLoy2n86vrcB
	 w23Xl6RtJcNzA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA4B3805CC5;
	Thu, 10 Dec 2026 20:44:12 +0000 (UTC)
Subject: Re: [GIT PULL] Networking for v7.4-rc7
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261210171004.398898-1-pabeni@redhat.com>
References: <20261210171004.398898-1-pabeni@redhat.com>
X-PR-Tracked-List-Id: <netdev.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261210171004.398898-1-pabeni@redhat.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net.git tags/net-7.4-rc7
X-PR-Tracked-Commit-Id: 08d0d57c8b4e3bb880f959d2ef94c67d4cce8a40
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 7da4f133091d83bfe59d83ba2f82a313e3713bfd
Message-Id: <179693545068.3858542.5570985666725399873.pr-tracker-bot@kernel.org>
Date: Thu, 10 Dec 2026 20:44:10 +0000
To: Paolo Abeni <pabeni@redhat.com>
Cc: torvalds@linux-foundation.org, kuba@kernel.org, davem@davemloft.net, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Thu, 10 Dec 2026 18:10:04 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net.git tags/net-7.4-rc7

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/7da4f133091d83bfe59d83ba2f82a313e3713bfd

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
