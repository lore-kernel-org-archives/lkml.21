Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393611;
	b=X9fKZ29jR+9xZbt7/b3l8aV/a1tX4scTc3Mj8xISXx5RlXLwIk0UuWvmrDKUHykzYFYR
	 ZM04Gb729WEEFe5FXCWC6sUKB+Sczr7OjRa74WK7OwZEYCNT20f26y5kkf94OVEnD2At0
	 gHq3LeEYAlmLOSB9rf02uKq+O5WviSV7ZT1FIqwKxZw7ZEItb/87meyvtwUdAkeNZf4El
	 9fZkwgMAp8PNN5QRYXHd5AI4Rcv9agomlbVPcBdRLcbF/gOiTPIOZPXvotJ8J9DpRfqBR
	 vs9gX7DC4ODsRacthql80vpw7CChH8mTvRsjg+NkFyMtiklkXihMouBz90zvt3nNJGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393611;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=9PsjlFdUXQIoZTbgB1ZfYXNWUjR3mNGX/vQ3s215W48=;
	b=l6TnCTbPeO3Qv/wv+J90jf9eEroMv56GzPpBNhu77K6P3qd2V5Z50WtBkppw9g0/6kSs
	 0pnSu9Ms58jkUArSkUQe0ZdeFPdoYK3vzl1uYPcbaOJSETLyVPGMlIrfkWxsiEmCsEEUE
	 NjHpgAsWYdGlR0Re7XmOfZ193poFGwrZwk8GXml67d3+jFLXkmmJVaoFvxVt0m3OEHjnA
	 99x58uDyvOB9Y8ixUgsUqULb6gZFe7z0SGL8i4uMPk5oalhDr7VMNoiuTzRwtKIP7F3lI
	 5y9KhRPwYfD29JIq13ofzPpkO0/6uujOISGnGz5XbBjtCcK/v3K6r/2F4Ho6mHrIN4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Rp/boHdF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87224606A327;
	Wed, 16 Dec 2026 04:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rp/boHdF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 625881F01566;
	Wed, 16 Dec 2026 04:00:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797393611;
	bh=9PsjlFdUXQIoZTbgB1ZfYXNWUjR3mNGX/vQ3s215W48=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Rp/boHdFQRuyd3XcUQmtKI+yakTzvEzXiPG+00SXC7x9jshMLv7hUSbORyUw4Yn8e
	 5CqgaMw/16Por7b+U6B4rdbVLqY7lRgrqlf3AiDYiKnvdmi1ANtKM98V1EM0OT4TsK
	 lKfBiDQC/4bzczMiqICF4AkgaUa7dbpjPA1fWixgyOi/SkYPC5COPFcgTv+chIfwZ9
	 FQenJhhpKA96uOItVymTM4G/MirDsqvm0BD/9NUZXn8W5CbVD9T6EXGGZ3zjpUEYjm
	 wwRWpueesH4TlZ/gZ9jJmlSs0srbHHOVcLqYnWK7ubh9RKdIgzZtqyrAGANZnW6ftj
	 dNM7vva6wORDw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59A37392ED48;
	Wed, 16 Dec 2026 04:00:11 +0000 (UTC)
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
Subject: Re: [PATCH net] net/sched: taprio: fix race between taprio_change()
 and
 advance_sched()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179739360989.846116.6393640053153460892.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 04:00:09 +0000
References: <20261211120117.1091586-1-krystianmkaniewski@gmail.com>
In-Reply-To: <20261211120117.1091586-1-krystianmkaniewski@gmail.com>
To: Krystian Kaniewski <krystianmkaniewski@gmail.com>
Cc: vinicius.gomes@intel.com, jhs@mojatatu.com, jiri@resnulli.us,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 11 Dec 2026 13:01:17 +0100 you wrote:
> advance_sched() picks the next entry under q->current_entry_lock, but
> writes the new expiry with hrtimer_set_expires() only after it has
> dropped the lock. taprio_change() calls taprio_start_sched() under the
> same lock, so on another CPU it can run before the callback takes the
> lock or after the callback drops it, until the expiry is written.
> taprio_start_sched() then reads the expiry that has just fired and
> queues the timer with it, in the past.
> 
> [...]

Here is the summary with links:
  - [net] net/sched: taprio: fix race between taprio_change() and advance_sched()
    https://git.kernel.org/netdev/net/c/1bb44bc0dbf2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


