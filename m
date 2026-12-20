Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781730;
	b=czbpfMMP7kmAmYwG91BEL5BpEG6vrUu4qIi196G8M/SCCPxxH8hvn3KHjr2EKpTOb0JZ
	 qCga44SobJGoIx1DRZnbM+yRj0FTsSGalXXCJ7BFq2/Yn9pLNG/hzojRkqmmrW63WWKlB
	 OCN5H8ner6Q0G3hddVcHI1WWC/V+VR/L4kri0atXyTvuCEWDzO+Kmo0cWelOUmPXeEDZv
	 knOGPJSIaDkhTkmRzrc+NkcbjMPuA0LNiFxMe5dNMnptLasBZIeT//KL/VBZ7hJXUzBzp
	 zNmjukVdP0+eFZ7xnIWo9Dscm0zcpBhHawdAljkBwY2dRlVih2iO7I70PWOAncX2xMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781730;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0u4jFDel+1X3hS5chQFb6K8WLzWrcKc2h2invbPzKwc=;
	b=FTw6PfgapEthA4tkc7a1vb32HdMFgGi1B0+aCJeGpDWW2k8h5Cs587s6NrpGdMFKttO0
	 XLQA0WQDShBcx+2CMaH1fFnIvJPJyTZT3m3TdMzHmiY2r2Y3RfJcL3nl8t1fQFaHEN0kQ
	 hgj+j6eDaNPVdoJerh2y+Bwmf+IrFXuPYR0NKrw6pQ95kZv2E5qP3XsmsZMML51TmqN0X
	 7rFA4HN3uEMpzbUi1VD/ClZ2m0kZ2wUuJGM+cTL0HRsEULdUce0vFT/9OQJZdYyPkaXlq
	 nXEbkAeMzxMa647Vex9qSxdGN/kdV9BOeWcrkZvfWu8CfEx7UzjXRiCQa9tkB+I1qog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ku/ZkAHx";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD84606A325;
	Sun, 20 Dec 2026 15:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ku/ZkAHx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2129A1F000D9;
	Sun, 20 Dec 2026 15:48:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797781730;
	bh=0u4jFDel+1X3hS5chQFb6K8WLzWrcKc2h2invbPzKwc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Ku/ZkAHxXdYPxLXY0o85Y9lr05r73s7B1yiE/DYz5OL+TN/Uz+PFvWv2wHcjxb8by
	 o655Xlywg8m/lCarqnV3RiFN48flylyvsPQ1gMQ4SIN8hTlCi1xrI17TPq7CH+QTBr
	 JRpJttqp+l5edxIbHJl2CicN9cYRa8Odhza5ghA5lxhT7OQLG4DqPwI2s3VyjXalFx
	 s+vXFIxY5p8BVr096wmhUgXtj0y9aOI+66X7rNVHwACMZeg5KFIOybdjIbVSRkAF6n
	 I/aWQCtoJkbOOGwZbS8kwNLPND928b8HKHkf6yX6sRfJ7Rb9SbPnt1YrPYMJDXsO7T
	 l3Ymm6qCuaJ3g==
Date: Sun, 20 Dec 2026 07:48:49 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next] bonding: use synchronize_net() when unlinking
 a slave
Message-ID: <20261220074849.3448446b@kernel.org>
In-Reply-To: <20261218-feat-bond-release-sync-net-v1-1-408d14d4ab7c@linux.dev>
References: <20261218-feat-bond-release-sync-net-v1-1-408d14d4ab7c@linux.dev>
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

On Fri, 18 Dec 2026 03:37:32 -0500 Qiliang Yuan wrote:
> Subject: [PATCH net-next] bonding: use synchronize_net() when unlinking a slave

Could you add a sentence on how this problem/optimization opportunity
was discovered to the commit msg? Please repost after the merge window
(after January 4th).
-- 
pw-bot: cr
