Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793642;
	b=1U0TFXZDXKqsRaB9oMiZYI11xVpULJbiHI6J7uhFYPTF+03d+gT+DWjmJk2b2ISVgww4
	 hI2oEFlA3GpKpEV/2j20Z91ze8bJV/eU1RrQkp2JWzh+sQlnBINM7WkMtrk6VShG5LfYF
	 6nfssm9GUobP7xz2SI3DLbTJ+XY6mOVuPWhMxI5Gkyda0RU8wLq88mty7WRxczdemq9xa
	 4ALGNIZOvAoNyI8vdmUNAWQkYATGFiUBJiPu3IfavO9TGgsHp0rbYlo7ju9HyAgMDJHO9
	 x6EtWm5XTBSitIgc2YnIE6QC5yICFc16IsM7LS/UHhbusW5NTEOob8PuKA/H+7PR36g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793642;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=6uLW1zKjh2mGt2YKZ5rnn8xC+/r3vDdIbNYtyZXoHxs=;
	b=DyEn8ynIIY4pN3PZ6lXpAV5nSMQB2Qu1DPQHqeaqgzJpFczxhzwi9l9O7dsDfqAIBtEM
	 WAdoCdRJdjN6rFsOQr1xl4/0EL99OC7CJwelYjwJ61i6tOJNB25tZGVq8KRfvVvTdpGK5
	 0UobtRXz5HzVk2JBGsNFpoGgQPVj5l9Uh/2EMNYJdCI7DCSA1zjsxMKvXEUYTtDu+oMip
	 roZFFBeWPxdxqPv+6VIY1/ND9tNjtE9DaePTes2kUqeYqONWe+W6XHU6pqBWLHNqz0p0j
	 n7KXghV/Fj3pEAEO3LjgxG/yORfHvCLbSOXJL42O0sHFQZbz0gdh1ApLnRp+J7ZkYpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QT0mqLSR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10492606A69C;
	Wed,  9 Dec 2026 05:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QT0mqLSR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E02451F00A11;
	Wed,  9 Dec 2026 05:20:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793641;
	bh=6uLW1zKjh2mGt2YKZ5rnn8xC+/r3vDdIbNYtyZXoHxs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=QT0mqLSRrZ4ZYEp2nVQPP0EoE1jAQ5sMrnfxhkHeCnrV4PAFCVo0c2ExtfH22a3qP
	 Do/Thm0htsJj/LUXKLD9G4Ybo8FP3ItvrL3m8qrCm04aHgjixB4E4Pg0Oe8F9r1kZ7
	 Dsq0ApEEROCnpuA2NcQjdWVoFh5lZkL167oarvCot1jrC5opfhjp6l2jXtyZbjSSmd
	 EnsN1iJNWZMzUVdlBPbpZd5AWdziobtPhEKLCecfzJIaIIICr2BwGsYhoirkf9tbs7
	 hF2nqBMC0I2vocm2uU5HjA0BzPUpOXcx9YRYcqffqQoF2mIGHScccSVGlqrz2O6Rcd
	 2AHlIXoiZGc8A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3D1F3808236;
	Wed,  9 Dec 2026 05:20:41 +0000 (UTC)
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
Subject: Re: [PATCH net-next] xen-netback: size the queue name for multi-digit
 ids
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179679364039.1636849.15906840180474779768.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 05:20:40 +0000
References: <20261202044203.292-1-chenaibing@cmss.chinamobile.com>
In-Reply-To: <20261202044203.292-1-chenaibing@cmss.chinamobile.com>
To: Aibing Chen <chenaibing@cmss.chinamobile.com>
Cc: wei.liu@kernel.org, paul@xen.org, xen-devel@lists.xenproject.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed,  2 Dec 2026 12:42:03 +0800 you wrote:
> xenvif_connect() names each queue with
> 
> 	snprintf(queue->name, sizeof(queue->name), "%s-q%u",
> 		 be->vif->dev->name, queue->id);
> 
> QUEUE_NAME_SIZE is IFNAMSIZ + 5, which has room for a three digit queue
> id.  The interface name can be 15 characters and %u can print ten
> digits, so the format can produce 28 bytes including the terminator into
> a 21 byte buffer.  gcc notices this in a W=1 build, and CONFIG_WERROR
> turns it into a build failure:
> 
> [...]

Here is the summary with links:
  - [net-next] xen-netback: size the queue name for multi-digit ids
    https://git.kernel.org/netdev/net-next/c/e0684dc62b4e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


