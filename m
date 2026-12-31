Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798748685;
	b=FYt58g1JZd0OwyN4hehRXDXLAGiT3EoefLQhsn5ArPDh0SpvbLqoca8WBfD9XREiNcbY
	 emvgCidjzpe6AAs7Feby3Et5Kx7uGAdMJeKhTqHkQLWdoVzgJaRNXHnBXI3eJ55vtKYMS
	 VziN+eu1Qd/+ArEJdZ0uDn4+3RmaOwPfdE6/sM98pvkuZXWNQUgrfgtmvZ4hKspK17cX1
	 LjYsrtGoidY0uYy/SHjNVa0ayR2ASsOyPc6jBeU9UJUCR/vYITReDF6EuurLVvJxpRp53
	 OluEN2wz1zQl25whSmokJk6pqu7RHfIlBptFKh4KRnyo+xsiRT2jUNfPzIndJ2F5QyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798748685;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=f2vxufiJCciVYEnlTaB4bVYXqr8DSBre4DK9nvmOwoU=;
	b=naM027OymCLFzEvRtCDM4M0KWiU7eUR8UtrM//M/1d7b8hBibotrxTWT4Az+BS2dGqRa
	 LOLPRkfjiRFpRfNOrZNOpojFgd+GyuhU9l6eZ3x2pH3XVTPZeda1EE+4d52avC+pH1Ex1
	 Qr4fOXS7gCegAyOesWBys7LyjlU3elsQiK9S/UBTj4WzqZOX3eoR7yyzLxXJ01UGm7xt2
	 m6kLmPadwwDsNkVNYztvrMMnNNQfMHlSka18cqOiIy5gnyCCau/ylHA6ygWsu0hDD73Vy
	 Sbb/9gC22wxn3ZQCNwAV35wCQC4lRdMB60mW8eLZTxw4MBji0nJwMzZkiNqiVKToIHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ITRYLetH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6598A606A684;
	Thu, 31 Dec 2026 20:24:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ITRYLetH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4253C1F000C4;
	Thu, 31 Dec 2026 20:24:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798748685;
	bh=f2vxufiJCciVYEnlTaB4bVYXqr8DSBre4DK9nvmOwoU=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=ITRYLetHsZOJWqTbqVs1KjWoa5TwIqgGuYks1PeRGY2jYY9gm98zpJuMRjfh+F6/1
	 rlR86Fk40hhcFKJPEfbL4+IddBFVhX93VVeMN5QTeBTl14KzQNz6L5s1w5UmYCeWCC
	 UTcwYXKvzthkuYw6gyq5WcxuNprGD2lxdtX8XoEpS2JE505dMIuKIOfj1JYOm8sINi
	 jktyiqhd/ICinR85VVsZyHN51Pt5z0JVGA4gquniiG7dtqRlAZSQTmqQfUAyepeH8P
	 JvV5DOoBTbnpsY0+JDN+ejN5ulkpBfeeMTx8MG/8xd5nJ2gfFV5j0A3gfWEjWzFABp
	 WofmPj4mBxCtQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3CF42380820F;
	Thu, 31 Dec 2026 20:24:45 +0000 (UTC)
Subject: Re: [GIT PULL] Networking for v7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261231195740.302096-1-kuba@kernel.org>
References: <20261231195740.302096-1-kuba@kernel.org>
X-PR-Tracked-List-Id: <netdev.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261231195740.302096-1-kuba@kernel.org>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net.git tags/net-7.5-rc1
X-PR-Tracked-Commit-Id: 8666f51d72f4bd0908994ab12eb4d3e011b8f480
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 60033c8dd82da88b3dc7bfdd0895dfcea7017078
Message-Id: <179874868394.4172569.3429444948222293188.pr-tracker-bot@kernel.org>
Date: Thu, 31 Dec 2026 20:24:43 +0000
To: Jakub Kicinski <kuba@kernel.org>
Cc: torvalds@linux-foundation.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Thu, 31 Dec 2026 11:57:40 -0800:

> git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net.git tags/net-7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/60033c8dd82da88b3dc7bfdd0895dfcea7017078

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
