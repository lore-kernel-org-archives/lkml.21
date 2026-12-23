Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985822;
	b=iQC6bTQpu9Qt2BXN7PA8O51KkDMz98itKoKfRmMIfRD58nHWx7TWuB5wlOdj5ArQqwC5
	 t8AeOPDvop54fVdfpdRVusfgqri2rjgpuowcLvBAb6nZMzfuhl4GYONX1dLYAl1+QNtLq
	 YxpVET6L1BKZ4U48cqs+li1oKQGe75DjVNQfguKvF2oVE2vxER0C5nADt0o/mHJIpzyZP
	 r+OGpUnA77UsGflsFawNKMTKQNLn8aPMkYrCVjSWsMSNJdd2G6s7JaykbbyfT63XChFhK
	 YPl0nLn8LcDvfFQtYUi1qn5kOgMZAexwwrYw0w0vBC86spjIEr/5CiZEXnMEHVopYyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985822;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=mDu6z8/WZTDfM9A2792nPO+x3vm/D3xRBTnhmylrM/s=;
	b=czDc8qFel/M9wlDaTL2nxTi+v3LG6bWomqH5PqrIQb6FxY+D+c2iCb0SyjSRuBwQlmQ1
	 QCji6OJ+JTDh3iLrH+oyOzdGX4Aphn/FSrgjJnLk3Un69YpkaH+rmDS3GtLQ5k5w22lKz
	 GfO3K+lB6zwhrRucsup9maQIrdtJEs4N+ar8Db+j2yFnjdBO6ZRNN0CVcrZMZ/nQSZITA
	 mC5gAizh2jRIaJfgZIuGptEL4glVvy+5RSZ11teylYZBikosVu6kyxHVYWeRzyY3SwbWJ
	 IMGIlFwD+3+HjFJ1CAx3tIjQ+WPFBHl2ZJUUTdq2dcchpOVoHo/I0VRhTKL4qYje/2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bG79hngd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D361606A31A;
	Wed, 23 Dec 2026 00:30:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bG79hngd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 790061F000DE;
	Wed, 23 Dec 2026 00:30:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797985822;
	bh=mDu6z8/WZTDfM9A2792nPO+x3vm/D3xRBTnhmylrM/s=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=bG79hngdenLB1vD/+8Rp3h4HxMNvLn1dWDHrFUW2rkU3zIvevRpubISElxzuyRxIi
	 ibdbVriF4BDMcUYrLhkV+u7Wagsj0EzKIWLbjcaup4JdSYudmIE5G/aPtK/IjxrY8U
	 C3w/m0GBNHGCzRSVbW43/FT/zleQ53Jf7N3uFbTGOJMjFYBbEDvqIrkLa2OJaJcIUD
	 5+qrFB6+FW26VlgamXDzNTKaBzDZWdLOWpnwYyVA1x4uOjEiQQEi5l3XThR65P7E7/
	 +8+uuPAUBQKW+0ZA1slK5dfWs6sQjryqXxfNGdJd06jeYTTlLIE1Ew3atw5hVZKimD
	 t1oD8nf64hbHQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FCA83808236;
	Wed, 23 Dec 2026 00:30:22 +0000 (UTC)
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
Subject: Re: [PATCH net] ethtool: rss: don't pass an indirection table when
 its
 size is 0
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179798582099.1371170.15346849931174543308.git-patchwork-notify@kernel.org>
Date: Wed, 23 Dec 2026 00:30:20 +0000
References: <179770262673.4150581.7324228060533641863@gmail.com>
In-Reply-To: <179770262673.4150581.7324228060533641863@gmail.com>
To: Kaixuan Li <kaixuanli0131@gmail.com>
Cc: andrew@lunn.ch, kuba@kernel.org, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, horms@kernel.org, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sun, 20 Dec 2026 01:50:26 +0800 you wrote:
> Since commit 78ccf1a70c63 ("ethtool: rss: fix hkey leak when indir_size
> is 0"), rss_get_data_alloc() stores the base of its allocation in
> data->indir_table even when the device reports an indirection table size
> of 0, and rss_prepare_get() passes that pointer to the driver as
> rxfh.indir. The ioctl path only sets rxfh.indir when there is a table to
> fill, and drivers rely on that: they only check rxfh->indir before
> writing their full table. These drivers can report a size of 0:
> 
> [...]

Here is the summary with links:
  - [net] ethtool: rss: don't pass an indirection table when its size is 0
    https://git.kernel.org/netdev/net/c/3b85d4f00ff1

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


