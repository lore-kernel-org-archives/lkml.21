Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548898;
	b=tBhL0Y8/TIcGYAQklJWScIAyH9gJqIYLOWPIivrLjtm1uLaby3JXXmwax/DnbDwNybGX
	 1cAvT6BaMP2KJS1KoUMEfWU/8EMnaQLp9sCjIxxXB2Eum3J4aWZCJl+XOZUXOsFl1wYtm
	 Fqq2KvMmoz31FZrf7w7GTI6LkReF6AjelMO79EIPrHACGQrLkZkX9nWjUFkClszdIRJi8
	 pmNf8TYe6LLQ72YzPB/LIqZVngiYG1xzihLZ8rjNlwtiIWhdFgcUZH1JTPOMLdBthkf15
	 SptOK4b4oKLwW3ZNLPE4I3C3MMksY5eOqDYnf6cfHSpJQmiBQhu3m+5NPmqD0oJH1mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548898;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lMu5Q9azxVXO67g1xDAxVMGvFBLrAxaCL8zNXKJIw64=;
	b=4Lcci04hiqseTeZkyBrzzUoxPFGQ55I8mJg76rHL84GGD5h7vjwSDuVreZ1Oi0GPGSP8
	 8qJwX4/GHujGIMb91f1iRWUeNPoB5AlxK0g26ZedMBtN/d84dqqQ1u/wCItIu1tNJuBwB
	 Ea/5OgIwRqoHEK6RmsTrjQ+0DKInhAwjNP0WQPpNZyvtiOTSr5ltzOEJ44ruIE51JBVGk
	 1d0dFcml32SrKJtpKcufr37XI8/mUSzneMssj9YQ2ndG+3KGHmNY9h/2REhgqgIJBzilo
	 vXGRuDnxrkuxlR/96slXNsQX66sFY5fCiE9Xo/Ai+W5YX81jTcYI80RAAbjcoF6Sb7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HwGPOHX2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6680606A31D;
	Thu, 17 Dec 2026 23:08:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HwGPOHX2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 034341F000D9;
	Thu, 17 Dec 2026 23:08:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797548898;
	bh=lMu5Q9azxVXO67g1xDAxVMGvFBLrAxaCL8zNXKJIw64=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=HwGPOHX2oVpuktrPxjxwY5O87XKl4Yfnxn+8Hn0Yw7bh9kUzEaWP1NC7gG8G0mbpI
	 iriOGsj1sO3tKyjpFmYbszHLRSKuyPsmWPkY40KCvmIkrY5Kb7c1eZ1mwpNpgj5ZU8
	 TZj927Q5ywQAOvW0qipz6v/856gt7750bwqfoFvxO4P+3qKicc/Fz7Hmqwk2U2sNhy
	 4zoRE2oHbZtupwW6kpiPG1O0eT/hkpeX0E5I9JWIVjmBWcPQ2rukIzFos/ZHp9C6T8
	 vGnQEyQiBgvQxs5oFGSYT2qeNyYy+Y87h/A1CR14npQRWC8kcrLTlT9fJTuaPTFp8a
	 zyKSRUBYoCXEg==
Date: Thu, 17 Dec 2026 15:08:17 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: TAKANO Mitsuhiro <takano32@gmail.com>
Cc: Willem de Bruijn <willemb@google.com>, Joe Damato <joe@dama.to>, Jesper
 Dangaard Brouer <hawk@kernel.org>, Ilias Apalodimas
 <ilias.apalodimas@linaro.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] net: page_pool: Drop fast and slow from the params
 kernel-doc
Message-ID: <20261217150817.74afb9b1@kernel.org>
In-Reply-To: <179651856094.2056.13986224623372902619@gmail.com>
References: <20261125184640.2407270-1-takano32@gmail.com>
	<awdsddjX8STuJ4WR@devvm20253.cco0.facebook.com>
	<179565591347.2620653.10113500685531469666@gmail.com>
	<179636042015.834438.17668997268021609083.git-patchwork-notify@kernel.org>
	<179651856094.2056.13986224623372902619@gmail.com>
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

On Sun, 06 Dec 2026 00:56:00 +0000 TAKANO Mitsuhiro wrote:
> Sorry for the confusion, and thanks for picking this up -- however, as
> discussed earlier in the thread with Joe Damato, this patch was
> withdrawn because the right fix is in kernel-doc itself (Omokefe's
> "docs: kdoc: fix struct_group_tagged() parsing regression", currently
> at v4), which makes @fast and @slow valid tags again.
> 
> Could you please drop or revert commit e35fcde45de3 ("net: page_pool:
> Drop fast and slow from the params kernel-doc") from net-next?

done
