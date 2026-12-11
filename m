Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796965214;
	b=WQxPHw3KDksZ9Vqy+eSNM5dwqhX4eKkWsV8ZVD2XSlzF/RsEiGvTq4bMwKMh1cL072s3
	 EtK7Yx3Rov8kFFR3Lsln4gfVakBx1/QSclDmyJVoQIb1BuMqgjMj/f7K2Y3/GVhB6JJMg
	 TM0ZNIVnvKZh9LCgSxarDUrK9sT52u9rUbXoWgrZfb8PH17h7FEg7RHPPKeXjKumWPOsb
	 GVJYrmInvQIrQZhve9SGRtp7FaI8W9y7xXhEW5AOxZmv7VJyZrLyKouxLZfYaBBYc8Rwh
	 hE4k7uda45tqVjg7+TT3KsX5/eZXjfejoPFi9vuD3RRviqdDeZN6oGvxTe0pp9I7D7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965214;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=6IOLHq3rWpubBKJdykiA2Gk34HlTu0K0w4z8VTrG2OU=;
	b=nIMiGz497YUcn1d6ArsdCcnzEcobjcxrsyqFF1QnQRp/rgLaCcqn/SmYF6tKhG9q/Fbf
	 v/xw7ko1K7CMiZDe9fzUY+GgUJLI+jGb9fY0dP4lQA/D6AIX71H+LYqpwzaS0ldVXXJlL
	 sI/VFbDxtqfLw0OAjnvx/pyus0WGhWY4wITFNi18b8hStSoNrdNsnrFEq1+M2ZoQwY1K3
	 NuM8V+TH8mbGYFSi9YCBcHp4S//bR29ulrtu8ij89SQLQ4HhaZ6BgCAWFjF8yD1CuGbSf
	 yymF3phfotDvhyf8/WXL8cb3jzIiIH+pZ0NDi0pnOAG7rKYE3b00IolK1/4mPMvk8sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i7XeaRRo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 101C7606A68B;
	Fri, 11 Dec 2026 05:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i7XeaRRo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE72E1F00A1E;
	Fri, 11 Dec 2026 05:00:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796965213;
	bh=6IOLHq3rWpubBKJdykiA2Gk34HlTu0K0w4z8VTrG2OU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=i7XeaRRorh0YrZxI87YRdGgE7GY3Mcs7DAcDz+3zlh9qDw5KqtZtAHWkX86h1KvaT
	 4LjhDe2+T6nJ6Y19pPPWLsZIaYfDxs01/LFPDwBd5KXO1NJ0OXOtMqJHJZGB/Gei0h
	 zE/8r8B9bWjoevGN+ntlqvcqBdpEZET9V1mddIe8b1DtsnrPfuT85QYXekmte8Weq2
	 TJSPQRYZe+cZzRmSf+iY3KB1SIlseQUP2euzXwVWdzn3oG3G0UfDYIbRi+mwfzDGLo
	 CILRr3fexzeYyVPr2kGavDITdDTjO6/zmyLDhhPubc1PoUpbFMQhFpwpNIJjhMSWKY
	 AvUplHYYQdrbg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BCC3800449;
	Fri, 11 Dec 2026 05:00:13 +0000 (UTC)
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
Subject: Re: [PATCH net v2 0/2] net: mctp: avoid a zero-refcount socket hold
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179696521239.4077431.16337672522555803828.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 05:00:12 +0000
References: <20261204184258.70828-1-bugs@stellman-greene.com>
In-Reply-To: <20261204184258.70828-1-bugs@stellman-greene.com>
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: jk@codeconstruct.com.au, matt@codeconstruct.com.au, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri,  4 Dec 2026 13:42:56 -0500 you wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
> 
> This v2 adds the KUnit case Jeremy Kerr requested. The code in 1/2 is
> unchanged from v1 and has his Reviewed-by.
> 
> ---
> v1: https://lore.kernel.org/netdev/20261202164958.49945-1-bugs@stellman-greene.com/
> 
> [...]

Here is the summary with links:
  - [net,v2,1/2] net: mctp: don't hold a zero-refcount socket in mctp_key_alloc()
    https://git.kernel.org/netdev/net-next/c/46b964bceeb4
  - [net,v2,2/2] net: mctp: test route input with a zero-refcount socket
    https://git.kernel.org/netdev/net-next/c/e03681c922da

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


