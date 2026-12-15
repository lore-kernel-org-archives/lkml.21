Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301216;
	b=LTPPdc69VCtDHNzyD/Y4oE+Cw0AMqcbpuAbEiwBejL3d/MewChExm3dGCZTwAJEpQVha
	 Jg53GZL3jgDAf4ZN7qnhZXMZxgSperS65sU5oKn//v/3tasRrPtermufw+goCtE1T68aD
	 17N0gfVKsIKcsB8X9FpK60KxXyz9uMAi0CXF7OuUBSHqSg+1VezIG6+x2/OzLxB66ZCkR
	 vp7kWF6tK2PBb+11mbUCrZRZK8YiseKkQBt8Pev7lI1dKICab2FW+OIGvwfZEwJb814kT
	 CK0wiLVgxqfH8S3XCZirh5Z+UuiVsoqiITqcSLLqJSZGjg6bxHZs6yepaEOGdvS4J2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301216;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=V4LDTHVUCv5XzBj9vpT7XaBWvLmyQ2s4+4mF2rrAzZk=;
	b=S3HGDom/YbX+zAuOOLxzhORDQ9ih6o4crSPyk45q510IVTGffP/IjRE6xeuSyUqrkD6V
	 ZlGwXvq61xg+3kM+Wqad5Q9/4ZakYK8TW9Ox1saPgYseRU7N598ofIn/2bGERT2v4idv0
	 HArMq/L7hGvn51v5UrPBgkji1yxS3JqM18RRcWxWkpNxpF/kpi3Woyu7p4b22LmTGbbsZ
	 Tsn7KqB9qgZeQx+NjvFJ6F9RqtZkkH22tyTKoDT5ELUJ47SkUKAz95i6neO5jK8VGftaC
	 WjOeDOGOv+XxVYZXPSX1/GJ1acR3gvF2veqHHbGFf5eMXJBlVXGv+YOiTEMafbwb9/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=McAD43zr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54D7C606A326;
	Tue, 15 Dec 2026 02:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=McAD43zr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DECD71F01566;
	Tue, 15 Dec 2026 02:20:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797301215;
	bh=V4LDTHVUCv5XzBj9vpT7XaBWvLmyQ2s4+4mF2rrAzZk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=McAD43zrk+LsTcpWqmRROPRVdKpO/up67a6Ji8nKtMQq5gPscEna0xxivcxqu0kiV
	 587yl09BmTd0XdJg8CEi2/oWMRMW/rN5eHj5PO55dGqujcRlUNxP1/92KLk0E7Fqvo
	 bSlmTWLp8E2KeBFyd+aV9BMECaDATbep8XDwxzwC36tvqEloo8Qbslq19xF4WAyY78
	 m6e2VBVTf9y6CF/hwqSdp5vPJ7CHiO3sjE8iBXQD1DXUjP57LorQj+ZuG9NkThdVXa
	 NpgfV0Cie5oNavsjn4zsveT48tHPwqoKjeS5YhR4pf0zpc4Sjqg6qmhjxDRApYnP7r
	 T6w0zSYNXdEYA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C923805DAD;
	Tue, 15 Dec 2026 02:20:15 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next v2 0/2] ipmr,
 ip6mr: Take mrt_lock when filling the output list of a new MFC entry
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179730121439.3801267.17505970809507431874.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 02:20:14 +0000
References: <20261208181849.4155628-1-praneethb2002@gmail.com>
In-Reply-To: <20261208181849.4155628-1-praneethb2002@gmail.com>
To: Praneeth Balasubramanian <praneethb2002@gmail.com>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 kuniyu@google.com, netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue,  8 Dec 2026 10:18:47 -0800 you wrote:
> ipmr_update_thresholds() and ip6mr_update_thresholds() read the VIF/MIF
> table and are documented to run under mrt_lock. Both MFC add functions
> take the lock for an existing entry but not for a new one. This series
> takes it for a new entry too.
> 
> This is a consistency change, not a fix. The MFC paths no longer hold
> RTNL, so the table can change while a new entry is filled. But an MFC
> entry can already point to a deleted or reused VIF/MIF index with the
> lock held, as Ido Schimmel pointed out on v1.
> 
> [...]

Here is the summary with links:
  - [net-next,v2,1/2] ipmr: Take mrt_lock when filling the output list of a new MFC entry
    https://git.kernel.org/netdev/net-next/c/20daf4bd0353
  - [net-next,v2,2/2] ip6mr: Take mrt_lock when filling the output list of a new MFC entry
    https://git.kernel.org/netdev/net-next/c/ad1391df5ef1

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


