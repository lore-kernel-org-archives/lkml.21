Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543609;
	b=ZgV4+gd+FjtevLXrWtRfkd/MWWZkWQeFpyY0CPclptzZwmEUr5AXN/1Np6hR1c9UB2HE
	 cFshe1EulDigy1p30+zVE8NkdXmEoJeFr7MTRo3/YcpQNFHvOybQYah5qyCiIWW0Im6BO
	 x1Bp1xbY8qiiiA4HGy0dDrtgdHWbr8A9vh4Ip6rILM1lHU9COMF9/d30fwfxtnUvN/a+Y
	 VQPwunuAwk2ncD4gSj4nDqCxua/Lin7+Bq7+Z98ZGu9pUg7B/KqZjbg/gjbzqtiAGvFsU
	 IOryggWY/UVTQ7HFklQp8EIAVHiAqfAzB0OGd53gRYTtiObAVbNNUNMSoAfxBEUG4pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543609;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=2ls6yML97CcBl8Bk5TQUUv0WoWUkAFhYJWbTI/ivcW8=;
	b=sDRlyOGKqS9mUs2sQJ/l9ymCISblocNdIfl74OlZkTZxkGVpwIsMPFYv+N/fnTJTJBDt
	 4uysfqGZYTIA1FsGGcZSKF2659M0mr+Cr3dLXcKhB0Ip0HwSnmfWGL8nhugVeTQU84CyL
	 GffYcCjQoIr14i9Zli3K817nAarcJyrqA6DAXrmSJrawXbUTy6E5J67dzK0+8iwCzHO9W
	 sZEjtq0quKY1NltDIf5eLfWLUeSdcDfO0iWjgZLYA4/jI5n/ykOBEeUNntoIwjlLwdQUH
	 1VL5M15uF7SMW4UTIuiI98z86ZlghcHibY9jkb4PLRdmeSvg1Lr9unrdGuq7wbYZPKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bkVUZ95f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E23E3606A323;
	Thu, 17 Dec 2026 21:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bkVUZ95f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 793741F000D9;
	Thu, 17 Dec 2026 21:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797543608;
	bh=2ls6yML97CcBl8Bk5TQUUv0WoWUkAFhYJWbTI/ivcW8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=bkVUZ95f86jxIW5Ke8aLaLg4dq/sXjMoUxbIEvTEYUvGk9/OIY3NyC6D/6xNEbGEe
	 DPwETLfh2Mz40+sZhGyv0hKerXfF4VoPvcnymDeMoNp3sOhyD2o/DImzAH+XDhfZHQ
	 aRVVj9ydOdPp+3N6AMctiFd3NgbiYT4BkBEypHZDXEnB2GWnXdqFRWE7s93cruy+rC
	 XulWxFVzoNe+PdpmYCOxwhOkQFGc+tPHYvRh5pKKT6XVIIuhRfLloer53+4YraNq6M
	 oBx92bzShMHftqK7kdSEjvaWKaG6x8kP2AqpxfHJvS2XH/KRqJ+NrdriX3iysdi2n+
	 DExIK4tazxIsg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FC0D380823D;
	Thu, 17 Dec 2026 21:40:08 +0000 (UTC)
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
Subject: Re: [PATCH net] ptp: Create debugfs root before registering posix
 clock
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179754360699.728182.11862120623239296855.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 21:40:06 +0000
References: <20261213150736.1791-1-kerem300yt@gmail.com>
In-Reply-To: <20261213150736.1791-1-kerem300yt@gmail.com>
To: Kerem KIRMACI <kerem300yt@gmail.com>
Cc: richardcochran@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun, 13 Dec 2026 18:07:36 +0300 you wrote:
> ptp_clock_register() creates ptp->debugfs_root only after
> posix_clock_register() returns. Because posix_clock_register() exposes
> the character device via cdev_device_add() before returning, userspace
> can open /dev/ptpN before ptp->debugfs_root is initialized.
> 
> When that race happens, ptp_open() reads a NULL (or concurrently written)
> ptp->debugfs_root and creates the per-reader debugfs directory directly
> at the top level of debugfs instead of under /sys/kernel/debug/ptpN/.
> 
> [...]

Here is the summary with links:
  - [net] ptp: Create debugfs root before registering posix clock
    https://git.kernel.org/netdev/net-next/c/a696fc13c03a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


