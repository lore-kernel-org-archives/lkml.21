Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798314609;
	b=QpN9PST1KC1yMOSsvQTz6ppokdK50qTU7Wn+kmqX+g/vGd5RZWyVIUyPZtdaSuUQEYC/
	 305Qfk/BbGR28Nv0fsjmZFLxP32XwcLn1cAwQLZn4ax/LZzUpWYapRNfmsjAHLSJ0jqbW
	 Tt9FRo4+OBZu+iNHGVow450qyUfMxxB45b8Piytgj92W4GDQyuiAzQsNv9gRUR7C0vKQg
	 cdixPeQjpQ3vW9fn7+vQxgh8ElqxSzOc6QM9pCcufzpYL7gnCgkIzAWzTf9XfDxmdDWXm
	 SBzrTnTcdkv4ezLTIZ6ULQ5xxVQPXcoKAhNwvjeUWsvSSUE6tMrkBhzBz3TWaxCfMPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798314609;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Bz37bnPReA4szoi/SDmQPXqLPRwzIFjpLI0sMSzJIFs=;
	b=sgBcy0ciVNloHJzNsl+B99rN9xZuyfpqp5HaqMkd83FEx8DKE/AYN1EjDFRG80G/0DDj
	 iCvf6ZqhEud0s/eyOfqyBE7Iq0o+KH1O4UyDSpkMLKc+DCyT38kWvrygQgqtyayw2szo9
	 uhsOpChpcRJ2D6xiHZgs6uq0FKvhmcabLo4v6Wryb77oqHI0cwBLgmfJwESNJI7SqJ9rw
	 jOpVBQdSDF93fU1KXrOCdgkcCf7HEv9Zin76R8I3WZ9G+G43IDJYT07JnuumIsCSnpBkg
	 7Cp/rrU/6kfNBvltVwDpxx9VAWI2/DB1h5QKGceg9dR8kKXcl1EHXah+1Lc5S2T80nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBSglFt6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 050F8606A31A;
	Sat, 26 Dec 2026 19:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBSglFt6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C17551F000D9;
	Sat, 26 Dec 2026 19:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798314608;
	bh=Bz37bnPReA4szoi/SDmQPXqLPRwzIFjpLI0sMSzJIFs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=kBSglFt6LiCeQR3ca8+9X6tSQk/to1s+bRjG0dUK8e0NsPbSQCh8YB7jUVxouhNVY
	 s0GZDHWgGXh59U6GFQP4DUkmBHWffvxuUayyTMxGLYkoR3JSgCeR2K7IHdQKzecqfq
	 dQqTcr4oCZfwv7u5rB4hz2jxLL3Qh0764OHmeqaYy/eT/ziX9qV4C7buvBLzN84jvI
	 JvlRCTsK0Oj7N0VSbuBjDAtMh78HCu8dZaRYJHXKBqUgt92a4c47+aANm0Eg11ojx/
	 Bn9XRiKc2z86grHfcRYzwHhsgdV1RSGvs5voX5qvGxbEZk61U2idd3Sd0l3j6uRGbJ
	 aGmYyroaXpqIQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6C7139253DF;
	Sat, 26 Dec 2026 19:50:08 +0000 (UTC)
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
Subject: Re: [PATCH net v2] MAINTAINERS: xen-netback: update maintainers
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179831460754.1012555.16917491831878854372.git-patchwork-notify@kernel.org>
Date: Sat, 26 Dec 2026 19:50:07 +0000
References: <20261224072918.146125-1-chunjie.zhu@citrix.com>
In-Reply-To: <20261224072918.146125-1-chunjie.zhu@citrix.com>
To: Chunjie Zhu <chunjie.zhu@citrix.com>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 xen-devel@lists.xenproject.org, jgross@suse.com, jbeulich@aol.com,
 sstabellini@kernel.org, wei.liu@kernel.org, paul@xen.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 24 Dec 2026 15:29:18 +0800 you wrote:
> From: Chunjie Zhu <chunjie.zhu@citrix.com>
> 
> Wei Liu and Paul Durrant are listed as maintainers of the Xen network
> backend driver, but neither of them is active on it any more:
> 
> - Wei Liu confirmed by private email that he no longer works on
>   xen-netback and agreed to be removed.
> 
> [...]

Here is the summary with links:
  - [net,v2] MAINTAINERS: xen-netback: update maintainers
    https://git.kernel.org/netdev/net/c/4fce9bc1ad26

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


