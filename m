Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975207;
	b=IvPha4ozBPOIlivCtDRxqiz5E746/tWqyKztNw5r+VKL5/S/46nd2yxdj+3z8kkEJVyf
	 uDny21F9lqP/fJKChG7PEZTG48v3bIkwOVRu+emlwWJbIoZjW+XM0qWln4RHCdlmYgAa1
	 uBuBTbV3nf+lrg3qvvtIIrN3/uaT5OcohiSYxjmmJmHiTHX+K/7ab2qg+b8rfvlf7kvh/
	 TKeNZecNF0Wc1xLHS/ojnhIU98rMBJaTVDKZ/ZZ+oA3cV1hdfKSyVwqI/PxLoi6Acl+y9
	 7LoGqAgxIXCtZZ2vzEu5pFyRjkhG+9E45Xqs1pvI21m2BU0x04Fok/MfazTwABxfBVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975207;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ouTcai3VqrqMAOLYXdVCOOW+xvy/gonu+WUAtTv3lbw=;
	b=OGWkWU4KTHF6JDdxpUZDuL1E8cGY1+3Zxin40hnJZxO4LIEGz+/HJ1YAzhfToOsY4hST
	 UmKiVWjmt1mMzYdYvN8Mrx8eBp38O9t4PuHP3VfDQ2mtjV4bT+Vk6nUN2d7venS/wu9Ye
	 tBsNpieGU/DUvAFCEs2BzRxclgIsrZ+eybgaa+xHCBIgj2xVpVhfQvvmuE+26YjdCNzOO
	 2D/xWoVs0wv0JpH14Wg8S3///nXsOShxqqTuj2PJp/h/aSLGepYcc0NoCNI6JmpOW9dUz
	 JerUQGbKGWNaxKJ6GoGljdNHhZtbRDAnNMx3G+laE0np3KexUliN9LjSrrT3h1MGiqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ogR8PptO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69709606A697;
	Sun, 29 Nov 2026 18:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ogR8PptO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 058761F00897;
	Sun, 29 Nov 2026 18:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795975207;
	bh=ouTcai3VqrqMAOLYXdVCOOW+xvy/gonu+WUAtTv3lbw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ogR8PptOG3iEGr07OVcwxcEV7Gozw30LsZBE9S8bIx+wjD8np8YT3NlSOLMkvCzup
	 OgTN1q0i0klRBlZaUPHuwkTUMaOtLkEHSKSiHobWZ1WJXBjUA7IKEgOMq1R4KJUmWp
	 FPCIb2QDaSLVeFS1o/9xq0/sO37aP8sZzK8V82CkcQ1jHaBCgoMnqe9Pum3Ph9saqN
	 0Z0XASMgq+Xduh7twgghEKEWaLcFeo0HAvUdXN5b2Dr479JpdSiJwUwsjfoM7xC9Cb
	 yNSo2svT0T9zOT5/Oz53p2ZQSPKF8gXTCUFWaIcwdb+KESRx9pxsgX+d5GXBJaMnLs
	 B3dw3Qw9fj0mQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB8C4392E9E2;
	Sun, 29 Nov 2026 18:00:06 +0000 (UTC)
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
Subject: Re: [PATCH net 0/1] ipv6: fix MSG_SPLICE_PAGES with a dst trailer in
 __ip6_append_data()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179597520549.2381430.12593892152242382023.git-patchwork-notify@kernel.org>
Date: Sun, 29 Nov 2026 18:00:05 +0000
References: <179534083350.2499182.16169984227830330896@gmail.com>
In-Reply-To: <179534083350.2499182.16169984227830330896@gmail.com>
To: Kyuwon Cho <kyuwoncho18@gmail.com>
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, dhowells@redhat.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun, 22 Nov 2026 19:24:06 +0900 you wrote:
> sendfile() of a UDPv6 datagram that needs fragmentation over an xfrm
> tunnel hits a WARN_ON_ONCE() in __ip6_append_data() and fails with EIO.
> The patch removes the MSG_SPLICE_PAGES branch that causes it, as
> proposed in the report; Ido asked for it to be sent as a patch.
> 
> Report: https://lore.kernel.org/netdev/179497871649.630760.14878797494884573363@gmail.com/
> 
> [...]

Here is the summary with links:
  - [net,1/1] ipv6: fix MSG_SPLICE_PAGES with a dst trailer in __ip6_append_data()
    https://git.kernel.org/netdev/net/c/fad0d57b12f6

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


