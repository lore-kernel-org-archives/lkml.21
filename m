Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976104;
	b=Ad3L4wHrwvdmlmGMb6ck9WlutSZcXfWNckYTy2/OpAG+HYy56p0uH7UMJvkwp8VXZlNK
	 8xuD3mbHDzaejmu5bldBhnRvNQhxWw8XK5g24TPaP0glATbCiWsRiPROF0+9OK1IY5KPX
	 ijQoj+zFFNn0jwPm00oMQN4t3NOfekEU+8c5NezBv4s+GiKytF5fKzGM7T619jg+YFfUQ
	 evlvZiGSwbQMv38wmsyRuL/eaOjyFax6wjJMTFJ8zV59UzleI0GnuXU+KCAjlVtWV8Jrz
	 jIpQvM89ERDvgIHMm/rbni0ExIrAucUt5DUojg9YFfQlhxcqFJ2TUt2nCOSpLLzOOjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976104;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=iGcg23n6bw23rMHL3UkUk4yWUDA1I6qVIVMlbrmMgjM=;
	b=l9NidPXC22hztaPMO54/pr8OqFZSC2uVezWntTt+XMp0f6JnknL6ApEPyOjoMRiGy/X0
	 w33pSX+7iog9OK4SG1CAZQ5hqeb7bw/c+y02jh6vV5LWDPvu71fL9hiA2uNzTN9P6gSyX
	 ZzzWC6IBrJbbJQvLebtn6wQ93Njj59lq/KeDKkkrrJevKGzVoou9LLjNW3Sboy2LPSiIW
	 0Af0IZqEwouY/60U4olQQ8/EyBXgmGlo9iEdy5u0CGhzE3zIXOINfwqio/KYuWT9jUA90
	 nx63Sn0PbTt1sPT+gxOX5jsvV4PlOIqQZkeROgdcRRg0qCmujER8zQFrV6DB4cd76MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gBmcQ0zi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0360606A31A;
	Tue, 22 Dec 2026 21:48:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gBmcQ0zi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B0521F000D9;
	Tue, 22 Dec 2026 21:48:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797976104;
	bh=iGcg23n6bw23rMHL3UkUk4yWUDA1I6qVIVMlbrmMgjM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=gBmcQ0zieNseY4VfyJAl+d/6qiP66wWvhnNfBaPAr8cTNu4lCNHbdvQnCSyHtVb4R
	 lI/LJZSh4qn+z+xeCeRzvvjm2zto9Aas5IDHeibuHmt6Jq9XcFYZX80OdoFusO1ext
	 qIXE15PChibDU9MP3OQ4wtt1zxZwQFPZhcjQhP6SNsNbK2STuMuUx0qxvLaSt8nRqt
	 yqlkJNdQTm6X2SEoY+v6/T+eZ/kpnc9LS5PbvcaYLySUHtg7vvCU73y23xbs/0Ej59
	 5kkkaf5iMx4UloHcPEEJZl9M6sjQnYt9hgpqrrGe4fcCoEUzdhoMZYIqJrxN3qW5Pf
	 AHXeqOy84UeSQ==
Date: Tue, 22 Dec 2026 13:48:23 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Ziheng Wei <zihengw03@163.com>
Cc: Jose Abreu <Jose.Abreu@synopsys.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] net: dwc-xlgmac: clear skb after freeing on RX
 error path
Message-ID: <20261222134823.2d33e640@kernel.org>
In-Reply-To: <20261214132953.228176-1-zihengw03@163.com>
References: <20261214132953.228176-1-zihengw03@163.com>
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

On Mon, 14 Dec 2026 21:29:53 +0800 Ziheng Wei wrote:
> Found by LLM-assisted static analysis. v1 was reproduced with KASAN in
> QEMU; v2 drops the extra state-save guard (v2 compile-tested with clang on
> x86_64; runtime verification pending).

LLM review says this fix is in dead code
