Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235606;
	b=R4RqY9Sw6ok7MXiVG+bdd3mTYka7rATemXibrDL+2FM4m5MkovZqUQMU1mxX2av6f4WJ
	 IQnkhjRVtpOcvKtNItoQ4un72NnfJmWtfstRJGUjcy9EMBrDGif8RHS343LodcU/j9KEw
	 775kBq1v0IUzS1g9+HRN+tLssb7bOhVkeO7Dp9d6HL0HpveT8J0AebPkVpb06jpP1st5U
	 U3xqD+2rLpCtDAcnd1zNJPmKLLEPDFLQmN3lyJyFYKP04ItpG6GLGUVmBXtgNaQuXde54
	 yyPkBowZJE2lUw42NopUL/LptguKOjyLc+9kk26QORq2o7jTdDi/CUZPjpnIeG4zFJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235606;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ujAS+9tWUfev9ULs8FODNXZLC00UbStqiVwRrqw5vs8=;
	b=rJDhxY6E6kFHJDo6FX/IdpPqXF3xyhvMfDN5amd7hS+lek96N4JuKNSfFUlikYyD2Jdx
	 abmlgntMdn/Vs6y/mAxD0IC3trIdZjKn/ftEzSNwuoWoJ+BtoD0gy5pzImfQ8MQG8Ztz8
	 H8tf0oTJA/cednj37VCidWOmxC9kMUU4IWrJ2OwuY60TTqtPqm6pxR2Wdfi+PtgCvz/y3
	 zS8Fo9owuFU2HdHl/GZlLUh+m9Rd9yHteTnb0EtOvR/kI24hIg9qOkOGi+I1Cr548Smg2
	 OFJQcGBRa+I2TMMTE+djcCWJmkBhxa8gI6QnSifhUZt4BTrm3DL1e/Qx8NLiLQobfSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPlYO1B0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A38606A322;
	Wed,  2 Dec 2026 18:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPlYO1B0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C6391F00893;
	Wed,  2 Dec 2026 18:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796235606;
	bh=ujAS+9tWUfev9ULs8FODNXZLC00UbStqiVwRrqw5vs8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=kPlYO1B0o8oylaF/ro95jFDphIvxfgRdsnXU/Cs0/Cy76P6l1AtTcLqPMLHN093rL
	 71rIKa9d9CO0rnjoZcW3KaenhaUK//2bX4t+O9mfOU7vVLBV8ae+vvzXEUFNoGvoM2
	 2obibYap33WkZE2lwLHd67pZXjvuMbQAuPw5IEp3bbYnDS3hRf9ancbZHa+S/NPio7
	 g3EbZpHHXwv+P5cmQczYyeFzkUjWYTQXGENyeWavBta0i/XQKpKZ04mRXiU7jYkP7W
	 WSQi6/vxCt/Eq45loXc5RSaSvNSwQXjW3wyL5vr9WV8feIs1D08cxxRfXMhwp9RWp9
	 bbvpOKDyD1ZNA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 347433808236;
	Wed,  2 Dec 2026 18:20:06 +0000 (UTC)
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
Subject: Re: [PATCH net] tools: ynl: reject missing regen path argument
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179623560500.2114100.11152965995839062782.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 18:20:05 +0000
References: <20261125070354.18200-1-zhiqizhangg@gmail.com>
In-Reply-To: <20261125070354.18200-1-zhiqizhangg@gmail.com>
To: Zhiqi Zhang <zhiqizhangg@gmail.com>
Cc: donald.hunter@gmail.com, kuba@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Wed, 25 Nov 2026 15:03:54 +0800 you wrote:
> ynl-regen.sh expects -p to be followed by a path.  If -p is
> passed without an argument, $2 is empty and shift 2 fails without
> consuming $1.  The option parser then keeps looping on -p until
> the caller kills the script.
> 
> I found the issue by manual code inspection and validated it with:
> 
> [...]

Here is the summary with links:
  - [net] tools: ynl: reject missing regen path argument
    https://git.kernel.org/netdev/net-next/c/c63b67b946fc

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


