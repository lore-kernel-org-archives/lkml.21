Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798054963;
	b=TEzxspZiXHWlCUhDnX2af3ZeEhnr0ysTnTecHZjh+rzXI7E265at2EuT0KgXf0e/FK60
	 66mi2C5MLKn8Eb9/qhrahrXxR0LR/sx8pu6lSHmOsd+OZVSmplg361ko8kytZ618gaOq8
	 tW0ZrcERoahv5bCUGrUap8VvpxuuaGDl9czqdGV7J8el4npnPtjXQa9ehxSqiJ41SfAql
	 psGbypQ0mA70Y7nj2LqF2QV4U9rv16Ws+YR6RGfWXlLf4HEpODMW07NGPxAK4u9cU6OjK
	 6pjNZ0t/cxkY+voUECeQRPYaG/T0Vc944QeTt36gQOdVy0yzYVIkFK4VAhIF1b6mfvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798054963;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=J1DxS8FZ+cz22OuNTkoHDr5W97fVUC8sDpF98qLIgsI=;
	b=B5HpSbPD6cBBDos87LSgng7wgNSIsNGuuZ5/cL3SXxCnzqWc3kn3vI40e5BPa1HddtO5
	 Y/wSRVM97zrE39imlrnIXBT5LD4yOowGp1x2K31dSh2g19nm5nIJJGfrnyCtt/C0jk4mf
	 TkMAXdy/M4F0K0se0eN1xJaS3KHb2TrUsbQoL7JGfl2sJoA1tPVYWBO7X3JYWF8BncDpT
	 i38rH0eoWqm56GzguSYrNVEgBsQ7GGTLItYCS+kgVVzLsvYFF3Z891MKPEM9nhLk3s1qI
	 NiP+3sTOgD1NhCTHeLrjO5zuRxRFgs8VDuzVNJMvsfhhum6lYMdOa64Uqjmg7NCcPzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VRnrosNF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C822F606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 19:42:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VRnrosNF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F0DE1F000D9;
	Wed, 23 Dec 2026 19:42:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798054963;
	bh=J1DxS8FZ+cz22OuNTkoHDr5W97fVUC8sDpF98qLIgsI=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=VRnrosNFKXGekMw5ZBbbSDCJAhLILCJHtX1JNqyXpZPr7TH1+2uBkUfLN6OWn4kij
	 QsyuGYeq9Z/1v3f9qkCdI8j34EaFSTtoUSJXvvcaBNBEJgj97TwEPpzT3pMgS7cGe2
	 fD1DKKIZVF9E8fk/gxVyrmrFgq6kbP6NTsw/HPaC753f8YKMP0+wnNWuXEpk3HlGaO
	 54W3pbToHSnvhrXfM92QjcAZkYE38vk2qSPTXogbIOnTX3G719P0+UV44qp/M1JbMg
	 Wn9+uGThvVVT/ceMuokixGWxiQrt1ltL/0cvwoStCXwWt6D4CWGOwj+cQRyrRjjEg5
	 ySwZDNcf4wZ/w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 723013808236;
	Wed, 23 Dec 2026 19:42:43 +0000 (UTC)
Subject: Re: [GIT PULL] bitmap fixes for v7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <aymfuHr9B1lOK0if@yury>
References: <aymfuHr9B1lOK0if@yury>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <aymfuHr9B1lOK0if@yury>
X-PR-Tracked-Remote: https://github.com/norov/linux.git tags/bitmap-for-v7.5-rc1
X-PR-Tracked-Commit-Id: 4b343d44a4770125255ba99812343bc7e0f39175
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 103daf9008a7d0305926ec546f75a40b5052378a
Message-Id: <179805496203.1912100.6995932716501779441.pr-tracker-bot@kernel.org>
Date: Wed, 23 Dec 2026 19:42:42 +0000
To: Yury Norov <ynorov@nvidia.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, Yury Norov <yury.norov@gmail.com>, Masaharu Noguchi <nogunix@gmail.com>, Arnav Kapoor <kapoorarnav43@gmail.com>, Tzu-Ching Yang <shingekinocore@gmail.com>, Hungyu Lin <dennylin0707@gmail.com>, ynorov@nvidia.com
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 17:05:19 -0500:

> https://github.com/norov/linux.git tags/bitmap-for-v7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/103daf9008a7d0305926ec546f75a40b5052378a

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
