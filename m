Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179224;
	b=gMUSLY0qsht5yma5CunO+tH5BwvYDLW4kCGgZpRmLrnCMqTKISMQTiir5lB7ONeEhISw
	 8ir98q43bv8vDjM+cK1jU7c+W6B1k80vUSD8/iKBqg74ApTwpurIa1hb8YAWmEOaj/H0O
	 O7lQVf/n9gm0mzuCMdVJNq2EkK9Gs62Cn7JuCXl/5yaKuNzbMnRe5SsVmJVaCyht8bRUC
	 hVjjVyLDZbdhb2m8DzGSGjUiq0vYLdlMj/xE5qIgiw40FO5+JhGdLbagnOw/tEYgJGyT9
	 SFT6qrWzq5+TGyJz53hJxnaWBnGyw+OwivtRtuKoa30+NBky2wpFOaC48iO3SC3xFJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179224;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=QrPM+brB0fOSEp3qdKyR0O4i3AZiohpJ9esY9MGc4yc=;
	b=SY7vSNRfwM6TgXBCv/t6BbdKGGGE9EVgRNJTEk2+hHQODk0DWNkHnEcIGtOp4sRRbJ0s
	 YjVWG50XNasYasSm9uLLe0Q9tUDeg1WXl7YB+WmLl/jSt8JT6Zv0X6DsILC7tbeIaJkDp
	 Szp0QCJPKFC8oMXTvq7Fange7BngaYEuODj9EUaqy7BYxhgYklwofi1Jbbocf8A4Olo0U
	 hRpeJTVKHCp9tV+mXTP8pnlpWUoYVEHss4ERhJYqQ9yyIrWHHvGfy7iWI6YJCpJE7w5M3
	 Bn9gumnUftNM8Qzha5doa69zRc1AeR57urZHqBrn/jsVWnhqxjrYrA9R1hMPMK0ipew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NSPxzftD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96B8E606C3F8;
	Wed,  2 Dec 2026 02:40:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NSPxzftD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B891A1F0089F;
	Wed,  2 Dec 2026 02:40:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796179223;
	bh=QrPM+brB0fOSEp3qdKyR0O4i3AZiohpJ9esY9MGc4yc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=NSPxzftDaIlEby5FFed6QDA5ailbOb3iGvoFdGPniq7LOxZmYvgttHof954KGkuaR
	 4CG6bqZsmSwlMWbhwxOyZT4PJwJI29acXW7XP5ehYtobi2ZJu1jx7CplVNswO2VBkI
	 igdqX0CApYotJA5B5g2adwwYUbOh95bOK8jI/07CSRSM7ZQbu8Qxr94SgoFjezqdmI
	 bXMB7b8eV3OkxBZJ/mqj/H5Mi8ijZS7+a0BAFSeF94q34rfL8GWZsGoDGDETCjmWom
	 3tAgwnCx59mQNQVs6sXfsPt1O6+3S3odehJkgJ3KCyZdBk1kyD0tyfnFmNJoRQrjva
	 /LBFLfV66URMg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE77A380821E;
	Wed,  2 Dec 2026 02:40:23 +0000 (UTC)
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
Subject: Re: [PATCH net v2] dpll: zl3073x: do not block DPLL callbacks while
 PTP
 ops wait
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179617922225.1132066.13737716462255582317.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 02:40:22 +0000
References: <20261125154245.205758-1-ivecera@redhat.com>
In-Reply-To: <20261125154245.205758-1-ivecera@redhat.com>
To: Ivan Vecera <ivecera@redhat.com>
Cc: netdev@vger.kernel.org, min.li@microchip.com, vadim.fedorenko@linux.dev,
 arkadiusz.kubalewski@intel.com, jiri@resnulli.us, richardcochran@gmail.com,
 poros@redhat.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 25 Nov 2026 16:42:45 +0100 you wrote:
> The PTP clock operations hold the channel lock while they wait for the
> device: up to 1 s for a pending ToD write to be applied on the next
> 1 Hz edge, up to 1 s for a previous TIE write and up to 3 s for a
> previous output phase step. The DPLL callbacks and the periodic state
> check of the channel take the same lock, so they wait as well. The DPLL
> callbacks wait under the global dpll_lock, which stalls the requests
> for all DPLL devices in the system.
> 
> [...]

Here is the summary with links:
  - [net,v2] dpll: zl3073x: do not block DPLL callbacks while PTP ops wait
    https://git.kernel.org/netdev/net/c/096aa013a275

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


