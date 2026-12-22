Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973304;
	b=qgC1Re0ACfX2yU9Mwvpkei+80XZ6468YaJcbHo1B435QK+cNxXB1rZE0tlhLlFVadTP0
	 9z4Y09TGXiTjht1FtA6GcIyr1mbh4rlV8t8G+UAmIeUaT00NZEr7djWi9CSpaEEdfxgZ0
	 QQTOSP2DfwA31DmOpocJjQS7k3LHfn5mM4bD7/Yj8VsdxD9yMxr7XtJ62XkC1viJ1Wvwi
	 AqOHhADFHpJC/OmSb0tqGYaE80ryjEUjhKGl3kC78qEWcsH8aFSOq1l3ncWgE4VBN6sMa
	 Nd1z8EGp5cfL4vHtpK/7KeO0izWRzhnVSZY9JXvAzz2kb0SRnYfiO2J2nzE3/bkun4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973304;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xZIDtdSwAWbiozCbRQ6ZEk5a0ds8BfHVwaVvLVOBUzI=;
	b=fycTLVgd9FSGpZJLYUyM+91uPek9o2oyrrw+M12Uh+NmOVS5mQqtUUnxxR+u1iN0cMLy
	 7DM6WlcoDCUAWUmjlcRPmmv7jqjvztRc9mE51q+nJUR6Qr/qNON9ddbOtYkpL3AWOhiHa
	 kAKHMGhB7QjAyXtGeSWKGV0fB9vjSTrr278m5CFBVoLJDvxTqRx+pMq9S+C1JTrUGLaR9
	 9op3gigxDapqo6M+1lWI3JE/MeOsZqZ28G30kt6ikFZ3sTLDD3R83RY0RqYOfqxwaB89B
	 LLMwzVX1ifwFGYnIQV9M5eCQqy+IlJYx5k6cfbCWmdanvTQlyjquwuezj0AuLtcWZVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzJjMUF4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2021606A31A;
	Tue, 22 Dec 2026 21:01:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzJjMUF4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BBEE1F000DA;
	Tue, 22 Dec 2026 21:01:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973304;
	bh=xZIDtdSwAWbiozCbRQ6ZEk5a0ds8BfHVwaVvLVOBUzI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=mzJjMUF4Uc83qN/RD0uHoCBhnXYV583X8oDIBHEVts+qvg+NHdB+anvSLtq6ccipR
	 zseiAIbhN+W6A9dMEZ/5wGbwzPe4PLhHuRS8dWah8cZGn22RnESZvwYdC67TUbbhNt
	 eIuLHKmXPQZ6yYA6QXoMu4NLTgeoffG82nTIpBeRSi84QzEotMfOkZTWk4xVUMmAU0
	 qM4r6pj35txObTZ9n9F8W+HTnPdw+jZAvg9N5IenmX8v7xjqo3iF1hgRAub8fi6s+A
	 +NanFXX1vjSBZ4ksjskHCG0ZKJ2eEYgyllkEqX70xqX39uY+wgTAZGElh7NruQCcg4
	 VIGCxQKfHxmGA==
Date: Tue, 22 Dec 2026 13:01:43 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Juergen Gross <jgross@suse.com>
Cc: Yuho Choi <oss.patchbox@gmail.com>, Stefano Stabellini
 <sstabellini@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Oleksandr Tyshchenko
 <oleksandr_tyshchenko@epam.com>, Jan Beulich <jbeulich@suse.com>,
 xen-devel@lists.xenproject.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 0/2] xen-netfront: release TX grants safely on
 disconnect
Message-ID: <20261222130143.47a6c10f@kernel.org>
In-Reply-To: <20261211213852.642577-4-oss.patchbox@gmail.com>
References: <20261211213852.642577-4-oss.patchbox@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 11 Dec 2026 21:38:30 +0000 Yuho Choi wrote:
> Two fixes for TX slots whose grant the backend still uses.
> 
> Patch 1 makes xennet_release_tx_bufs() free a TX skb only after its
> grant has been ended. The skb head is usually slab memory, which
> get_page() cannot pin, so today the head can be freed while the backend
> still maps it, and get_page() warns about it since v6.14.
> 
> Patch 2 keeps a TX slot in place when xennet_tx_buf_gc() fails to end
> its grant, so that the disconnect path can still release it instead of
> losing track of the skb. It relies on patch 1.

Juergen, these needs your eyes even tho they are tagged for net.
Please take them via your tree if they look good.
-- 
pw-bot: nap
